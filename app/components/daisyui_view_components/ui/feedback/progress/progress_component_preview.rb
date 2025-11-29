# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Feedback
      module Progress
        class ProgressComponentPreview < ViewComponent::Preview
          # Progress bar with different values
          # @label Default
          def default
            render(Component.new(value: 40, css_classes: "w-56"))
          end

          # Primary color progress
          # @label Primary
          def primary
            render(Component.new(value: 70, color: :primary, css_classes: "w-56"))
          end

          # Secondary color progress
          # @label Secondary
          def secondary
            render(Component.new(value: 70, color: :secondary, css_classes: "w-56"))
          end

          # Accent color progress
          # @label Accent
          def accent
            render(Component.new(value: 70, color: :accent, css_classes: "w-56"))
          end

          # Info color progress
          # @label Info
          def info
            render(Component.new(value: 70, color: :info, css_classes: "w-56"))
          end

          # Success color progress
          # @label Success
          def success
            render(Component.new(value: 70, color: :success, css_classes: "w-56"))
          end

          # Warning color progress
          # @label Warning
          def warning
            render(Component.new(value: 70, color: :warning, css_classes: "w-56"))
          end

          # Error color progress
          # @label Error
          def error
            render(Component.new(value: 70, color: :error, css_classes: "w-56"))
          end

          # Indeterminate progress (without value)
          # @label Indeterminate
          def indeterminate
            render(Component.new(css_classes: "w-56"))
          end
        end
      end
    end
  end
end

