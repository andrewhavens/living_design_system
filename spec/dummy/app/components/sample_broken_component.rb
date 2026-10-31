# A component whose example fails.
# @example Broken
#   <%= render SampleBrokenComponent.new %>
# @example Working
#   <p id="working-example">Still here</p>
class SampleBrokenComponent < ViewComponent::Base
  def call
    raise "Boom"
  end
end
