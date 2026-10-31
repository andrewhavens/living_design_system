module LivingDesignSystem
  class ComponentDoc
    # YARD's registry is global, and app servers render pages on several threads.
    YARD_LOCK = Mutex.new

    # Splats and blocks aren't arguments people pass by name, so the table leaves them out.
    SKIPPED_PARAMETER_KINDS = %i[rest keyrest block nokey].freeze

    attr_reader :name, :file_name, :path, :view_context

    # `name` is the component's name in the catalog and its URLs ("forms/field"). `file_name`
    # is its file without ".rb" ("forms/field_component"), and defaults to `name`. `class_name`
    # defaults to the class that file name spells ("Forms::FieldComponent").
    def initialize(name, path:, view_context:, file_name: name, class_name: nil)
      @name = name
      @file_name = file_name
      @class_name = class_name
      @path = path
      @view_context = view_context
    end

    def self.yard_object(path, object_path)
      YARD_LOCK.synchronize do
        YARD.parse(path)
        YARD::Registry.at(object_path)
      end
    end

    def class_name
      @class_name ||= file_name.camelize
    end

    def description
      docstring.to_s
    end

    def note
      docstring.tag(:note)&.text
    end

    def arguments
      parameters = initialize_method.parameters.reject { |parameter| SKIPPED_PARAMETER_KINDS.include?(parameter.first) }
      return [] if parameters.empty?

      param_tags = docstring.tags(:param) + inherited_param_tags
      parameters.map do |kind, arg_name|
        arg_name = arg_name.to_s
        Argument.new(
          name: arg_name,
          required: %i[req keyreq].include?(kind),
          default_source: default_sources[arg_name],
          doc_tag: param_tags.detect { |tag| tag.name == arg_name },
          constant_scopes: [component_class, initialize_method.owner].uniq,
          view_context: view_context
        )
      end
    end

    # The @param descriptions as written (ERB), without rendering them.
    def param_texts
      docstring.tags(:param).map(&:text)
    end

    # Whether the component declares its slots (ViewComponent's renders_one and renders_many).
    def slots?
      component_class.respond_to?(:registered_slots)
    end

    def slots
      return [] unless slots?

      component_class.registered_slots.map { |slot_name, options| Slot.new(slot_name, options) }
    end

    def examples
      @examples ||= begin
        slugs = Hash.new(0)
        docstring.tags(:example).map do |tag|
          example = Example.new(tag.name, tag.text)
          slugs[example.slug] += 1
          example.slug = "#{example.slug}-#{slugs[example.slug]}" if slugs[example.slug] > 1
          example
        end
      end
    end

    def example(slug)
      examples.detect { |example| example.slug == slug.to_s }
    end

    private

    def component_class
      @component_class ||= class_name.constantize
    end

    def doc
      @doc ||= self.class.yard_object(path, class_name)
    end

    def docstring
      doc ? doc.docstring : YARD::Docstring.new("")
    end

    def initialize_method
      @initialize_method ||= component_class.instance_method(:initialize)
    end

    # A component can inherit its initialize (and the @param docs for it) from its superclass.
    def inherited?
      initialize_method.owner != component_class
    end

    def inherited_param_tags
      return [] unless inherited? && initialize_source

      self.class.yard_object(initialize_source, initialize_method.owner.name)&.tags(:param) || []
    end

    def initialize_source
      initialize_method.source_location&.first
    end

    # Each argument's default as written in the source ("DEFAULT_STYLE", ":md", "nil").
    def default_sources
      @default_sources ||= begin
        constructor = self.class.yard_object(initialize_source, "#{initialize_method.owner.name}#initialize") if initialize_source
        (constructor&.parameters || []).to_h { |param, default| [param.to_s.delete_suffix(":").delete_prefix("*").delete_prefix("&"), default] }
      end
    end

    class Argument
      CONSTANT = /\A(::)?[A-Z]\w*(::[A-Z]\w*)*\z/

      attr_reader :name, :doc_tag, :view_context

      def initialize(name:, required:, default_source:, doc_tag:, constant_scopes:, view_context:)
        @name = name
        @required = required
        @default_source = default_source
        @doc_tag = doc_tag
        @constant_scopes = constant_scopes
        @view_context = view_context
      end

      def required?
        @required
      end

      def type
        doc_tag&.types&.join(", ").presence
      end

      def description
        return "Undocumented" unless doc_tag

        view_context.render inline: doc_tag.text
      end

      # The default value, with constants resolved ("DEFAULT_STYLE" shows as ":primary").
      def default
        return "Required" if required?
        return if @default_source.nil?

        constant = resolve_constant(@default_source)
        view_context.pretty_value(constant.nil? ? @default_source : constant)
      end

      private

      def resolve_constant(source)
        return unless source.match?(CONSTANT)

        @constant_scopes.filter_map(&:name).each do |scope|
          constant = "#{scope}::#{source}".safe_constantize
          return constant unless constant.nil?
        end
        source.safe_constantize
      end
    end

    class Slot
      attr_reader :name, :options

      def initialize(name, options)
        @name = name
        @options = options
      end

      def macro
        options[:collection] ? "renders_many" : "renders_one"
      end
    end

    # An @example: its title and its ERB source.
    class Example
      attr_reader :title, :source
      attr_writer :slug

      def initialize(title, source)
        @title = title.to_s.strip
        @source = source
      end

      def slug
        @slug ||= title.parameterize.presence || "example"
      end
    end
  end
end
