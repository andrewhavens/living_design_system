# A small set of line icons, drawn on a 24px grid and colored by the surrounding text.
#
# @note Icons next to a label are decoration. Give an icon a label only when it stands alone.
#
# @example The set
#   <div class="cluster">
#     <% IconComponent::PATHS.each_key do |name| %>
#       <%= render IconComponent.new(name: name) %>
#     <% end %>
#   </div>
#
# @example Sizes
#   <div class="cluster">
#     <%= render IconComponent.new(name: :search, size: 16) %>
#     <%= render IconComponent.new(name: :search, size: 20) %>
#     <%= render IconComponent.new(name: :search, size: 32) %>
#   </div>
#
# @example Standing alone, with a label
#   <%= render IconComponent.new(name: :alert, label: "Payment failed") %>
#
# @param name [Symbol] <%= one_of(IconComponent::PATHS.keys) %>
# @param size [Integer] Width and height, in pixels
# @param label [String] Read out by screen readers. Without one, the icon is hidden from them.
class IconComponent < ApplicationComponent
  PATHS = {
    alert: "M12 4l9 16H3L12 4zM12 10v4M12 17h.01",
    arrow_right: "M5 12h14M13 6l6 6-6 6",
    check: "M5 12.5l4.5 4.5L19 7.5",
    chevron_down: "M6 9l6 6 6-6",
    download: "M12 4v11M7 11l5 5 5-5M5 20h14",
    inbox: "M4 13l2.5-8h11L20 13v6H4v-6zM4 13h5l1 2h4l1-2h5",
    info: "M12 3a9 9 0 1 0 0 18 9 9 0 0 0 0-18zM12 11v5M12 8h.01",
    plus: "M12 5v14M5 12h14",
    search: "M11 4a7 7 0 1 0 0 14 7 7 0 0 0 0-14zM20 20l-4-4",
    trash: "M4 7h16M10 11v6M14 11v6M6 7l1 12a2 2 0 0 0 2 2h6a2 2 0 0 0 2-2l1-12M9 7V4h6v3",
    x: "M6 6l12 12M18 6L6 18"
  }.freeze

  def initialize(name:, size: 20, label: nil)
    @name = name
    @size = size
    @label = label
  end

  def call
    tag.svg(
      tag.path(d: PATHS.fetch(@name.to_sym)),
      class: "icon",
      width: @size,
      height: @size,
      viewBox: "0 0 24 24",
      fill: "none",
      stroke: "currentColor",
      "stroke-width": 2,
      "stroke-linecap": "round",
      "stroke-linejoin": "round",
      role: ("img" if @label),
      "aria-label": @label,
      "aria-hidden": ("true" unless @label)
    )
  end
end
