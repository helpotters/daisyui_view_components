# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataInput
      # Radio component module for selecting one option from a set.
      #
      # Radio buttons are used to select one option from a set of options.
      # Each set of radio inputs should have unique `name` attributes to avoid
      # conflicts with other sets of radio inputs on the same page.
      module Radio
        # Renders a radio input component.
        #
        # The radio button supports multiple sizes, color variants, and can be
        # disabled or checked by default. It integrates with Rails forms
        # through name and value attributes.
        #
        # @example Basic radio button
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Radio::Component.new(
        #     name: "radio-1"
        #   ) %>
        #
        # @example Checked radio button
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Radio::Component.new(
        #     name: "radio-1",
        #     checked: true
        #   ) %>
        #
        # @example Radio button with color
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Radio::Component.new(
        #     name: "radio-1",
        #     color: :primary,
        #     checked: true
        #   ) %>
        #
        # @example Radio button with size
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Radio::Component.new(
        #     name: "radio-1",
        #     size: :lg,
        #     checked: true
        #   ) %>
        #
        # @example Disabled radio button
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Radio::Component.new(
        #     name: "radio-1",
        #     disabled: true
        #   ) %>
        #
        # @example Form radio button with name and value
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Radio::Component.new(
        #     name: "user[gender]",
        #     value: "male",
        #     id: "gender-male",
        #     checked: true
        #   ) %>
        #
        # @see https://daisyui.com/components/radio/ DaisyUI Radio Documentation
        class Component < ApplicationComponent
          # @!attribute [r] name
          #   @return [String, nil] The name attribute for the radio input.
          #     Radio buttons with the same name are grouped together.
          option :name, default: proc { nil }

          # @!attribute [r] value
          #   @return [String, nil] The value attribute for the radio input.
          option :value, default: proc { nil }

          # @!attribute [r] id
          #   @return [String, nil] The id attribute for the radio input.
          option :id, default: proc { nil }

          # @!attribute [r] checked
          #   @return [Boolean] Whether the radio button is checked by default.
          option :checked, default: proc { false }

          # @!attribute [r] disabled
          #   @return [Boolean] Whether the radio button is disabled.
          option :disabled, default: proc { false }

          # @!attribute [r] required
          #   @return [Boolean] Whether the radio button is required.
          option :required, default: proc { false }

          # @!attribute [r] size
          #   @return [Symbol, nil] The size of the radio button.
          #     Valid values: :xs, :sm, :md, :lg, :xl. When nil, default (md) is used.
          option :size, default: proc { nil }, type: proc { |v|
            %i[xs sm md lg xl].include?(v) ? v : nil
          }

          # @!attribute [r] color
          #   @return [Symbol, nil] The color variant of the radio button.
          #     Valid values: :primary, :secondary, :accent, :neutral,
          #     :info, :success, :warning, :error. When nil, default styling is used.
          option :color, default: proc { nil }, type: proc { |v|
            %i[primary secondary accent neutral info success warning error].include?(v) ? v : nil
          }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes to apply to the radio button.
          option :css_classes, default: proc { "" }

          # @!attribute [r] data
          #   @return [Hash] Data attributes to add to the radio button.
          option :data, default: proc { {} }

          private

          # Builds the CSS class string for the radio button element.
          #
          # @return [String] The combined CSS classes for the radio button
          # @api private
          def radio_classes
            classes = ["radio"]
            classes << "radio-#{size}" if size
            classes << "radio-#{color}" if color
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the HTML attributes hash for the radio button.
          #
          # @return [Hash] The HTML attributes for the radio button element
          # @api private
          def radio_attributes
            attrs = {
              type: "radio",
              class: radio_classes
            }
            attrs[:name] = name if name
            attrs[:value] = value if value
            attrs[:id] = id if id
            attrs[:checked] = "checked" if checked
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

