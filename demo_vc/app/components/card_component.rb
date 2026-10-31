# A surface that groups related content: a form section, a summary, a list.
#
# @example Title and content
#   <%= render CardComponent.new(title: "Billing address", description: "Shown on your invoices.") do %>
#     <p>Northwind Trading Co.<br>48 Harbour Street<br>Wellington 6011</p>
#   <% end %>
#
# @example With actions and a footer
#   <%= render CardComponent.new(title: "Team members", description: "3 of 5 seats used") do |card| %>
#     <% card.with_actions do %>
#       <%= render ButtonComponent.new(variant: :secondary, size: :sm) do |button| %>
#         <% button.with_icon(:plus) %>
#         Invite
#       <% end %>
#     <% end %>
#     <div class="stack">
#       <% ["Amara Okafor", "Jonas Lindqvist", "Mei Tanaka"].each do |name| %>
#         <div class="cluster">
#           <%= render AvatarComponent.new(name: name, size: :sm) %>
#           <span><%= name %></span>
#         </div>
#       <% end %>
#     </div>
#     <% card.with_footer do %>
#       <span class="text-muted text-small">Need more seats? Upgrade your plan.</span>
#     <% end %>
#   <% end %>
#
# @example Content only
#   <%= render CardComponent.new do %>
#     <p>A card without a title is just a surface.</p>
#   <% end %>
#
# @param title [String] Heading at the top of the card
# @param description [String] A line of supporting text under the title
class CardComponent < ApplicationComponent
  renders_one :actions
  renders_one :footer

  def initialize(title: nil, description: nil)
    @title = title
    @description = description
  end

  def header?
    @title.present? || actions?
  end
end
