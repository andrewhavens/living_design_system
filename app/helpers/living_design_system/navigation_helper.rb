module LivingDesignSystem
  module NavigationHelper
    def design_system_component_links
      @design_system_component_links ||= NavLink.tree(design_system_catalog.component_names) do |name|
        design_system_component_path(name)
      end
    end

    def design_system_page_links
      @design_system_page_links ||= NavLink.tree(design_system_catalog.page_names, sort: false) do |name|
        design_system_page_path(name)
      end
    end

    def design_system_catalog
      @design_system_catalog ||= Catalog.new
    end
  end
end
