module LivingDesignSystem
  class Engine < ::Rails::Engine
    engine_name "living_design_system"

    initializer "living_design_system.routing" do
      ActionDispatch::Routing::Mapper.include(LivingDesignSystem::Routing)
    end

    # Keeps the example sources file current: at boot, and in development whenever code reloads.
    config.to_prepare do
      LivingDesignSystem::ExampleSources.write if LivingDesignSystem.config.example_sources_path
    end

    rake_tasks do
      namespace :living_design_system do
        desc "Write every example's source to config.example_sources_path, for CSS tools that skip Ruby comments"
        task example_sources: :environment do
          LivingDesignSystem::ExampleSources.write
        end
      end
    end
  end
end
