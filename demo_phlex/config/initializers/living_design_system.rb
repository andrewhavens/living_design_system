LivingDesignSystem.configure do |config|
  config.title = "Saffron Design System"

  # Phlex components have no suffix: app/components/button.rb is Components::Button.
  config.component_suffix = ""
  config.exclude_components = ["base"]

  config.page_order = %w[colors typography]

  # Tailwind doesn't read Ruby comments, so it scans this file for the classes examples use.
  config.example_sources_path = Rails.root.join("tmp/living_design_system/examples.html")
end
