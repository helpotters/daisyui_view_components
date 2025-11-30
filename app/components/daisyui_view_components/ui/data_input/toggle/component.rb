# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataInput
      # Toggle component module for switch-style checkboxes.
      #
      # Toggle is a checkbox that is styled to look like a switch button.
      # It supports multiple sizes, color variants, and can be used in forms
      # or as a standalone control.
      module Toggle
        # Renders a Toggle component (switch-style checkbox).
        #
        # The toggle supports multiple sizes, color variants, and can be
        # disabled or checked by default. It integrates with Rails forms
        # through name and value attributes.
        #
        # @example Basic toggle
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Toggle::Component.new(
        #     checked: true
        #   ) %>
        #
        # @example Toggle with color
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Toggle::Component.new(
        #     color: :primary,
        #     checked: true
        #   ) %>
        #
        # @example Toggle with size
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Toggle::Component.new(
        #     size: :lg,
        #     checked: true
        #   ) %>
        #
        # @example Disabled toggle
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Toggle::Component.new(
        #     disabled: true
        #   ) %>
        #
        # @example Form toggle with name and value
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Toggle::Component.new(
        #     name: "user[remember_me]",
        #     value: "1",
        #     checked: true
        #   ) %>
        #
        # @see https://daisyui.com/components/toggle/ DaisyUI Toggle Documentation
        class Component < ApplicationComponent
          # @!attribute [r] name
          #   @return [String, nil] The name attribute for the toggle input.
          option :name, default: proc { nil }

          # @!attribute [r] value
          #   @return [String, nil] The value attribute for the toggle input.
          option :value, default: proc { nil }

          # @!attribute [r] id
          #   @return [String, nil] The id attribute for the toggle input.
          option :id, default: proc { nil }

          # @!attribute [r] checked
          #   @return [Boolean] Whether the toggle is checked by default.
          option :checked, default: proc { false }

          # @!attribute [r] disabled
          #   @return [Boolean] Whether the toggle is disabled.
          option :disabled, default: proc { false }

          # @!attribute [r] required
          #   @return [Boolean] Whether the toggle is required.
          option :required, default: proc { false }

          # @!attribute [r] size
          #   @return [Symbol, nil] The size of the toggle.
          #     Valid values: :xs, :sm, :md, :lg, :xl. When nil, default (md) is used.
          option :size, default: proc { nil }, type: proc { |v|
            %i[xs sm md lg xl].include?(v) ? v : nil
          }

          # @!attribute [r] color
          #   @return [Symbol, nil] The color variant of the toggle.
          #     Valid values: :primary, :secondary, :accent, :neutral,
          #     :info, :success, :warning, :error. When nil, default styling is used.
          option :color, default: proc { nil }, type: proc { |v|
            %i[primary secondary accent neutral info success warning error].include?(v) ? v : nil
          }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes to apply to the toggle.
          option :css_classes, default: proc { "" }

          # @!attribute [r] data
          #   @return [Hash] Data attributes to add to the toggle.
          option :data, default: proc { {} }

          private

          # Builds the CSS class string for the toggle element.
          #
          # @return [String] The combined CSS classes
          # @api private
          def toggle_classes
            classes = ["toggle"]
            classes << "toggle-#{color}" if color
            classes << "toggle-#{size}" if size
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds HTML attributes for the toggle input.
          #
          # @return [Hash] The HTML attributes
          # @api private
          def toggle_attributes
            attrs = {
              type: "checkbox",
              class: toggle_classes
            }
            attrs[:name] = name if name.present?
            attrs[:id] = id if id.present?
            attrs[:value] = value if value.present?
            attrs[:checked] = true if checked
            attrs[:disabled] = true if disabled
            attrs[:required] = true if required
            attrs.merge!(data: data) if data.present?
            attrs
          end
        end
      end
    end
  end
end

