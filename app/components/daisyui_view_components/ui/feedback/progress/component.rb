# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Feedback
      module Progress
        # Renders a Progress component that shows the progress of a task or the passing of time.
        #
        # The progress bar uses the HTML `<progress>` element and supports various color variants.
        # It can display a determinate progress (with value) or be indeterminate (without value).
        #
        # @example Basic progress bar
        #   <%= render DaisyuiViewComponents::Ui::Feedback::Progress::Component.new(value: 40) %>
        #
        # @example Progress with primary color
        #   <%= render DaisyuiViewComponents::Ui::Feedback::Progress::Component.new(
        #     value: 70,
        #     color: :primary
        #   ) %>
        #
        # @example Indeterminate progress (without value)
        #   <%= render DaisyuiViewComponents::Ui::Feedback::Progress::Component.new %>
        #
        # @example Progress with custom max value
        #   <%= render DaisyuiViewComponents::Ui::Feedback::Progress::Component.new(
        #     value: 50,
        #     max: 200
        #   ) %>
        #
        # @see https://daisyui.com/components/progress/ DaisyUI Progress Documentation
        class Component < ApplicationComponent
          # @!attribute [r] value
          #   @return [Integer, nil] The current progress value.
          #     When nil, the progress bar is indeterminate (no value attribute).
          option :value, default: proc { nil }, type: proc { |v| v.is_a?(Integer) ? v : nil }

          # @!attribute [r] max
          #   @return [Integer] The maximum progress value.
          #     Defaults to 100.
          option :max, default: proc { 100 }, type: proc { |v| v.is_a?(Integer) ? v : 100 }

          # @!attribute [r] color
          #   @return [Symbol, nil] The color variant of the progress bar.
          #     Valid values: :neutral, :primary, :secondary, :accent, :info, :success, :warning, :error.
          #     When nil, the default neutral color is used.
          option :color, default: proc { nil }, type: proc { |v|
            %i[neutral primary secondary accent info success warning error].include?(v) ? v : nil
          }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the progress element.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the progress element.
          #
          # @return [String] The combined CSS classes
          # @api private
          def progress_classes
            classes = ["progress"]
            classes << "progress-#{color}" if color
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end
        end
      end
    end
  end
end

