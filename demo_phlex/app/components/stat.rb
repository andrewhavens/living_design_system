# One number that matters, with how it has changed.
#
# @example A row of stats
#   <div class="grid gap-4 sm:grid-cols-3">
#     <%= render Components::Stat.new(label: "Recipes published", value: "1,284", change: "+36", trend: :up, hint: "this month") %>
#     <%= render Components::Stat.new(label: "Cooked this week", value: "9,410", change: "+12%", trend: :up, hint: "vs. last week") %>
#     <%= render Components::Stat.new(label: "Abandoned drafts", value: "73", change: "+9", trend: :down, hint: "this month") %>
#   </div>
#
# @example Without a change
#   <div class="max-w-xs">
#     <%= render Components::Stat.new(label: "Average rating", value: "4.6") %>
#   </div>
#
# @param label [String] What the number measures
# @param value [String] The number, already formatted
# @param change [String] The difference from the last period, already formatted
# @param trend [Symbol] Whether the change is good news. <%= one_of(Components::Stat::TRENDS.keys) %>
# @param hint [String] What the change is compared with
class Components::Stat < Components::Base
  TRENDS = {
    up: "text-emerald-700",
    down: "text-red-700",
    flat: "text-stone-600"
  }.freeze

  def initialize(label:, value:, change: nil, trend: :flat, hint: nil)
    @label = label
    @value = value
    @change = change
    @trend = trend
    @hint = hint
  end

  def view_template
    div(class: "rounded-2xl border border-stone-200 bg-white p-5 shadow-sm") do
      div(class: "text-sm text-stone-500") { @label }
      div(class: "mt-1 font-serif text-4xl text-stone-900 tabular-nums") { @value }
      if @change
        div(class: "mt-2 text-sm text-stone-500") do
          span(class: ["font-semibold", TRENDS.fetch(@trend)]) { @change }
          plain " #{@hint}" if @hint
        end
      end
    end
  end
end
