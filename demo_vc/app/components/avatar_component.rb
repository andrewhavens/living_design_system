# A person, shown as their initials on a color picked from their name.
#
# The same name always gets the same color, so people stay recognizable across the app.
#
# @example People
#   <div class="cluster">
#     <%= render AvatarComponent.new(name: "Amara Okafor") %>
#     <%= render AvatarComponent.new(name: "Jonas Lindqvist") %>
#     <%= render AvatarComponent.new(name: "Mei Tanaka") %>
#     <%= render AvatarComponent.new(name: "Rafael Souza") %>
#   </div>
#
# @example Sizes
#   <div class="cluster">
#     <%= render AvatarComponent.new(name: "Amara Okafor", size: :sm) %>
#     <%= render AvatarComponent.new(name: "Amara Okafor", size: :md) %>
#     <%= render AvatarComponent.new(name: "Amara Okafor", size: :lg) %>
#   </div>
#
# @example Beside a name
#   <div class="cluster">
#     <%= render AvatarComponent.new(name: "Mei Tanaka") %>
#     <div>
#       <div class="text-strong">Mei Tanaka</div>
#       <div class="text-muted text-small">Product designer</div>
#     </div>
#   </div>
#
# @param name [String] The person's full name. Shown as a tooltip and read by screen readers.
# @param size [Symbol] <%= one_of(AvatarComponent::SIZES) %>
class AvatarComponent < ApplicationComponent
  SIZES = %i[sm md lg].freeze
  DEFAULT_SIZE = :md

  def initialize(name:, size: DEFAULT_SIZE)
    @name = name
    @size = size
  end

  def call
    tag.span(initials, class: "avatar avatar--#{@size}", style: "--avatar-hue: #{hue}", title: @name, role: "img", "aria-label": @name)
  end

  private

  def initials
    @name.split.map(&:first).values_at(0, -1).uniq.join.upcase
  end

  def hue
    @name.sum * 37 % 360
  end
end
