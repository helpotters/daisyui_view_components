# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataInput
      # Checkbox component module for selecting or deselecting values.
      #
      # Checkboxes are used to select or deselect a value, typically in forms.
      module Checkbox
        # Renders a checkbox input component.
        #
        # The checkbox supports multiple sizes, color variants, and can be
        # disabled or checked by default. It integrates with Rails forms
        # through name and value attributes.
        #
        # @example Basic checkbox
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Checkbox::Component.new %>
        #
        # @example Checked checkbox
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Checkbox::Component.new(
        #     checked: true
        #   ) %>
        #
        # @example Checkbox with color
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Checkbox::Component.new(
        #     color: :primary,
        #     checked: true
        #   ) %>
        #
        # @example Checkbox with size
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Checkbox::Component.new(
        #     size: :lg,
        #     checked: true
        #   ) %>
        #
        # @example Disabled checkbox
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Checkbox::Component.new(
        #     disabled: true
        #   ) %>
        #
        # @example Form checkbox with name and value
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Checkbox::Component.new(
        #     name: "user[remember_me]",
        #     value: "1",
        #     checked: true
        #   ) %>
        #
        # @see https://daisyui.com/components/checkbox/ DaisyUI Checkbox Documentation
        class Component < ApplicationComponent
          # @!attribute [r] name
          #   @return [String, nil] The name attribute for the checkbox input.
          option :name, default: proc { nil }

          # @!attribute [r] value
          #   @return [String, nil] The value attribute for the checkbox input.
          option :value, default: proc { nil }

          # @!attribute [r] id
          #   @return [String, nil] The id attribute for the checkbox input.
          option :id, default: proc { nil }

          # @!attribute [r] checked
          #   @return [Boolean] Whether the checkbox is checked by default.
          option :checked, default: proc { false }

          # @!attribute [r] disabled
          #   @return [Boolean] Whether the checkbox is disabled.
          option :disabled, default: proc { false }

          # @!attribute [r] required
          #   @return [Boolean] Whether the checkbox is required.
          option :required, default: proc { false }

          # @!attribute [r] size
          #   @return [Symbol, nil] The size of the checkbox.
          #     Valid values: :xs, :sm, :md, :lg, :xl. When nil, default (md) is used.
          option :size, default: proc { nil }, type: proc { |v|
            %i[xs sm md lg xl].include?(v) ? v : nil
          }

          # @!attribute [r] color
          #   @return [Symbol, nil] The color variant of the checkbox.
          #     Valid values: :primary, :secondary, :accent, :neutral,
          #     :info, :success, :warning, :error. When nil, default styling is used.
          option :color, default: proc { nil }, type: proc { |v|
            %i[primary secondary accent neutral info success warning error].include?(v) ? v : nil
          }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes to apply to the checkbox.
          option :css_classes, default: proc { "" }

          # @!attribute [r] data
          #   @return [Hash] Data attributes to add to the checkbox.
          option :data, default: proc { {} }

          private

          # Builds the CSS class string for the checkbox element.
          #
          # @return [String] The combined CSS classes for the checkbox
          # @api private
          def checkbox_classes
            classes = ["checkbox"]
            classes << "checkbox-#{size}" if size
            classes << "checkbox-#{color}" if color
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the HTML attributes hash for the checkbox.
          #
          # @return [Hash] The HTML attributes for the checkbox element
          # @api private
          def checkbox_attributes
            attrs = {
              type: "checkbox",
              class: checkbox_classes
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

