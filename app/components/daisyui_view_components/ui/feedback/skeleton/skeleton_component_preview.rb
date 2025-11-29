# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Feedback
      module Skeleton
        class SkeletonComponentPreview < ViewComponent::Preview
          # Basic skeleton
          # @label Default
          def default
            render(Component.new(css_classes: "h-32 w-32"))
          end

          # Circle skeleton
          # @label Circle
          def circle
            render(Component.new(css_classes: "h-16 w-16 rounded-full"))
          end

          # Skeleton with text animation
          # @label Text Animation
          def text_animation
            render(Component.new(text: true, tag: :span)) do
              "AI is thinking harder..."
            end
          end

          # Skeleton card layout - circle with content
          # @label Card Layout Circle
          def card_layout_circle
            '<div class="flex w-52 flex-col gap-4">
              <div class="flex items-center gap-4">
                '.html_safe +
            render(Component.new(css_classes: "h-16 w-16 shrink-0 rounded-full")) +
            '<div class="flex flex-col gap-4">
                  '.html_safe +
            render(Component.new(css_classes: "h-4 w-20")) +
            render(Component.new(css_classes: "h-4 w-28")) +
            '</div>
              </div>
              '.html_safe +
            render(Component.new(css_classes: "h-32 w-full")) +
            '</div>'.html_safe
          end

          # Skeleton card layout - rectangle with content
          # @label Card Layout Rectangle
          def card_layout_rectangle
            '<div class="flex w-52 flex-col gap-4">
              '.html_safe +
            render(Component.new(css_classes: "h-32 w-full")) +
            render(Component.new(css_classes: "h-4 w-28")) +
            render(Component.new(css_classes: "h-4 w-full")) +
            render(Component.new(css_classes: "h-4 w-full")) +
            '</div>'.html_safe
          end

          # Small skeleton
          # @label Small
          def small
            render(Component.new(css_classes: "h-4 w-20"))
          end

          # Medium skeleton
          # @label Medium
          def medium
            render(Component.new(css_classes: "h-8 w-32"))
          end

          # Large skeleton
          # @label Large
          def large
            render(Component.new(css_classes: "h-16 w-48"))
          end

          # Full width skeleton
          # @label Full Width
          def full_width
            render(Component.new(css_classes: "h-4 w-full"))
          end

          # Skeleton with custom classes
          # @label Custom Styling
          def custom_styling
            render(Component.new(css_classes: "h-12 w-12 rounded-lg bg-base-300"))
          end
        end
      end
    end
  end
end

