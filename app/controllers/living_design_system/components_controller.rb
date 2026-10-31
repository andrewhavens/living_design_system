module LivingDesignSystem
  class ComponentsController < ApplicationController
    before_action :set_component
    before_action :set_example, only: :example

    def show
    end

    # One example on its own page.
    def example
    end

    private

    def set_component
      path = catalog.component_path(params[:id])
      return head :not_found unless path

      @component = ComponentDoc.new(
        params[:id],
        file_name: catalog.component_file_name(params[:id]),
        class_name: catalog.component_class_name(params[:id]),
        path: path,
        view_context: view_context
      )
    end

    def set_example
      @example = @component.example(params[:example])
      head :not_found unless @example
    end
  end
end
