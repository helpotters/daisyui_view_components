# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Actions
      # Theme Controller component module for changing page themes.
      #
      # Theme Controller allows users to change the page theme by using a
      # checkbox or radio input with the theme-controller class. When a checked
      # checkbox or radio input with theme-controller class exists in the page,
      # the page will have the same theme as that input's value.
      module ThemeController
        # Renders a Theme Controller component for changing page themes.
        #
        # The theme controller can be used with checkboxes (for toggle/swap)
        # or radio buttons (for theme selection). The value attribute should
        # be set to the theme name (e.g., "light", "dark", "synthwave").
        #
        # @example Theme controller with toggle
        #   <%= render DaisyuiViewComponents::Ui::Actions::ThemeController::Component.new(
        #     value: "synthwave",
        #     input_type: :checkbox,
        #     css_classes: "toggle"
        #   ) %>
        #
        # @example Theme controller with checkbox
        #   <%= render DaisyuiViewComponents::Ui::Actions::ThemeController::Component.new(
        #     value: "synthwave",
        #     input_type: :checkbox,
        #     css_classes: "checkbox"
        #   ) %>
        #
        # @example Theme controller with radio buttons
        #   <%= render DaisyuiViewComponents::Ui::Actions::ThemeController::Component.new(
        #     value: "retro",
        #     input_type: :radio,
        #     name: "theme-dropdown",
        #     css_classes: "w-full btn btn-sm btn-block btn-ghost justify-start"
        #   ) %>
        #
        # @example Theme controller with swap
        #   <%= render DaisyuiViewComponents::Ui::Actions::ThemeController::Component.new(
        #     value: "synthwave",
        #     input_type: :checkbox,
        #     css_classes: "theme-controller"
        #   ) %>
        #
        # @see https://daisyui.com/components/theme-controller/ DaisyUI Theme Controller Documentation
        class Component < ApplicationComponent
          # @!attribute [r] value
          #   @return [String] The theme name (e.g., "light", "dark", "synthwave").
          #     This is required and sets the value attribute of the input.
          option :value, default: proc { "light" }

          # @!attribute [r] input_type
          #   @return [Symbol] The input type (:checkbox or :radio).
          #     Defaults to :checkbox.
          option :input_type, default: proc { :checkbox }, type: proc { |v|
            %i[checkbox radio].include?(v) ? v : :checkbox
          }

          # @!attribute [r] name
          #   @return [String, nil] The name attribute for the input.
          #     Required for radio buttons when grouping multiple theme options.
          option :name, default: proc { nil }

          # @!attribute [r] id
          #   @return [String, nil] The id attribute for the input.
          option :id, default: proc { nil }

          # @!attribute [r] checked
          #   @return [Boolean] Whether the input is checked by default.
          #     When checked, this theme will be applied to the page.
          option :checked, default: proc { false }

          # @!attribute [r] disabled
          #   @return [Boolean] Whether the input is disabled.
          option :disabled, default: proc { false }

          # @!attribute [r] aria_label
          #   @return [String, nil] The aria-label attribute for accessibility.
          option :aria_label, default: proc { nil }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the input.
          #     Common classes: "toggle", "checkbox", "btn btn-sm btn-block btn-ghost"
          #     The "theme-controller" class is automatically added.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the input.
          #
          # @return [String] The combined CSS classes
          # @api private
          def input_classes
            classes = ["theme-controller"]
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds HTML attributes for the input.
          #
          # @return [Hash] The HTML attributes
          # @api private
          def input_attributes
            attrs = {
              type: input_type,
              value: value,
              class: input_classes
            }
            attrs[:name] = name if name.present?
            attrs[:id] = id if id.present?
            attrs[:checked] = true if checked
            attrs[:disabled] = true if disabled
            attrs[:"aria-label"] = aria_label if aria_label.present?
            attrs
          end
        end
      end
    end
  end
end

