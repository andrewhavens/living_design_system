# A surface that groups related content: a recipe summary, a form section, a list.
#
# @example A recipe
#   <div class="max-w-sm">
#     <%= render Components::Card.new(eyebrow: "Dinner · 35 min", title: "Saffron risotto") do %>
#       <p>Arborio rice, slowly fed with stock, finished with butter and a pinch of saffron.</p>
#       <div class="mt-4 flex items-center gap-2">
#         <%= render Components::Avatar.new(name: "Priya Raman", size: :sm) %>
#         <span class="text-sm text-stone-500">Priya Raman</span>
#       </div>
#     <% end %>
#   </div>
#
# @example Content only
#   <%= render(Components::Card.new) { "A card without a title is just a surface." } %>
#
# @param title [String] Heading at the top of the card
# @param eyebrow [String] A small label above the title, such as a category
class Components::Card < Components::Base
  def initialize(title: nil, eyebrow: nil)
    @title = title
    @eyebrow = eyebrow
  end

  def view_template(&)
    article(class: "rounded-2xl border border-stone-200 bg-white p-6 shadow-sm") do
      p(class: "mb-1 text-xs font-semibold tracking-widest text-orange-700 uppercase") { @eyebrow } if @eyebrow
      h3(class: "mb-2 font-serif text-2xl text-stone-900") { @title } if @title
      div(class: "text-stone-600", &)
    end
  end
end
