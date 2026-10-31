# A cook, shown as their initials on a color picked from their name.
#
# @example People
#   <div class="flex items-center gap-3">
#     <%= render Components::Avatar.new(name: "Priya Raman") %>
#     <%= render Components::Avatar.new(name: "Tomás Herrera") %>
#     <%= render Components::Avatar.new(name: "Ingrid Solberg") %>
#     <%= render Components::Avatar.new(name: "Kwame Mensah") %>
#   </div>
#
# @example Sizes
#   <div class="flex items-center gap-3">
#     <%= render Components::Avatar.new(name: "Priya Raman", size: :sm) %>
#     <%= render Components::Avatar.new(name: "Priya Raman", size: :md) %>
#     <%= render Components::Avatar.new(name: "Priya Raman", size: :lg) %>
#   </div>
#
# @param name [String] The person's full name. Shown as a tooltip and read by screen readers.
# @param size [Symbol] <%= one_of(Components::Avatar::SIZES.keys) %>
class Components::Avatar < Components::Base
  SIZES = {
    sm: "size-7 text-[0.6875rem]",
    md: "size-10 text-sm",
    lg: "size-14 text-lg"
  }.freeze

  PALETTE = [
    "bg-orange-100 text-orange-800",
    "bg-emerald-100 text-emerald-800",
    "bg-sky-100 text-sky-800",
    "bg-rose-100 text-rose-800",
    "bg-violet-100 text-violet-800"
  ].freeze

  def initialize(name:, size: :md)
    @name = name
    @size = size
  end

  def view_template
    span(role: "img", aria_label: @name, title: @name, class: ["inline-grid shrink-0 place-items-center rounded-full font-semibold", SIZES.fetch(@size), color]) do
      initials
    end
  end

  private

  def initials
    @name.split.map { |part| part[0] }.values_at(0, -1).uniq.join.upcase
  end

  def color
    PALETTE[@name.sum % PALETTE.size]
  end
end
