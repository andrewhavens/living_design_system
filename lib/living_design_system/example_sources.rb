module LivingDesignSystem
  # Every example's source (and @param text) in one file. CSS tools that scan files for class
  # names, like Tailwind, skip Ruby comments, so classes used only in examples would otherwise
  # get no CSS. Set `example_sources_path` and point the tool at that file.
  module ExampleSources
    def self.write(path = LivingDesignSystem.config.example_sources_path, catalog: Catalog.new)
      return unless path

      path = Pathname(path)
      contents = sources(catalog).join("\n")
      return if path.exist? && path.read == contents

      path.dirname.mkpath
      path.write(contents)
    end

    def self.sources(catalog)
      catalog.component_names.flat_map do |name|
        doc = ComponentDoc.new(name, class_name: catalog.component_class_name(name), path: catalog.component_path(name), view_context: nil)
        doc.examples.map(&:source) + doc.param_texts
      end
    end
  end
end
