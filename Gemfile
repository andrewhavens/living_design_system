source "https://rubygems.org"

gemspec

gem "puma"
gem "rake"
gem "rspec-rails"
gem "standard"

# CI sets these to test the oldest versions the gem supports (.github/workflows/ci.yml).
if (rails_version = ENV["RAILS_VERSION"])
  gem "actionpack", "~> #{rails_version}.0"
  gem "railties", "~> #{rails_version}.0"
  # Rails before 8.1 passes JSON an option that json 3 removed.
  gem "json", "< 3" if Gem::Version.new(rails_version) < Gem::Version.new("8.1")
end
view_component_version = ENV["VIEW_COMPONENT_VERSION"]

# The gem depends on no component library, so each app that needs one requires its own.

# For the ViewComponent demo app (demo_vc/) and the dummy app the specs run against.
group :demo_vc do
  gem "view_component", *("~> #{view_component_version}.0" if view_component_version)
end

# For the Phlex and Tailwind demo app (demo_phlex/).
group :demo_phlex do
  gem "phlex-rails"
  gem "tailwindcss-ruby"
end
