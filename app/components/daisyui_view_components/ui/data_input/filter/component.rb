# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataInput
      module Filter
        # Renders a filter component - a group of radio buttons or checkboxes.
        #
        # Filter allows choosing one option (radio) or multiple options (checkbox),
        # and includes a reset button to clear selections.
        #
        # @example Basic filter with radio buttons
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Filter::Component.new(
        #     name: "frameworks",
        #     items: ["Svelte", "Vue", "React"]
        #   ) %>
        #
        # @example Filter with checkboxes (multiple selection)
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Filter::Component.new(
        #     name: "frameworks",
        #     items: ["Svelte", "Vue", "React"],
        #     use_checkboxes: true
        #   ) %>
        #
        # @example Filter without form (using div)
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Filter::Component.new(
        #     name: "frameworks",
        #     items: ["All", "Svelte", "Vue"],
        #     use_form: false
        #   ) %>
        #
        # @see https://daisyui.com/components/filter/ DaisyUI Filter Documentation
        class Component < ApplicationComponent
          # @!attribute [r] name
          #   @return [String] The name attribute for all radio/checkbox inputs.
          option :name, default: proc { "filter" }

          # @!attribute [r] items
          #   @return [Array<String, Hash>] Array of items to display.
          #     Can be strings or hashes with :label and :value keys.
          option :items, default: proc { [] }

          # @!attribute [r] use_form
          #   @return [Boolean] Whether to use a form element (default) or div.
          option :use_form, default: proc { true }

          # @!attribute [r] use_checkboxes
          #   @return [Boolean] Whether to use checkboxes instead of radio buttons.
          option :use_checkboxes, default: proc { false }

          # @!attribute [r] show_reset
          #   @return [Boolean] Whether to show a reset button.
          option :show_reset, default: proc { true }

          # @!attribute [r] reset_label
          #   @return [String] Label for the reset button.
          option :reset_label, default: proc { "×" }

          # @!attribute [r] reset_as_filter_reset
          #   @return [Boolean] Whether to use filter-reset class (for non-form usage).
          option :reset_as_filter_reset, default: proc { false }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the container.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the container.
          #
          # @return [String] The combined CSS classes
          # @api private
          def container_classes
            classes = []
            classes << "filter" unless use_checkboxes
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the CSS class string for the reset button.
          #
          # @return [String] The combined CSS classes
          # @api private
          def reset_button_classes
            classes = ["btn", "btn-square"]
            classes << "filter-reset" if reset_as_filter_reset
            classes.compact.join(" ")
          end

          # Normalizes items to a consistent format.
          #
          # @return [Array<Hash>] Array of hashes with :label and :value
          # @api private
          def normalized_items
            items.map do |item|
              case item
              when String
                { label: item, value: item }
              when Hash
                { label: item[:label] || item["label"] || "", value: item[:value] || item["value"] || item[:label] || item["label"] || "" }
              else
                { label: item.to_s, value: item.to_s }
              end
            end
          end

          # The input type to use.
          #
          # @return [String] "radio" or "checkbox"
          # @api private
          def input_type
            use_checkboxes ? "checkbox" : "radio"
          end
        end
      end
    end
  end
end

