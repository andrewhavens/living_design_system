# What people see when there's nothing to show yet: an empty list, a search with no results.
#
# @note Say what will appear here and offer the action that fills it.
#
# @example A first-run list
#   <%= render EmptyStateComponent.new(icon: :inbox, title: "No invoices yet", description: "Invoices you send will show up here.") do |empty| %>
#     <% empty.with_action do %>
#       <%= render ButtonComponent.new do |button| %>
#         <% button.with_icon(:plus) %>
#         New invoice
#       <% end %>
#     <% end %>
#   <% end %>
#
# @example No search results
#   <%= render EmptyStateComponent.new(icon: :search, title: "No projects match “atlas”", description: "Check the spelling, or try a shorter search.") %>
#
# @param title [String] What's missing, in a few words
# @param description [String] What will appear here, or what to try next
# @param icon [Symbol] An icon name. See <code>IconComponent</code>.
class EmptyStateComponent < ApplicationComponent
  renders_one :action

  def initialize(title:, description: nil, icon: :inbox)
    @title = title
    @description = description
    @icon = icon
  end
end
