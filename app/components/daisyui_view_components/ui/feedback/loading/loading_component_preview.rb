# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Feedback
      module Loading
        class LoadingComponentPreview < ViewComponent::Preview
          # Default spinner (medium size)
          # @label Default
          def default
            render(Component.new)
          end

          # Spinner sizes
          # @label Spinner Sizes
          def spinner_sizes
            render do
              '<div class="flex gap-4 items-center">'.html_safe +
                render(Component.new(style: :spinner, size: :xs)) +
                '<span class="text-sm">xs</span>'.html_safe +
                render(Component.new(style: :spinner, size: :sm)) +
                '<span class="text-sm">sm</span>'.html_safe +
                render(Component.new(style: :spinner, size: :md)) +
                '<span class="text-sm">md</span>'.html_safe +
                render(Component.new(style: :spinner, size: :lg)) +
                '<span class="text-sm">lg</span>'.html_safe +
                render(Component.new(style: :spinner, size: :xl)) +
                '<span class="text-sm">xl</span>'.html_safe +
                '</div>'.html_safe
            end
          end

          # Dots animation
          # @label Dots
          def dots
            render do
              '<div class="flex gap-4 items-center">'.html_safe +
                render(Component.new(style: :dots, size: :xs)) +
                render(Component.new(style: :dots, size: :sm)) +
                render(Component.new(style: :dots, size: :md)) +
                render(Component.new(style: :dots, size: :lg)) +
                render(Component.new(style: :dots, size: :xl)) +
                '</div>'.html_safe
            end
          end

          # Ring animation
          # @label Ring
          def ring
            render do
              '<div class="flex gap-4 items-center">'.html_safe +
                render(Component.new(style: :ring, size: :xs)) +
                render(Component.new(style: :ring, size: :sm)) +
                render(Component.new(style: :ring, size: :md)) +
                render(Component.new(style: :ring, size: :lg)) +
                render(Component.new(style: :ring, size: :xl)) +
                '</div>'.html_safe
            end
          end

          # Ball animation
          # @label Ball
          def ball
            render do
              '<div class="flex gap-4 items-center">'.html_safe +
                render(Component.new(style: :ball, size: :xs)) +
                render(Component.new(style: :ball, size: :sm)) +
                render(Component.new(style: :ball, size: :md)) +
                render(Component.new(style: :ball, size: :lg)) +
                render(Component.new(style: :ball, size: :xl)) +
                '</div>'.html_safe
            end
          end

          # Bars animation
          # @label Bars
          def bars
            render do
              '<div class="flex gap-4 items-center">'.html_safe +
                render(Component.new(style: :bars, size: :xs)) +
                render(Component.new(style: :bars, size: :sm)) +
                render(Component.new(style: :bars, size: :md)) +
                render(Component.new(style: :bars, size: :lg)) +
                render(Component.new(style: :bars, size: :xl)) +
                '</div>'.html_safe
            end
          end

          # Infinity animation
          # @label Infinity
          def infinity
            render do
              '<div class="flex gap-4 items-center">'.html_safe +
                render(Component.new(style: :infinity, size: :xs)) +
                render(Component.new(style: :infinity, size: :sm)) +
                render(Component.new(style: :infinity, size: :md)) +
                render(Component.new(style: :infinity, size: :lg)) +
                render(Component.new(style: :infinity, size: :xl)) +
                '</div>'.html_safe
            end
          end

          # Colored spinners
          # @label Colors
          def colors
            render do
              '<div class="flex gap-4 items-center">'.html_safe +
                render(Component.new(style: :spinner, color: :primary)) +
                render(Component.new(style: :spinner, color: :secondary)) +
                render(Component.new(style: :spinner, color: :accent)) +
                render(Component.new(style: :spinner, color: :neutral)) +
                render(Component.new(style: :spinner, color: :info)) +
                render(Component.new(style: :spinner, color: :success)) +
                render(Component.new(style: :spinner, color: :warning)) +
                render(Component.new(style: :spinner, color: :error)) +
                '</div>'.html_safe
            end
          end

          # All styles comparison
          # @label All Styles
          def all_styles
            render do
              '<div class="flex flex-col gap-6">'.html_safe +
                '<div class="flex gap-4 items-center"><span class="w-20 text-sm font-semibold">Spinner:</span>'.html_safe +
                render(Component.new(style: :spinner, size: :md)) +
                '</div>'.html_safe +
                '<div class="flex gap-4 items-center"><span class="w-20 text-sm font-semibold">Dots:</span>'.html_safe +
                render(Component.new(style: :dots, size: :md)) +
                '</div>'.html_safe +
                '<div class="flex gap-4 items-center"><span class="w-20 text-sm font-semibold">Ring:</span>'.html_safe +
                render(Component.new(style: :ring, size: :md)) +
                '</div>'.html_safe +
                '<div class="flex gap-4 items-center"><span class="w-20 text-sm font-semibold">Ball:</span>'.html_safe +
                render(Component.new(style: :ball, size: :md)) +
                '</div>'.html_safe +
                '<div class="flex gap-4 items-center"><span class="w-20 text-sm font-semibold">Bars:</span>'.html_safe +
                render(Component.new(style: :bars, size: :md)) +
                '</div>'.html_safe +
                '<div class="flex gap-4 items-center"><span class="w-20 text-sm font-semibold">Infinity:</span>'.html_safe +
                render(Component.new(style: :infinity, size: :md)) +
                '</div>'.html_safe +
                '</div>'.html_safe
            end
          end
        end
      end
    end
  end
end

