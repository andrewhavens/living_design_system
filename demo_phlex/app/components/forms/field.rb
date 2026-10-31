# A text input with its label, and a hint or an error underneath.
#
# @note Every field has a visible label. A placeholder disappears when people type, so it can't stand in for one.
#
# @example Label and hint
#   <%= render Components::Forms::Field.new(label: "Recipe name", name: "name", hint: "What you'd call it at the table.") %>
#
# @example With a value and an error
#   <%= render Components::Forms::Field.new(label: "Serves", name: "serves", value: "lots", error: "Enter a number, like 4.") %>
#
# @example With a placeholder
#   <%= render Components::Forms::Field.new(label: "Search recipes", name: "q", type: :search, placeholder: "Risotto, dal, shakshuka…") %>
#
# @param label [String] The field's visible label
# @param name [String] The input's name, and the base of its id
# @param type [Symbol] An input type, such as :email or :search
# @param value [String] The current value
# @param hint [String] Help shown under the field
# @param error [String] Replaces the hint and marks the field invalid
# @param placeholder [String] An example of what to type
class Components::Forms::Field < Components::Base
  INPUT = "w-full rounded-xl border bg-white px-3.5 py-2.5 text-stone-900 shadow-sm placeholder:text-stone-400 " \
    "focus:outline-none focus:ring-4"

  def initialize(label:, name:, type: :text, value: nil, hint: nil, error: nil, placeholder: nil)
    @label = label
    @name = name
    @type = type
    @value = value
    @hint = hint
    @error = error
    @placeholder = placeholder
  end

  def view_template
    div(class: "grid max-w-sm gap-1.5") do
      label(for: field_id, class: "text-sm font-medium text-stone-800") { @label }
      input(id: field_id, name: @name, type: @type, value: @value, placeholder: @placeholder, aria_invalid: (@error ? "true" : nil), class: [INPUT, state])
      if @error
        p(class: "text-sm text-red-700") { @error }
      elsif @hint
        p(class: "text-sm text-stone-500") { @hint }
      end
    end
  end

  private

  def field_id
    "field-#{@name.to_s.parameterize}"
  end

  def state
    @error ? "border-red-500 focus:border-red-500 focus:ring-red-100" : "border-stone-300 focus:border-orange-500 focus:ring-orange-100"
  end
end
