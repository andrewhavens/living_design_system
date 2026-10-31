require_relative "lib/living_design_system/version"

Gem::Specification.new do |spec|
  spec.name = "living_design_system"
  spec.version = LivingDesignSystem::VERSION
  spec.authors = ["Andrew Havens"]
  spec.email = ["email@andrewhavens.com"]

  spec.summary = "A living design system for Rails, generated from the comment blocks above your components."
  spec.description = "Write an example in a comment above a component and get a page that renders it live inside your app, with its source and a table of its arguments. No preview files, and nothing to keep in sync: pages are built from the @example, @param and @note tags on the components themselves. Works with ViewComponent and Phlex."
  spec.homepage = "https://github.com/andrewhavens/living_design_system"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.2"

  spec.metadata["source_code_uri"] = spec.homepage
  spec.metadata["changelog_uri"] = "#{spec.homepage}/blob/main/CHANGELOG.md"
  spec.metadata["bug_tracker_uri"] = "#{spec.homepage}/issues"

  spec.files = Dir["{app,lib}/**/*", "CHANGELOG.md", "LICENSE.txt", "README.md"]

  spec.add_dependency "actionpack", ">= 7.1"
  spec.add_dependency "railties", ">= 7.1"
  spec.add_dependency "rouge", ">= 4.0", "< 6.0"
  spec.add_dependency "yard", "~> 0.9"
end
