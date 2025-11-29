# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataInput
      # Range component module for selecting a value by sliding a handle.
      #
      # Range sliders are used to select a value from a continuous range
      # by dragging a handle along a track.
      module Range
        # Renders a range input component.
        #
        # The range slider supports multiple sizes, color variants, and can be
        # configured with min, max, value, and step attributes. It integrates
        # with Rails forms through name and value attributes.
        #
        # @example Basic range slider
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Range::Component.new(
        #     min: 0,
        #     max: 100,
        #     value: 40
        #   ) %>
        #
        # @example Range slider with color
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Range::Component.new(
        #     min: 0,
        #     max: 100,
        #     value: 40,
        #     color: :primary
        #   ) %>
        #
        # @example Range slider with size
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Range::Component.new(
        #     min: 0,
        #     max: 100,
        #     value: 40,
        #     size: :lg
        #   ) %>
        #
        # @example Range slider with step
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Range::Component.new(
        #     min: 0,
        #     max: 100,
        #     value: 25,
        #     step: 25
        #   ) %>
        #
        # @example Disabled range slider
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Range::Component.new(
        #     min: 0,
        #     max: 100,
        #     value: 40,
        #     disabled: true
        #   ) %>
        #
        # @example Form range slider with name
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Range::Component.new(
        #     name: "volume",
        #     min: 0,
        #     max: 100,
        #     value: 50
        #   ) %>
        #
        # @see https://daisyui.com/components/range/ DaisyUI Range Documentation
        class Component < ApplicationComponent
          # @!attribute [r] name
          #   @return [String, nil] The name attribute for the range input.
          option :name, default: proc { nil }

          # @!attribute [r] id
          #   @return [String, nil] The id attribute for the range input.
          option :id, default: proc { nil }

          # @!attribute [r] min
          #   @return [Integer] The minimum value for the range slider.
          #     Defaults to 0.
          option :min, default: proc { 0 }, type: proc { |v| v.is_a?(Integer) ? v : 0 }

          # @!attribute [r] max
          #   @return [Integer] The maximum value for the range slider.
          #     Defaults to 100.
          option :max, default: proc { 100 }, type: proc { |v| v.is_a?(Integer) ? v : 100 }

          # @!attribute [r] value
          #   @return [Integer, nil] The current value of the range slider.
          #     When nil, no value attribute is set (browser default).
          option :value, default: proc { nil }, type: proc { |v| v.is_a?(Integer) ? v : nil }

          # @!attribute [r] step
          #   @return [Integer, nil] The step value for the range slider.
          #     When nil, no step attribute is set (browser default).
          option :step, default: proc { nil }, type: proc { |v| v.is_a?(Integer) ? v : nil }

          # @!attribute [r] disabled
          #   @return [Boolean] Whether the range slider is disabled.
          option :disabled, default: proc { false }

          # @!attribute [r] required
          #   @return [Boolean] Whether the range slider is required.
          option :required, default: proc { false }

          # @!attribute [r] size
          #   @return [Symbol, nil] The size of the range slider.
          #     Valid values: :xs, :sm, :md, :lg, :xl. When nil, default (md) is used.
          option :size, default: proc { nil }, type: proc { |v|
            %i[xs sm md lg xl].include?(v) ? v : nil
          }

          # @!attribute [r] color
          #   @return [Symbol, nil] The color variant of the range slider.
          #     Valid values: :primary, :secondary, :accent, :neutral,
          #     :info, :success, :warning, :error. When nil, default styling is used.
          option :color, default: proc { nil }, type: proc { |v|
            %i[primary secondary accent neutral info success warning error].include?(v) ? v : nil
          }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes to apply to the range slider.
          option :css_classes, default: proc { "" }

          # @!attribute [r] data
          #   @return [Hash] Data attributes to add to the range slider.
          option :data, default: proc { {} }

          private

          # Builds the CSS class string for the range slider element.
          #
          # @return [String] The combined CSS classes for the range slider
          # @api private
          def range_classes
            classes = ["range"]
            classes << "range-#{size}" if size
            classes << "range-#{color}" if color
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the HTML attributes hash for the range slider.
          #
          # @return [Hash] The HTML attributes for the range slider element
          # @api private
          def range_attributes
            attrs = {
              type: "range",
              class: range_classes,
              min: min,
              max: max
            }
            attrs[:name] = name if name
            attrs[:id] = id if id
            attrs[:value] = value if value
            attrs[:step] = step if step
            attrs[:disabled] = "disabled" if disabled
            attrs[:required] = "required" if required
            attrs[:data] = data unless data.empty?
            attrs
          end
        end
      end
    end
  end
end

