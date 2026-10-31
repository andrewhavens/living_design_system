require "rails"
require "action_controller/railtie"
require "action_view/railtie"

# Only what this app uses, so it shows the gem working without ViewComponent loaded.
require "phlex-rails"
require "living_design_system"

# A design system built with Phlex components and Tailwind: `bundle exec rake demo_phlex`.
module DemoPhlex
  class Application < Rails::Application
    config.load_defaults Rails::VERSION::STRING.to_f
    config.root = File.expand_path("..", __dir__)
    config.eager_load = false
    config.enable_reloading = true
    config.consider_all_requests_local = true
    config.secret_key_base = "demo"
    config.hosts.clear
  end
end
