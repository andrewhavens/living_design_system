require "rails/generators"

module LivingDesignSystem
  module Generators
    class InstallGenerator < Rails::Generators::Base
      source_root File.expand_path("templates", __dir__)

      class_option :path, type: :string, default: "/design-system", desc: "Path to serve the design system at"

      def create_initializer
        copy_file "initializer.rb", "config/initializers/living_design_system.rb"
      end

      def add_routes
        route %(mount_living_design_system at: "#{options[:path]}" if Rails.env.local?)
      end

      def create_pages_folder
        copy_file "getting_started.html.erb", "app/views/design_system/pages/getting_started.html.erb"
      end
    end
  end
end
