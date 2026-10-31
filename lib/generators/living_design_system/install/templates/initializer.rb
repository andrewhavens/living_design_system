LivingDesignSystem.configure do |config|
  # Controller the design system's controllers inherit from. Its layout, before_actions
  # and helpers apply to every design system page.
  # config.parent_controller = "ApplicationController"

  # Layout for design system pages. Leave nil to inherit the parent controller's layout.
  # config.layout = nil

  # Heading on the design system's index page, and the navigation heading over the pages.
  # config.title = "Design System"
  # config.pages_heading = "Foundations"

  # Directories (relative to Rails.root) searched for components, and the filename
  # suffix a file needs to be listed.
  # config.component_paths = ["app/components"]
  # config.component_suffix = "_component"

  # Components to leave out, named with or without the suffix.
  # config.exclude_components = ["application"]

  # View prefix (under app/views) holding hand-written pages. Files starting with an
  # underscore are partials and aren't listed.
  # config.pages_path = "design_system/pages"

  # Pages to list first, in this order. The rest follow alphabetically.
  # config.page_order = []

  # Rouge theme for example source code.
  # config.highlight_theme = "monokai.sublime"

  # Callable that turns a component's description and @note into HTML (trusted as is).
  # Leave nil to show each paragraph as plain text.
  # config.markdown = ->(text) { Commonmarker.to_html(text) }

  # A file the gem keeps with every example's source, for CSS tools like Tailwind that skip
  # Ruby comments when they scan for class names. Add it to Tailwind with @source.
  # config.example_sources_path = Rails.root.join("tmp/living_design_system/examples.html") if Rails.env.development?

  # Show a failing example's error in its place instead of raising. Defaults to on in
  # development only.
  # config.rescue_example_errors = Rails.env.development?
end
