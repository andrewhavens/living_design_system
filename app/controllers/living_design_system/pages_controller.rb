module LivingDesignSystem
  class PagesController < ApplicationController
    # The app's own index page when it has one, otherwise the title and navigation.
    def index
      render template: "#{LivingDesignSystem.config.pages_path}/#{Catalog::INDEX_PAGE}" if catalog.index_page?
    end

    def show
      return head :not_found unless catalog.page?(params[:id])

      render template: "#{LivingDesignSystem.config.pages_path}/#{params[:id]}"
    end
  end
end
