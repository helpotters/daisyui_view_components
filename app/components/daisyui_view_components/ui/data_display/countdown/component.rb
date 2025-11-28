# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      # Countdown component module for animated number transitions.
      #
      # Countdown gives you a transition effect when you change a number
      # between 0 to 999. The actual countdown logic should be handled
      # by JavaScript on the client side.
      module Countdown
        # Renders a countdown component with animated number transitions.
        #
        # The countdown uses CSS custom properties (--value) to animate
        # transitions. It can display single values or multiple segments
        # like hours:minutes:seconds.
        #
        # @example Basic countdown value
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Countdown::Component.new(
        #     value: 59
        #   ) %>
        #
        # @example Large countdown with fixed digits
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Countdown::Component.new(
        #     value: 59,
        #     digits: 2,
        #     size: "text-6xl"
        #   ) %>
        #
        # @example Clock countdown (hours, minutes, seconds)
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Countdown::Component.new(
        #     hours: 10,
        #     minutes: 24,
        #     seconds: 59,
        #     separator: ":"
        #   ) %>
        #
        # @example Full countdown with labels
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Countdown::Component.new(
        #     days: 15,
        #     hours: 10,
        #     minutes: 24,
        #     seconds: 59,
        #     show_labels: true
        #   ) %>
        #
        # @see https://daisyui.com/components/countdown/ DaisyUI Countdown Documentation
        class Component < ApplicationComponent
          # @!attribute [r] value
          #   @return [Integer, nil] A single countdown value (0-999).
          #     Used for simple single-value countdowns.
          option :value, default: proc { nil }

          # @!attribute [r] days
          #   @return [Integer, nil] Days value for clock-style countdown.
          option :days, default: proc { nil }

          # @!attribute [r] hours
          #   @return [Integer, nil] Hours value for clock-style countdown.
          option :hours, default: proc { nil }

          # @!attribute [r] minutes
          #   @return [Integer, nil] Minutes value for clock-style countdown.
          option :minutes, default: proc { nil }

          # @!attribute [r] seconds
          #   @return [Integer, nil] Seconds value for clock-style countdown.
          option :seconds, default: proc { nil }

          # @!attribute [r] digits
          #   @return [Integer, nil] Minimum number of digits to display (2 or 3).
          option :digits, default: proc { nil }, type: proc { |v|
            [2, 3].include?(v) ? v : nil
          }

          # @!attribute [r] separator
          #   @return [String, nil] Separator between time segments (e.g., ":" or nil for suffix labels).
          option :separator, default: proc { nil }

          # @!attribute [r] show_labels
          #   @return [Boolean] Whether to show text labels (days, hours, min, sec).
          option :show_labels, default: proc { false }

          # @!attribute [r] boxed
          #   @return [Boolean] Whether to show segments in styled boxes.
          option :boxed, default: proc { false }

          # @!attribute [r] size
          #   @return [String] Text size class (e.g., "text-2xl", "text-5xl").
          option :size, default: proc { nil }

          # @!attribute [r] mono
          #   @return [Boolean] Whether to use monospace font.
          option :mono, default: proc { true }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the countdown wrapper.
          option :css_classes, default: proc { "" }

          private

          # Determines if this is a clock-style countdown (multiple segments).
          #
          # @return [Boolean] true if any time segment is provided
          # @api private
          def clock_mode?
            days.present? || hours.present? || minutes.present? || seconds.present?
          end

          # Builds the CSS class string for the countdown wrapper.
          #
          # @return [String] The combined CSS classes
          # @api private
          def countdown_classes
            classes = ["countdown"]
            classes << "font-mono" if mono
            classes << size if size
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the style string for a countdown value span.
          #
          # @param val [Integer] The countdown value
          # @param force_digits [Integer, nil] Override digits for this value
          # @return [String] The inline style string
          # @api private
          def value_style(val, force_digits: nil)
            styles = ["--value:#{val.to_i}"]
            digit_count = force_digits || digits
            styles << "--digits:#{digit_count}" if digit_count
            styles.join("; ") + ";"
          end

          # Returns the time segments to display in order.
          #
          # @return [Array<Hash>] Array of segment hashes with :value, :label, :suffix keys
          # @api private
          def segments
            segs = []
            segs << { value: days, label: "days", suffix: "d" } if days.present?
            segs << { value: hours, label: "hours", suffix: "h" } if hours.present?
            segs << { value: minutes, label: "min", suffix: "m" } if minutes.present?
            segs << { value: seconds, label: "sec", suffix: "s" } if seconds.present?
            segs
          end

          # Builds the wrapper classes for boxed segments.
          #
          # @return [String] CSS classes for the grid container
          # @api private
          def boxed_container_classes
            "grid auto-cols-max grid-flow-col gap-5 text-center"
          end

          # Builds the classes for individual boxed segments.
          #
          # @return [String] CSS classes for box wrapper
          # @api private
          def box_classes
            "bg-neutral rounded-box text-neutral-content flex flex-col p-2"
          end

          # Returns the countdown classes for boxed mode (larger text).
          #
          # @return [String] CSS classes for boxed countdown
          # @api private
          def boxed_countdown_classes
            classes = ["countdown", "font-mono"]
            classes << (size || "text-5xl")
            classes.compact.join(" ")
          end
        end
      end
    end
  end
end

