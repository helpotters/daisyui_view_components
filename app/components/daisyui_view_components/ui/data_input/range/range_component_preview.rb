# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataInput
      module Range
        class RangeComponentPreview < ViewComponent::Preview
          # Basic range slider
          # @label Default
          def default
            render(Component.new(min: 0, max: 100, value: 40))
          end

          # Extra small size
          # @label Size XS
          def size_xs
            render(Component.new(min: 0, max: 100, value: 30, size: :xs))
          end

          # Small size
          # @label Size SM
          def size_sm
            render(Component.new(min: 0, max: 100, value: 40, size: :sm))
          end

          # Medium size (default)
          # @label Size MD
          def size_md
            render(Component.new(min: 0, max: 100, value: 50, size: :md))
          end

          # Large size
          # @label Size LG
          def size_lg
            render(Component.new(min: 0, max: 100, value: 60, size: :lg))
          end

          # Extra large size
          # @label Size XL
          def size_xl
            render(Component.new(min: 0, max: 100, value: 70, size: :xl))
          end

          # Neutral color
          # @label Color Neutral
          def color_neutral
            render(Component.new(min: 0, max: 100, value: 40, color: :neutral))
          end

          # Primary color
          # @label Color Primary
          def color_primary
            render(Component.new(min: 0, max: 100, value: 40, color: :primary))
          end

          # Secondary color
          # @label Color Secondary
          def color_secondary
            render(Component.new(min: 0, max: 100, value: 40, color: :secondary))
          end

          # Accent color
          # @label Color Accent
          def color_accent
            render(Component.new(min: 0, max: 100, value: 40, color: :accent))
          end

          # Success color
          # @label Color Success
          def color_success
            render(Component.new(min: 0, max: 100, value: 40, color: :success))
          end

          # Warning color
          # @label Color Warning
          def color_warning
            render(Component.new(min: 0, max: 100, value: 40, color: :warning))
          end

          # Info color
          # @label Color Info
          def color_info
            render(Component.new(min: 0, max: 100, value: 40, color: :info))
          end

          # Error color
          # @label Color Error
          def color_error
            render(Component.new(min: 0, max: 100, value: 40, color: :error))
          end

          # Range slider with step
          # @label With Step
          def with_step
            render(Component.new(min: 0, max: 100, value: 25, step: 25))
          end

          # Disabled range slider
          # @label Disabled
          def disabled
            render(Component.new(min: 0, max: 100, value: 40, disabled: true))
          end

          # Range slider with form attributes
          # @label Form Integration
          def form_integration
            render(Component.new(
              name: "volume",
              id: "volume-slider",
              min: 0,
              max: 100,
              value: 50
            ))
          end

          # Range slider with custom color and no fill
          # @label Custom Color No Fill
          def custom_color_no_fill
            render(Component.new(
              min: 0,
              max: 100,
              value: 40,
              css_classes: "text-blue-300 [--range-bg:orange] [--range-thumb:blue] [--range-fill:0]"
            ))
          end
        end
      end
    end
  end
end

