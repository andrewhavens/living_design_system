# One number that matters, with how it has changed.
#
# @note Compare like with like: say what period the change covers.
#
# @example A row of stats
#   <div class="grid">
#     <%= render StatComponent.new(label: "Revenue", value: "$48,210", change: "+12.4%", trend: :up, hint: "vs. last month") %>
#     <%= render StatComponent.new(label: "Active projects", value: "132", change: "+8", trend: :up, hint: "vs. last month") %>
#     <%= render StatComponent.new(label: "Churn", value: "2.1%", change: "+0.4 pts", trend: :down, hint: "vs. last month") %>
#   </div>
#
# @example Without a change
#   <%= render StatComponent.new(label: "Seats in use", value: "3 of 5") %>
#
# @param label [String] What the number measures
# @param value [String] The number, already formatted
# @param change [String] The difference from the last period, already formatted
# @param trend [Symbol] Whether the change is good news. <%= one_of(StatComponent::TRENDS) %>
# @param hint [String] What the change is compared with
class StatComponent < ApplicationComponent
  TRENDS = %i[up down flat].freeze

  def initialize(label:, value:, change: nil, trend: :flat, hint: nil)
    @label = label
    @value = value
    @change = change
    @trend = trend
    @hint = hint
  end
end
