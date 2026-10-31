module LivingDesignSystem
  class Configuration
    attr_accessor :parent_controller, :layout, :title, :pages_heading, :component_paths, :component_suffix,
      :exclude_components, :pages_path, :page_order, :highlight_theme, :markdown, :example_sources_path
    attr_writer :rescue_example_errors

    def initialize
      @parent_controller = "ApplicationController"
      @layout = nil
      @title = "Design System"
      @pages_heading = "Foundations"
      @component_paths = ["app/components"]
      @component_suffix = "_component"
      @exclude_components = []
      @pages_path = "design_system/pages"
      @page_order = []
      @highlight_theme = "monokai.sublime"
      @markdown = nil
      @example_sources_path = nil
      @rescue_example_errors = nil
    end

    # Whether a failing example shows its error in its place (the rest of the page still
    # renders) instead of raising. Unless set, it's on in development only, so tests catch it.
    def rescue_example_errors
      @rescue_example_errors.nil? ? Rails.env.development? : @rescue_example_errors
    end
  end
end
