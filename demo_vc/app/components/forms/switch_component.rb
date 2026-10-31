module Forms
  # Turns a single setting on or off. The change applies straight away.
  #
  # @note For a choice that waits for a Save button, use a checkbox.
  #
  # @example On and off
  #   <div class="stack">
  #     <%= render Forms::SwitchComponent.new(label: "Email me when an invoice is paid", name: "notify_paid", checked: true) %>
  #     <%= render Forms::SwitchComponent.new(label: "Weekly summary", name: "weekly_summary") %>
  #   </div>
  #
  # @example With a description
  #   <%= render Forms::SwitchComponent.new(label: "Public link", name: "public_link", description: "Anyone with the link can view this project.") %>
  #
  # @example Disabled
  #   <%= render Forms::SwitchComponent.new(label: "Single sign-on", name: "sso", description: "Available on the Business plan.", disabled: true) %>
  #
  # @param label [String] What the switch controls
  # @param name [String] The input's <code>name</code>
  # @param checked [Boolean] Whether it starts on
  # @param description [String] A line of detail under the label
  # @param disabled [Boolean] Shows the setting but stops it changing
  class SwitchComponent < ApplicationComponent
    def initialize(label:, name:, checked: false, description: nil, disabled: false)
      @label = label
      @name = name
      @checked = checked
      @description = description
      @disabled = disabled
    end
  end
end
