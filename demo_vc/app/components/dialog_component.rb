# A dialog asks for a decision before anything else happens. It opens over the page and
# keeps focus until it's closed.
#
# Open it from any element with a data-dialog-open attribute set to the dialog's id. Anything inside
# it with a data-dialog-close attribute closes it, and so does the Escape key.
#
# @note Use a dialog for a decision that can't wait. If people might want to look at the page behind it, put the content on the page.
#
# @example Confirming a delete
#   <%= render ButtonComponent.new(variant: :danger, data: {dialog_open: "delete-project"}) do |button| %>
#     <% button.with_icon(:trash) %>
#     Delete project
#   <% end %>
#
#   <%= render DialogComponent.new(id: "delete-project", title: "Delete this project?") do |dialog| %>
#     <p>Its 14 tasks and 3 files will be deleted with it. This can't be undone.</p>
#     <% dialog.with_footer do %>
#       <%= render(ButtonComponent.new(variant: :secondary, data: {dialog_close: true})) { "Keep project" } %>
#       <%= render(ButtonComponent.new(variant: :danger, data: {dialog_close: true})) { "Delete project" } %>
#     <% end %>
#   <% end %>
#
# @example With a form
#   <%= render(ButtonComponent.new(variant: :secondary, data: {dialog_open: "invite-teammate"})) { "Invite a teammate" } %>
#
#   <%= render DialogComponent.new(id: "invite-teammate", title: "Invite a teammate") do |dialog| %>
#     <%= render Forms::FieldComponent.new(label: "Email", name: "invite_email", type: :email, placeholder: "name@company.com") %>
#     <% dialog.with_footer do %>
#       <%= render(ButtonComponent.new(variant: :ghost, data: {dialog_close: true})) { "Cancel" } %>
#       <%= render(ButtonComponent.new(data: {dialog_close: true})) { "Send invite" } %>
#     <% end %>
#   <% end %>
#
# @param id [String] Unique on the page. The element that opens the dialog refers to it.
# @param title [String] The question or task, as the dialog's heading
class DialogComponent < ApplicationComponent
  renders_one :footer

  def initialize(id:, title:)
    @id = id
    @title = title
  end
end
