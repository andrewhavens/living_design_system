# A short label for a recipe's status or a dietary tag.
#
# @example Tones
#   <div class="flex flex-wrap items-center gap-2">
#     <%= render(Components::Badge.new) { "Draft" } %>
#     <%= render(Components::Badge.new(tone: :green)) { "Vegetarian" } %>
#     <%= render(Components::Badge.new(tone: :amber)) { "Needs photos" } %>
#     <%= render(Components::Badge.new(tone: :red)) { "Contains nuts" } %>
#   </div>
#
# @example Beside a title
#   <h3 class="flex items-center gap-3 font-serif text-2xl text-stone-900">
#     Saffron risotto
#     <%= render(Components::Badge.new(tone: :green)) { "Vegetarian" } %>
#   </h3>
#
# @param tone [Symbol] <%= one_of(Components::Badge::TONES.keys) %>
class Components::Badge < Components::Base
  TONES = {
    neutral: "bg-stone-200/70 text-stone-700",
    green: "bg-emerald-100 text-emerald-800",
    amber: "bg-amber-100 text-amber-800",
    red: "bg-red-100 text-red-800"
  }.freeze

  def initialize(tone: :neutral)
    @tone = tone
  end

  def view_template(&)
    span(class: ["inline-flex items-center rounded-full px-2.5 py-0.5 font-sans text-xs font-semibold", TONES.fetch(@tone)], &)
  end
end
