# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Layout
      module Mask
        class MaskComponentPreview < ViewComponent::Preview
          # Default squircle mask
          # @label Default (Squircle)
          def default
            render(Component.new(style: :squircle)) do
              '<img src="https://img.daisyui.com/images/stock/photo-1567653418876-5bb0e566e1c2.webp" alt="Squircle mask" />'.html_safe
            end
          end

          # Heart mask
          # @label Heart
          def heart
            render(Component.new(style: :heart)) do
              '<img src="https://img.daisyui.com/images/stock/photo-1567653418876-5bb0e566e1c2.webp" alt="Heart mask" />'.html_safe
            end
          end

          # Circle mask
          # @label Circle
          def circle
            render(Component.new(style: :circle)) do
              '<img src="https://img.daisyui.com/images/stock/photo-1567653418876-5bb0e566e1c2.webp" alt="Circle mask" />'.html_safe
            end
          end

          # Square mask
          # @label Square
          def square
            render(Component.new(style: :square)) do
              '<img src="https://img.daisyui.com/images/stock/photo-1567653418876-5bb0e566e1c2.webp" alt="Square mask" />'.html_safe
            end
          end

          # Star mask
          # @label Star
          def star
            render(Component.new(style: :star)) do
              '<img src="https://img.daisyui.com/images/stock/photo-1567653418876-5bb0e566e1c2.webp" alt="Star mask" />'.html_safe
            end
          end

          # Triangle masks
          # @label Triangles
          def triangles
            render(Component.new(style: :triangle)) do
              '<img src="https://img.daisyui.com/images/stock/photo-1567653418876-5bb0e566e1c2.webp" alt="Triangle up" class="w-32 h-32 object-cover" />'.html_safe
            end
          end

          # Hexagon masks
          # @label Hexagons
          def hexagons
            render(Component.new(style: :hexagon)) do
              '<img src="https://img.daisyui.com/images/stock/photo-1567653418876-5bb0e566e1c2.webp" alt="Hexagon vertical" class="w-32 h-32 object-cover" />'.html_safe
            end
          end

          # Polygon shapes
          # @label Polygons
          def polygons
            render(Component.new(style: :pentagon)) do
              '<img src="https://img.daisyui.com/images/stock/photo-1567653418876-5bb0e566e1c2.webp" alt="Pentagon" class="w-32 h-32 object-cover" />'.html_safe
            end
          end

          # Half masks
          # @label Half Masks
          def half_masks
            render(Component.new(style: :circle, half: 1)) do
              '<img src="https://img.daisyui.com/images/stock/photo-1567653418876-5bb0e566e1c2.webp" alt="Half circle 1" class="w-32 h-32 object-cover" />'.html_safe
            end
          end

          # Mask with custom content
          # @label With Content
          def with_content
            render(Component.new(style: :circle, css_classes: "w-32 h-32 bg-primary text-primary-content")) do
              '<div class="flex items-center justify-center h-full">
                <span class="text-2xl font-bold">MASK</span>
              </div>'.html_safe
            end
          end

          # All shapes grid
          # @label All Shapes
          def all_shapes
            render(Component.new(style: :star)) do
              '<img src="https://img.daisyui.com/images/stock/photo-1567653418876-5bb0e566e1c2.webp" alt="Star" class="w-24 h-24 object-cover" />'.html_safe
            end
          end
        end
      end
    end
  end
end

