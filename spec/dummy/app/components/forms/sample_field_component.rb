module Forms
  # A labelled text field.
  class SampleFieldComponent < ViewComponent::Base
    def call
      tag.input(type: "text")
    end
  end
end
