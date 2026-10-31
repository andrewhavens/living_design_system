# A dialog.
# @example Open
#   <%= render SampleDialogComponent.new %>
# @example Open
#   <%= render SampleDialogComponent.new %>
class SampleDialogComponent < ViewComponent::Base
  def call
    tag.dialog("Are you sure?", id: "sample-dialog", open: true)
  end
end
