require "rouge"
require "yard"

require "living_design_system/version"
require "living_design_system/configuration"
require "living_design_system/catalog"
require "living_design_system/component_doc"
require "living_design_system/example_sources"
require "living_design_system/nav_link"
require "living_design_system/routing"
require "living_design_system/engine"

module LivingDesignSystem
  class << self
    def config
      @config ||= Configuration.new
    end

    def configure
      yield config
    end

    # The gem's styles, in a cascade layer so any of the app's own (unlayered) CSS overrides them.
    def stylesheet
      @stylesheet ||= [
        "@layer living-design-system {",
        File.read(File.expand_path("living_design_system/styles.css", __dir__)),
        Rouge::Theme.find(config.highlight_theme).render(scope: ".lds-code"),
        "}"
      ].join("\n")
    end
  end
end
