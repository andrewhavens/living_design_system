# Links back to the current page with a sort param.
# @example Sort link and current-page form
#   <%= render SampleSortLinkComponent.new %>
#   <%= form_with(id: "current-page-form") do |form| %>
#     <%= form.submit "Go" %>
#   <% end %>
class SampleSortLinkComponent < ViewComponent::Base
  def call
    helpers.link_to("Sort by name", helpers.url_for(sort: :name), id: "sort-link")
  end
end
