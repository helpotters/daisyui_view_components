# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      module Countdown
        class CountdownComponentPreview < ViewComponent::Preview
          # Basic countdown value
          # @label Default
          def default
            render(Component.new(value: 59))
          end

          # Large countdown with 2 digits
          # @label Large with Digits
          def large_with_digits
            render(Component.new(
              value: 59,
              digits: 2,
              size: "text-6xl"
            ))
          end

          # Clock countdown with suffix labels (h, m, s)
          # @label Clock with Labels
          def clock_with_labels
            render(Component.new(
              hours: 10,
              minutes: 24,
              seconds: 59,
              show_labels: true,
              size: "text-2xl"
            ))
          end

          # Clock countdown with colon separator
          # @label Clock with Colons
          def clock_with_colons
            render(Component.new(
              hours: 10,
              minutes: 24,
              seconds: 59,
              separator: ":",
              size: "text-2xl"
            ))
          end

          # Full countdown with days
          # @label With Days
          def with_days
            render(Component.new(
              days: 15,
              hours: 10,
              minutes: 24,
              seconds: 59,
              show_labels: true,
              size: "text-2xl"
            ))
          end

          # Boxed countdown segments
          # @label Boxed Style
          def boxed
            render(Component.new(
              days: 15,
              hours: 10,
              minutes: 24,
              seconds: 59,
              boxed: true
            ))
          end

          # Small countdown
          # @label Small Size
          def small
            render(Component.new(
              value: 42,
              size: "text-sm"
            ))
          end

          # Extra large countdown
          # @label Extra Large
          def extra_large
            render(Component.new(
              value: 99,
              size: "text-9xl",
              digits: 2
            ))
          end

          # Minutes and seconds only
          # @label Minutes and Seconds
          def minutes_seconds
            render(Component.new(
              minutes: 5,
              seconds: 30,
              separator: ":",
              size: "text-4xl"
            ))
          end
        end
      end
    end
  end
end

