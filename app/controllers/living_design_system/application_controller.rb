module LivingDesignSystem
  class ApplicationController < LivingDesignSystem.config.parent_controller.constantize
    helper DocsHelper, NavigationHelper

    layout LivingDesignSystem.config.layout if LivingDesignSystem.config.layout

    private

    def catalog
      @catalog ||= Catalog.new
    end
  end
end
