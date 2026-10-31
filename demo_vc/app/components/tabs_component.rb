# Switches between views of the same thing. Each tab is a link back to the current page
# with a query param, so the selected tab survives a reload and can be shared.
#
# @example Tabs that link to this page
#   <%= render TabsComponent.new(tabs: {overview: "Overview", activity: "Activity", settings: "Settings"}) %>
#   <p class="text-muted">Showing <strong><%= params[:tab] || "overview" %></strong>. Click a tab and watch the URL.</p>
#
# @example With its own param
#   <%= render TabsComponent.new(tabs: {open: "Open", paid: "Paid", overdue: "Overdue"}, param: :status) %>
#
# @param tabs [Hash] Each tab's param value and its label
# @param param [Symbol] The query param that holds the selected tab
class TabsComponent < ApplicationComponent
  def initialize(tabs:, param: :tab)
    @tabs = tabs
    @param = param
  end

  def current?(key)
    (helpers.params[@param].presence || @tabs.keys.first).to_s == key.to_s
  end

  def tab_url(key)
    helpers.url_for(@param => key)
  end
end
