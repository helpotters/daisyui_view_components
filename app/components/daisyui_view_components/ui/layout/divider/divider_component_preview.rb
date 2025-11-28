# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Layout
      module Divider
        class DividerComponentPreview < ViewComponent::Preview
          # Basic divider with text
          # @label Default
          def default
            render(Component.new(text: "OR"))
          end

          # Divider without any text
          # @label No Text
          def no_text
            render(Component.new)
          end

          # Horizontal divider (for side-by-side content)
          # @label Horizontal
          def horizontal
            render(Component.new(
              text: "OR",
              direction: :horizontal
            ))
          end

          # Primary color divider
          # @label Primary Color
          def primary
            render(Component.new(
              text: "Primary",
              color: :primary
            ))
          end

          # Secondary color divider
          # @label Secondary Color
          def secondary
            render(Component.new(
              text: "Secondary",
              color: :secondary
            ))
          end

          # Accent color divider
          # @label Accent Color
          def accent
            render(Component.new(
              text: "Accent",
              color: :accent
            ))
          end

          # Success color divider
          # @label Success Color
          def success
            render(Component.new(
              text: "Success",
              color: :success
            ))
          end

          # Warning color divider
          # @label Warning Color
          def warning
            render(Component.new(
              text: "Warning",
              color: :warning
            ))
          end

          # Error color divider
          # @label Error Color
          def error
            render(Component.new(
              text: "Error",
              color: :error
            ))
          end

          # Text positioned at start
          # @label Start Placement
          def start_placement
            render(Component.new(
              text: "Start",
              placement: :start
            ))
          end

          # Text positioned at end
          # @label End Placement
          def end_placement
            render(Component.new(
              text: "End",
              placement: :end
            ))
          end

          # Responsive divider (vertical on mobile, horizontal on lg screens)
          # @label Responsive
          def responsive
            render(Component.new(
              text: "OR",
              responsive: true
            ))
          end

          # Horizontal divider with start placement
          # @label Horizontal Start
          def horizontal_start
            render(Component.new(
              text: "Start",
              direction: :horizontal,
              placement: :start
            ))
          end

          # Horizontal divider with end placement
          # @label Horizontal End
          def horizontal_end
            render(Component.new(
              text: "End",
              direction: :horizontal,
              placement: :end
            ))
          end
        end
      end
    end
  end
end

