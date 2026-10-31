# Living Design System

A living design system for Rails, generated from the comment blocks above your components.

Write an example in a comment, and you get a page that renders it live inside your app,
with its source and a table of the component's arguments. There are no preview files to
write and nothing to keep in sync, because each page is built from the component itself.

| ViewComponent and plain CSS | Phlex and Tailwind |
| --- | --- |
| ![A ButtonComponent page in an indigo, sans-serif app](docs/screenshot-view-component.png) | ![A Components::Button page in a dark-sidebar, serif app](docs/screenshot-phlex.png) |

The same pages in two different apps. Each takes its layout, fonts and colors from the
app it runs in, and both are in this repository (see Development).

## It takes one comment

```ruby
# Buttons start an action: saving a form, opening a dialog, moving to the next step.
#
# @note Use one primary button per view.
#
# @example Primary and secondary
#   <%= render(ButtonComponent.new) { "Save changes" } %>
#   <%= render(ButtonComponent.new(variant: :secondary)) { "Cancel" } %>
#
# @example Disabled
#   <%= render(ButtonComponent.new(disabled: true)) { "Save changes" } %>
#
# @param variant [Symbol] <%= one_of(ButtonComponent::VARIANTS) %>
# @param disabled [Boolean] Dims the button and stops it responding
class ButtonComponent < ViewComponent::Base
  VARIANTS = %i[primary secondary ghost danger].freeze
  DEFAULT_VARIANT = :primary

  def initialize(variant: DEFAULT_VARIANT, disabled: false)
    # ...
```

Open `/design-system/components/button`, and that comment is a page:

- the description and the note
- each example, rendered live, with its highlighted source underneath
- every argument to `initialize`, with its type, its description, and its default read
  from the code (`:primary`, not `DEFAULT_VARIANT`)
- the component's slots

These are standard [YARD](https://yardoc.org) tags, so there's no new syntax to learn, and
an example is the same ERB you'd write in a view.

## Why it works this way

- **No preview files.** An example lives in the comment above the class it documents.
  There's no second file for each component, and no preview class to write just to look
  at one.
- **It can't go stale.** Examples render from the code that ships, and arguments and
  defaults are read from `initialize`. Rename an argument and its page changes. Break an
  example and a test that visits its page fails.
- **It looks like your app.** Examples render inline, in your own layout, with your CSS,
  helpers and controller stack. There are no iframes.
- **There's room for the rest.** Color, typography and anything else that isn't a single
  component go in pages, which are ordinary views that can render live components too.

It works with [ViewComponent](https://viewcomponent.org) and [Phlex](https://www.phlex.fun)
components, and depends on neither. It needs Ruby 3.2 or later and Rails 7.1 or later, and
is tested with ViewComponent 3 and 4 and Phlex 2.

## Getting started

```ruby
# Gemfile
gem "living_design_system"
```

```sh
bundle install
bin/rails generate living_design_system:install
```

Then open `/design-system`. Every component in `app/components` is already listed, with
its arguments and slots. Add an `@example` to one and reload to see it render.

The generator:

- adds `config/initializers/living_design_system.rb`, with every option commented out
- adds `mount_living_design_system at: "/design-system" if Rails.env.local?` to `config/routes.rb`,
  so it's served in development and test only
- creates `app/views/design_system/pages/` with a starter page

To serve it elsewhere, such as on staging or behind a login, change the condition to suit
your app. To set it up by hand, add the route line yourself:

```ruby
Rails.application.routes.draw do
  mount_living_design_system at: "/design-system" if Rails.env.local?
end
```

## Documenting a component

A component's page is at `/design-system/components/button`: its path under
`app/components`, without the suffix. Everything on it comes from the class and the
comment above it:

- **Description and `@note`.** The comment's opening text, and one note that stands out
  from it. Paragraphs, or Markdown with a `markdown` renderer (see Configuration).
- **`@example Title`.** Rendered live, with its highlighted source underneath. Write as
  many as you like.
- **`@param name [Type] Description`.** Adds a type and a description to an argument. The
  table lists every `initialize` parameter people pass by name (splats and blocks are left
  out), documented or not. Defaults come from the source and are resolved through the
  component's constants, and parameters without one show "Required". A component that
  inherits `initialize` shows its superclass's arguments and `@param`s.
- **Slots.** Every `renders_one` and `renders_many`, with nothing to write.

`@param` descriptions and examples are ERB. These helpers are available in them:

- `one_of(values)` renders "One of :a, :b, or :c." from an Array or Hash.
- `pretty_value(value)` renders a symbol as `:sym` and `nil` as `nil`.

Examples run in a real request, so `params`, `url_for(sort: :name)` and `form_with` (with no `url:`) all point back at the component's page.

### Phlex

Phlex components are documented the same way. Their files have no suffix and their classes
sit under a namespace, so tell the design system which files to list:

```ruby
LivingDesignSystem.configure do |config|
  config.component_suffix = ""           # app/components/button.rb, not button_component.rb
  config.exclude_components = ["base"]   # Components::Base
end
```

A component's class comes from your app's autoloader, so `app/components/button.rb` is
documented as `Components::Button` when that's how the directory is set up. Two things
differ from ViewComponent:

- Examples and `@param` text are still ERB, so an example renders a component the way an
  ERB view would: `<%= render(Components::Button.new) { "Save" } %>`.
- Phlex doesn't declare slots, so the page has no Slots section.

### Examples render in your app, not in a frame

Examples render inline, inside your layout, so they look the way they do in your app.
Resize the window or open the page on a phone to see them respond: there are no
iframes or simulated widths.

Every example also has its own page (`/design-system/components/button/examples/primary`,
from its title), linked from the icon at the end of its title row. It renders the example by itself in your layout,
like any other page of your app.

For a component that opens over the page, like a dialog or a slide-over, write the example
the way people will use it: the link or button that opens it, along with the component.
The example then shows the component in context, and stays out of the way until someone
opens it.

When an example raises, development shows the error in that example's place and renders
the rest of the page (see `rescue_example_errors`). Elsewhere it raises, so a test that
visits each component page catches broken examples.

## Pages

Every view in `app/views/design_system/pages` (except `_partials`) is listed under
"Foundations" (or `pages_heading`). Pages are ordinary views, so they can render live
components alongside the prose.

They're listed alphabetically, after any named in `page_order`. An `index` page, if you write one, replaces the default index (the title and navigation)
at the design system's root, and isn't listed with the other pages.

## Configuration

```ruby
LivingDesignSystem.configure do |config|
  config.parent_controller = "DesignSystemController" # default "ApplicationController"
  config.layout = nil                                  # nil inherits the parent controller's layout
  config.title = "Acme Design System"                  # default "Design System"
  config.pages_heading = "Foundations"                 # navigation heading over the pages
  config.component_paths = ["app/components"]
  config.component_suffix = "_component"
  config.exclude_components = ["application"]          # with or without the suffix
  config.pages_path = "design_system/pages"            # under app/views
  config.page_order = ["introduction"]                 # pages listed first, in this order; the rest follow alphabetically
  config.highlight_theme = "monokai.sublime"           # any Rouge theme
  config.markdown = ->(text) { Commonmarker.to_html(text) } # descriptions and notes; output is trusted HTML
  config.rescue_example_errors = Rails.env.development? # the default
  config.example_sources_path = nil                    # a file of every example's source, for Tailwind (see Styling)
end
```

`parent_controller` is how the design system runs inside your app. Authentication,
`before_action`s, helpers and the layout all come from it. Point it at a small
controller of your own to add behavior just for the design system, such as its own layout
or a check on who can see it:

```ruby
class DesignSystemController < ApplicationController
  layout "design_system"
  before_action :require_staff

  private

  def require_staff
    head :not_found unless current_user&.staff?
  end
end
```

The gem's own code lives in the `LivingDesignSystem` module, so a `DesignSystem`
namespace in your app (for components or demo pages) stays yours.

## Navigation in your own layout

The index page lists every page and component. To put the same tree in your layout's
sidebar, render `living_design_system/shared/navigation`, or build your own markup from
`design_system_page_links` and `design_system_component_links`. Each returns `NavLink`s
with `title`, `url` and `children`. Both helpers work from any controller, as long as it
includes all helpers (Rails' default `include_all_helpers`).

## Styling

The gem's views use their own small, scoped stylesheet (`.lds-*` classes), so they don't
depend on Tailwind or an asset pipeline. Text inherits your app's fonts and colors, and
examples sit on your page's own background. The stylesheet is in a cascade layer
(`living-design-system`), so any rule in your own CSS outside a layer overrides it. Or set
these CSS variables:

```css
:root {
  --lds-border-color: #d4d4d4;
  --lds-muted-color: #525252;   /* navigation headings, table headers, notes */
  --lds-link-color: inherit;    /* the icon linking to an example's own page */
  --lds-radius: 0.5rem;         /* example frames */
  --lds-preview-background: transparent;
  --lds-preview-padding: 2rem;
  --lds-error-color: #b91c1c;   /* an example's error, in development */
}
```

Code takes its colors from `highlight_theme`.

### Tailwind and other class scanners

Tailwind finds the classes to generate by scanning your files, but it skips Ruby comments,
so a class used only in an example gets no CSS. Set `example_sources_path`, and the gem
keeps a file there with every example's source (and `@param` text): at boot, and in
development whenever code reloads. Point Tailwind at it (an explicit `@source` is scanned
even when the file is gitignored):

```ruby
config.example_sources_path = Rails.root.join("tmp/living_design_system/examples.html") if Rails.env.development?
```

```css
/* app/assets/tailwind/application.css */
@source "../../../tmp/living_design_system/examples.html";
```

In development, Tailwind's watcher picks up the change, so a new class appears on the next
reload. The watcher only follows the file if it exists when the watcher starts, so before
the first run, and before any one-off build, write it with
`bin/rails living_design_system:example_sources`.

## Overriding views

To change a view, copy it to the same path in your app, for example
`app/views/living_design_system/components/show.html.erb`.

## Why a route macro and not `mount`

`mount_living_design_system` draws the design system's routes into your app's route set.
It doesn't mount a separate Rack engine. That keeps both kinds of URL generation working
while the design system renders inside your layout:

- **Your route helpers in the layout** (`root_path`, `new_user_session_path`, …) keep generating your app's URLs.
- **Current-page URLs from examples** (`form_with` with no `url:`, `url_for(params.merge(...))`, sort and pagination links) point back at the component's page.

A mounted engine breaks one or the other. The route helpers are `design_system_path`,
`design_system_page_path(name)`, `design_system_component_path(name)` and
`design_system_component_example_path(name, example_slug)`.

## Where this fits

- **Design files** (Figma and similar) show the system as designed: intent, exploration and
  what's coming next.
- **The living design system** shows the system as built: what developers can use right
  now, and how it really looks. When it differs from the design files, that's a
  conversation to have, not a conflict between tools.
- **Docs written for AI agents**, such as `DESIGN.md`, tell coding agents which rules to
  follow. The living design system shows people what those agents have to work with.

## Development

```sh
bundle install
bundle exec rake # specs + standardrb
```

The specs run against a dummy app in `spec/dummy`, which is kept plain and holds the awkward
cases the specs need.

To see the gem working, run one of the demo apps. Each is a small design system with
styled components and foundation pages:

```sh
bundle exec rake demo_vc    # demo_vc/: ViewComponent and plain CSS, at http://localhost:3000
bundle exec rake demo_phlex # demo_phlex/: Phlex and Tailwind, at http://localhost:3001
```

Set `PORT` to use another port.

## License

MIT. See [LICENSE.txt](LICENSE.txt).
