# Buttons start an action: saving a form, opening a dialog, moving to the next step.
#
# Pass an href to get a link that looks like a button, for actions that go somewhere.
#
# @note Use one primary button per view. Everything beside it is secondary or ghost.
#
# @example Variants
#   <div class="cluster">
#     <%= render(ButtonComponent.new) { "Save changes" } %>
#     <%= render(ButtonComponent.new(variant: :secondary)) { "Cancel" } %>
#     <%= render(ButtonComponent.new(variant: :ghost)) { "Skip for now" } %>
#     <%= render(ButtonComponent.new(variant: :danger)) { "Delete project" } %>
#   </div>
#
# @example Sizes
#   <div class="cluster">
#     <%= render(ButtonComponent.new(size: :sm)) { "Small" } %>
#     <%= render(ButtonComponent.new(size: :md)) { "Medium" } %>
#     <%= render(ButtonComponent.new(size: :lg)) { "Large" } %>
#   </div>
#
# @example With an icon
#   <div class="cluster">
#     <%= render ButtonComponent.new do |button| %>
#       <% button.with_icon(:plus) %>
#       New project
#     <% end %>
#     <%= render ButtonComponent.new(variant: :secondary) do |button| %>
#       <% button.with_icon(:download) %>
#       Export CSV
#     <% end %>
#   </div>
#
# @example As a link
#   <%= render(ButtonComponent.new(variant: :secondary, href: "#example-as-a-link")) { "View invoice" } %>
#
# @example Disabled
#   <%= render(ButtonComponent.new(disabled: true)) { "Save changes" } %>
#
# @param variant [Symbol] <%= one_of(ButtonComponent::VARIANTS) %>
# @param size [Symbol] <%= one_of(ButtonComponent::SIZES) %>
# @param href [String] Renders a link instead of a button
# @param type [Symbol] The button's <code>type</code>. Use <code>:submit</code> inside a form.
# @param disabled [Boolean] Dims the button and stops it responding
class ButtonComponent < ApplicationComponent
  VARIANTS = %i[primary secondary ghost danger].freeze
  SIZES = %i[sm md lg].freeze
  DEFAULT_VARIANT = :primary
  DEFAULT_SIZE = :md

  renders_one :icon, ->(name) { IconComponent.new(name: name, size: 16) }

  def initialize(variant: DEFAULT_VARIANT, size: DEFAULT_SIZE, href: nil, type: :button, disabled: false, **html_options)
    @variant = variant
    @size = size
    @href = href
    @type = type
    @disabled = disabled
    @html_options = html_options
  end

  def call
    label = content
    body = safe_join([icon, label].compact)
    options = @html_options.merge(class: class_names("btn", "btn--#{@variant}", "btn--#{@size}", @html_options[:class]))

    if @href
      link_to(body, @href, **options, "aria-disabled": ("true" if @disabled))
    else
      tag.button(body, type: @type, disabled: @disabled, **options)
    end
  end
end
