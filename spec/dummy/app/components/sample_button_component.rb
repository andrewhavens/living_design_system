# A button for primary and secondary actions.
#
# It submits its form unless it's given a type.
# @note Use one primary button per page.
#   Pair it with a secondary button.
# @example Primary
#   <%= render SampleButtonComponent.new(label: "Save") %>
# @example Secondary
#   <%= render SampleButtonComponent.new(label: "Cancel", style: :secondary) %>
# @param label [String] Text on the button
# @param style [Symbol] <%= one_of(SampleButtonComponent::STYLE_OPTIONS) %>
# @param size [Symbol] Button size
class SampleButtonComponent < ViewComponent::Base
  DEFAULT_STYLE = :primary
  STYLE_OPTIONS = [:primary, :secondary]

  renders_one :icon
  renders_many :badges

  def initialize(label:, style: DEFAULT_STYLE, size: :medium, disabled: false, **html_options, &block)
    @label = label
    @style = style
    @size = size
    @disabled = disabled
  end

  def call
    tag.button(@label, class: "sample-button sample-button--#{@style}", disabled: @disabled)
  end
end
