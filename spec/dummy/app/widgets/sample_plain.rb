# A component that isn't a ViewComponent: no suffix, a namespace, and no declared slots.
# @example Plain
#   <%= render Widgets::SamplePlain.new(text: "Plain") %>
# @param text [String] What it says
class Widgets::SamplePlain
  def initialize(text: "Hello")
    @text = text
  end

  def render_in(view_context)
    view_context.tag.p(@text, id: "sample-plain")
  end
end
