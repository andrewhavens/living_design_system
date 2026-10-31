# Buttons start an action: publishing a recipe, saving a draft, adding to a list.
#
# Pass an href to get a link that looks like a button.
#
# @note One primary button per view. Use accent for the single thing we most want people to do.
#
# @example Variants
#   <div class="flex flex-wrap items-center gap-3">
#     <%= render(Components::Button.new) { "Publish recipe" } %>
#     <%= render(Components::Button.new(variant: :accent)) { "Start cooking" } %>
#     <%= render(Components::Button.new(variant: :outline)) { "Save draft" } %>
#     <%= render(Components::Button.new(variant: :ghost)) { "Cancel" } %>
#   </div>
#
# @example Sizes
#   <div class="flex flex-wrap items-center gap-3">
#     <%= render(Components::Button.new(size: :sm)) { "Small" } %>
#     <%= render(Components::Button.new(size: :md)) { "Medium" } %>
#     <%= render(Components::Button.new(size: :lg)) { "Large" } %>
#   </div>
#
# @example As a link
#   <%= render(Components::Button.new(variant: :outline, href: "#example-as-a-link")) { "View recipe" } %>
#
# @example Disabled
#   <%= render(Components::Button.new(disabled: true)) { "Publish recipe" } %>
#
# @param variant [Symbol] <%= one_of(Components::Button::VARIANTS.keys) %>
# @param size [Symbol] <%= one_of(Components::Button::SIZES.keys) %>
# @param href [String] Renders a link instead of a button
# @param disabled [Boolean] Dims the button and stops it responding
class Components::Button < Components::Base
  BASE = "inline-flex items-center justify-center gap-2 rounded-full font-medium transition-colors " \
    "focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-orange-500 " \
    "disabled:pointer-events-none disabled:opacity-50"

  VARIANTS = {
    primary: "bg-stone-900 text-white hover:bg-stone-700",
    accent: "bg-orange-600 text-white hover:bg-orange-700",
    outline: "border border-stone-300 bg-white text-stone-800 hover:border-stone-400 hover:bg-stone-50",
    ghost: "text-stone-700 hover:bg-stone-200/70"
  }.freeze

  SIZES = {
    sm: "px-3 py-1.5 text-sm",
    md: "px-4 py-2 text-sm",
    lg: "px-6 py-3 text-base"
  }.freeze

  DEFAULT_VARIANT = :primary

  def initialize(variant: DEFAULT_VARIANT, size: :md, href: nil, disabled: false, **attributes)
    @variant = variant
    @size = size
    @href = href
    @disabled = disabled
    @attributes = attributes
  end

  def view_template(&)
    if @href
      a(href: @href, class: classes, **@attributes, &)
    else
      button(type: "button", disabled: @disabled, class: classes, **@attributes, &)
    end
  end

  private

  def classes
    [BASE, VARIANTS.fetch(@variant), SIZES.fetch(@size)]
  end
end
