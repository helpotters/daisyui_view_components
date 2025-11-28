# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataInput
      module Checkbox
        class CheckboxComponentPreview < ViewComponent::Preview
          # Basic checkbox
          # @label Default
          def default
            render(Component.new(checked: true))
          end

          # Unchecked checkbox
          # @label Unchecked
          def unchecked
            render(Component.new)
          end

          # Extra small checkbox
          # @label Size XS
          def size_xs
            render(Component.new(size: :xs, checked: true))
          end

          # Small checkbox
          # @label Size SM
          def size_sm
            render(Component.new(size: :sm, checked: true))
          end

          # Medium checkbox (default)
          # @label Size MD
          def size_md
            render(Component.new(size: :md, checked: true))
          end

          # Large checkbox
          # @label Size LG
          def size_lg
            render(Component.new(size: :lg, checked: true))
          end

          # Extra large checkbox
          # @label Size XL
          def size_xl
            render(Component.new(size: :xl, checked: true))
          end

          # Primary color checkbox
          # @label Color Primary
          def color_primary
            render(Component.new(color: :primary, checked: true))
          end

          # Secondary color checkbox
          # @label Color Secondary
          def color_secondary
            render(Component.new(color: :secondary, checked: true))
          end

          # Accent color checkbox
          # @label Color Accent
          def color_accent
            render(Component.new(color: :accent, checked: true))
          end

          # Success color checkbox
          # @label Color Success
          def color_success
            render(Component.new(color: :success, checked: true))
          end

          # Warning color checkbox
          # @label Color Warning
          def color_warning
            render(Component.new(color: :warning, checked: true))
          end

          # Error color checkbox
          # @label Color Error
          def color_error
            render(Component.new(color: :error, checked: true))
          end

          # Disabled unchecked checkbox
          # @label Disabled Unchecked
          def disabled_unchecked
            render(Component.new(disabled: true))
          end

          # Disabled checked checkbox
          # @label Disabled Checked
          def disabled_checked
            render(Component.new(disabled: true, checked: true))
          end

          # Checkbox with form attributes
          # @label Form Integration
          def form_integration
            render(Component.new(
              name: "user[remember_me]",
              value: "1",
              id: "remember-me",
              checked: true
            ))
          end
        end
      end
    end
  end
end

