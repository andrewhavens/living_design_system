# A message that needs attention, set in the page where it applies.
#
# @note Say what happened and what to do next. Keep it to a sentence or two.
#
# @example Tones
#   <div class="stack">
#     <%= render AlertComponent.new(title: "Your trial ends in 3 days") do %>
#       Add a payment method to keep your projects after Friday.
#     <% end %>
#     <%= render AlertComponent.new(tone: :success, title: "Invoice sent") do %>
#       We emailed invoice #1042 to billing@northwind.example.
#     <% end %>
#     <%= render AlertComponent.new(tone: :warning, title: "Storage is almost full") do %>
#       You've used 9.4 GB of 10 GB.
#     <% end %>
#     <%= render AlertComponent.new(tone: :danger, title: "Payment failed") do %>
#       Your card ending in 4242 was declined.
#     <% end %>
#   </div>
#
# @example With an action
#   <%= render AlertComponent.new(tone: :danger, title: "Payment failed") do |alert| %>
#     Your card ending in 4242 was declined.
#     <% alert.with_action do %>
#       <%= render(ButtonComponent.new(variant: :secondary, size: :sm)) { "Update card" } %>
#     <% end %>
#   <% end %>
#
# @example Without a title
#   <%= render(AlertComponent.new) { "Changes are saved automatically." } %>
#
# @param tone [Symbol] <%= one_of(AlertComponent::TONES.keys) %>
# @param title [String] A short summary, in bold above the message
class AlertComponent < ApplicationComponent
  # Each tone and its icon.
  TONES = {info: :info, success: :check, warning: :alert, danger: :alert}.freeze
  DEFAULT_TONE = :info

  renders_one :action

  def initialize(tone: DEFAULT_TONE, title: nil)
    @tone = tone
    @title = title
  end

  def icon_name
    TONES.fetch(@tone)
  end
end
