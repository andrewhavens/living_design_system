module Forms
  # A text input with its label, and a hint or an error underneath.
  #
  # @note Every field has a visible label. Placeholders disappear when people type, so they can't stand in for one.
  #
  # @example Label and hint
  #   <%= render Forms::FieldComponent.new(label: "Company name", name: "company", hint: "Shown on your invoices.") %>
  #
  # @example With a value and an error
  #   <%= render Forms::FieldComponent.new(label: "Email", name: "email", type: :email, value: "amara@northwind", error: "Enter a full email address, like name@company.com.") %>
  #
  # @example Required
  #   <%= render Forms::FieldComponent.new(label: "Project name", name: "project", required: true, placeholder: "Website redesign") %>
  #
  # @example Longer text
  #   <%= render Forms::FieldComponent.new(label: "Notes", name: "notes", type: :textarea, hint: "Only your team can see these.") %>
  #
  # @param label [String] The field's visible label
  # @param name [String] The input's <code>name</code>, and the base of its <code>id</code>
  # @param type [Symbol] An input type, such as <code>:email</code> or <code>:password</code>. <code>:textarea</code> gives a multi-line field.
  # @param value [String] The current value
  # @param hint [String] Help shown under the field
  # @param error [String] Replaces the hint and marks the field invalid
  # @param required [Boolean] Marks the label and sets <code>required</code> on the input
  # @param placeholder [String] An example of what to type
  class FieldComponent < ApplicationComponent
    def initialize(label:, name:, type: :text, value: nil, hint: nil, error: nil, required: false, placeholder: nil)
      @label = label
      @name = name
      @type = type
      @value = value
      @hint = hint
      @error = error
      @required = required
      @placeholder = placeholder
    end

    def field_id
      "field-#{@name.to_s.parameterize}"
    end

    def input_options
      {
        id: field_id,
        name: @name,
        class: "field__input",
        required: @required,
        placeholder: @placeholder,
        "aria-invalid": ("true" if @error),
        "aria-describedby": ("#{field_id}-help" if @error || @hint)
      }
    end
  end
end
