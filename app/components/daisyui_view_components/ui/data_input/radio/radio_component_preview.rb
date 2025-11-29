# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataInput
      module Radio
        class RadioComponentPreview < ViewComponent::Preview
          # Basic radio button
          # @label Default
          def default
            render(Component.new(name: "radio-1", checked: true))
          end

          # Extra small size
          # @label Size XS
          def size_xs
            render(Component.new(name: "radio-2", size: :xs, checked: true))
          end

          # Small size
          # @label Size SM
          def size_sm
            render(Component.new(name: "radio-2", size: :sm, checked: true))
          end

          # Medium size (default)
          # @label Size MD
          def size_md
            render(Component.new(name: "radio-2", size: :md, checked: true))
          end

          # Large size
          # @label Size LG
          def size_lg
            render(Component.new(name: "radio-2", size: :lg, checked: true))
          end

          # Extra large size
          # @label Size XL
          def size_xl
            render(Component.new(name: "radio-2", size: :xl, checked: true))
          end

          # Neutral color
          # @label Color Neutral
          def color_neutral
            render(Component.new(name: "radio-3", color: :neutral, checked: true))
          end

          # Primary color
          # @label Color Primary
          def color_primary
            render(Component.new(name: "radio-4", color: :primary, checked: true))
          end

          # Secondary color
          # @label Color Secondary
          def color_secondary
            render(Component.new(name: "radio-5", color: :secondary, checked: true))
          end

          # Accent color
          # @label Color Accent
          def color_accent
            render(Component.new(name: "radio-6", color: :accent, checked: true))
          end

          # Success color
          # @label Color Success
          def color_success
            render(Component.new(name: "radio-7", color: :success, checked: true))
          end

          # Warning color
          # @label Color Warning
          def color_warning
            render(Component.new(name: "radio-8", color: :warning, checked: true))
          end

          # Info color
          # @label Color Info
          def color_info
            render(Component.new(name: "radio-9", color: :info, checked: true))
          end

          # Error color
          # @label Color Error
          def color_error
            render(Component.new(name: "radio-10", color: :error, checked: true))
          end

          # Disabled checked radio button
          # @label Disabled Checked
          def disabled_checked
            render(Component.new(name: "radio-11", disabled: true, checked: true))
          end

          # Disabled unchecked radio button
          # @label Disabled Unchecked
          def disabled_unchecked
            render(Component.new(name: "radio-11", disabled: true))
          end

          # Radio button with form attributes
          # @label Form Integration
          def form_integration
            render(Component.new(
              name: "user[gender]",
              value: "male",
              id: "gender-male",
              checked: true
            ))
          end
        end
      end
    end
  end
end
