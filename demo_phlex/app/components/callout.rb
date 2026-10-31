# A message that needs attention, set in the page where it applies.
#
# @note Say what happened and what to do next, in a sentence or two.
#
# @example Tones
#   <div class="grid gap-4">
#     <%= render Components::Callout.new(title: "This recipe is a draft") do %>
#       Only you can see it until you publish.
#     <% end %>
#     <%= render Components::Callout.new(tone: :success, title: "Published") do %>
#       Saffron risotto is live, and your 214 followers have been told.
#     <% end %>
#     <%= render Components::Callout.new(tone: :warning, title: "Two steps have no timing") do %>
#       Cooks plan around timings. Add them before you publish.
#     <% end %>
#     <%= render Components::Callout.new(tone: :danger, title: "We couldn't save your photo") do %>
#       It's larger than 10 MB. Try a smaller one.
#     <% end %>
#   </div>
#
# @example Without a title
#   <%= render(Components::Callout.new) { "Changes are saved as you type." } %>
#
# @param tone [Symbol] <%= one_of(Components::Callout::TONES.keys) %>
# @param title [String] A short summary, in bold above the message
class Components::Callout < Components::Base
  TONES = {
    info: "border-stone-300 bg-white text-stone-900",
    success: "border-emerald-300 bg-emerald-50 text-emerald-900",
    warning: "border-amber-300 bg-amber-50 text-amber-900",
    danger: "border-red-300 bg-red-50 text-red-900"
  }.freeze

  def initialize(tone: :info, title: nil)
    @tone = tone
    @title = title
  end

  def view_template(&)
    div(role: ((@tone == :danger) ? "alert" : "status"), class: ["rounded-xl border-l-4 px-4 py-3 text-sm shadow-sm", TONES.fetch(@tone)]) do
      p(class: "font-semibold") { @title } if @title
      div(class: "opacity-80", &)
    end
  end
end
