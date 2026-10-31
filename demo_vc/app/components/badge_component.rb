# A short label for a status or a count, set beside the thing it describes.
#
# @note A badge's color carries meaning, so keep the tones consistent: green for done, amber for waiting, red for failed.
#
# @example Tones
#   <div class="cluster">
#     <%= render(BadgeComponent.new) { "Draft" } %>
#     <%= render(BadgeComponent.new(tone: :info)) { "In review" } %>
#     <%= render(BadgeComponent.new(tone: :success)) { "Paid" } %>
#     <%= render(BadgeComponent.new(tone: :warning)) { "Due soon" } %>
#     <%= render(BadgeComponent.new(tone: :danger)) { "Overdue" } %>
#   </div>
#
# @example With a dot
#   <div class="cluster">
#     <%= render(BadgeComponent.new(tone: :success, dot: true)) { "Online" } %>
#     <%= render(BadgeComponent.new(dot: true)) { "Away" } %>
#   </div>
#
# @param tone [Symbol] <%= one_of(BadgeComponent::TONES) %>
# @param dot [Boolean] Shows a dot before the label, for live statuses
class BadgeComponent < ApplicationComponent
  TONES = %i[neutral info success warning danger].freeze
  DEFAULT_TONE = :neutral

  def initialize(tone: DEFAULT_TONE, dot: false)
    @tone = tone
    @dot = dot
  end

  def call
    tag.span(class: class_names("badge", "badge--#{@tone}")) do
      safe_join([(tag.span(class: "badge__dot") if @dot), content].compact)
    end
  end
end
