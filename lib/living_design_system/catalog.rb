module LivingDesignSystem
  class Catalog
    INDEX_PAGE = "index"

    Component = Struct.new(:file_name, :path, :class_name)

    attr_reader :config, :root

    def initialize(config: LivingDesignSystem.config, root: Rails.root)
      @config = config
      @root = root
    end

    # Components by name: their path under a component directory, without the suffix
    # ("forms/field" for app/components/forms/field_component.rb).
    def component_names
      components.keys
    end

    def component_path(name)
      components[name.to_s]&.path
    end

    # The component's file name without ".rb" ("forms/field_component"), which names its class.
    def component_file_name(name)
      components[name.to_s]&.file_name
    end

    def component_class_name(name)
      components[name.to_s]&.class_name
    end

    # Pages named in `page_order` come first, in that order, then the rest alphabetically.
    def page_names
      @page_names ||= begin
        names = page_files.excluding(INDEX_PAGE)
        order = Array(config.page_order).map(&:to_s)
        names.sort_by { |name| [order.index(name) || order.size, name] }
      end
    end

    def page?(name)
      page_names.include?(name.to_s)
    end

    # Whether the app has its own index page, shown at the design system's root.
    def index_page?
      page_files.include?(INDEX_PAGE)
    end

    private

    def components
      @components ||= config.component_paths.each_with_object({}) do |base, components|
        base_dir = root.join(base)
        base_dir.glob("**/[!_]*#{config.component_suffix}.rb").each do |file|
          file_name = file.relative_path_from(base_dir).to_s.delete_suffix(".rb")
          name = file_name.delete_suffix(config.component_suffix)
          next if excluded?(name, file_name)

          components[name] ||= Component.new(file_name, file.to_s, class_name_for(file, file_name))
        end
      end.sort.to_h
    end

    # The class a file defines, as the app's autoloader names it. That respects a namespace
    # given to a directory (Phlex puts app/components under `Components`) and the app's
    # inflections. Files the autoloader doesn't manage fall back to their path.
    def class_name_for(file, file_name)
      loader = Rails.autoloaders.main
      (loader.cpath_expected_at(file.to_s) if loader.respond_to?(:cpath_expected_at)) || file_name.camelize
    rescue NameError
      file_name.camelize
    end

    # Exclusions can be given with or without the suffix ("application" or "application_component").
    def excluded?(*names)
      names.intersect?(Array(config.exclude_components).map(&:to_s))
    end

    def page_files
      @page_files ||= begin
        base_dir = root.join("app/views", config.pages_path)
        base_dir.glob("**/[!_]*.html.*").map { |file| file.relative_path_from(base_dir).to_s.sub(/\.html\..*\z/, "") }.uniq.sort
      end
    end
  end
end
