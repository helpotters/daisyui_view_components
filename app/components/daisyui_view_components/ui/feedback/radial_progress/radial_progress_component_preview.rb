# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Feedback
      module RadialProgress
        class RadialProgressComponentPreview < ViewComponent::Preview
          # Basic radial progress
          # @label Default
          def default
            render(RadialProgress::Component.new(value: 70)) do
              "70%"
            end
          end

          # Different values
          # @label Different Values
          def different_values
            render(RadialProgress::Component.new(value: 60)) do
              "60%"
            end
          end

          # Custom color
          # @label Custom Color
          def custom_color
            render(RadialProgress::Component.new(value: 70, text_color: :primary)) do
              "70%"
            end
          end

          # With background color and border
          # @label With Background
          def with_background
            render(RadialProgress::Component.new(
              value: 70,
              css_classes: "bg-primary text-primary-content border-primary border-4"
            )) do
              "70%"
            end
          end

          # Custom size and thickness
          # @label Custom Size
          def custom_size
            render(RadialProgress::Component.new(value: 70, size: "12rem", thickness: "2px")) do
              "70%"
            end
          end
        end
      end
    end
  end
end

