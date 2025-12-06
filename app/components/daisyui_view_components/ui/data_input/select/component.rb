# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataInput
      # Select component module for picking a value from a list of options.
      #
      # Select is used to pick a value from a list of options using a dropdown.
      module Select
        # Renders a Select component for displaying a dropdown select input.
        #
        # The select supports multiple sizes, color variants, ghost style,
        # and can be configured with options via slots or an options array.
        #
        # @example Basic select with options
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Select::Component.new do |select| %>
        #     <% select.with_option(disabled: true, selected: true) { "Pick a color" } %>
        #     <% select.with_option { "Crimson" } %>
        #     <% select.with_option { "Amber" } %>
        #     <% select.with_option { "Velvet" } %>
        #   <% end %>
        #
        # @example Select with color
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Select::Component.new(color: :primary) do |select| %>
        #     <% select.with_option(disabled: true, selected: true) { "Pick a text editor" } %>
        #     <% select.with_option { "VScode" } %>
        #     <% select.with_option { "VScode fork" } %>
        #   <% end %>
        #
        # @example Select with size
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Select::Component.new(size: :lg) do |select| %>
        #     <% select.with_option(disabled: true, selected: true) { "Large" } %>
        #     <% select.with_option { "Large Apple" } %>
        #   <% end %>
        #
        # @example Select with ghost style
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Select::Component.new(ghost: true) do |select| %>
        #     <% select.with_option(disabled: true, selected: true) { "Pick a font" } %>
        #     <% select.with_option { "Inter" } %>
        #   <% end %>
        #
        # @example Disabled select
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Select::Component.new(disabled: true) do |select| %>
        #     <% select.with_option { "You can't touch this" } %>
        #   <% end %>
        #
        # @see https://daisyui.com/components/select/ DaisyUI Select Documentation
        class Component < ApplicationComponent
          include Validator

          # Slot for select options
          # Block content is handled in the template, so content: parameter is optional
          renders_many :options, lambda { |content: "", value: nil, disabled: false, selected: false, css_classes: "", **options|
            SelectOption.new(
              content: content,
              value: value,
              disabled: disabled,
              selected: selected,
              css_classes: css_classes,
              **options
            )
          }

          # @!attribute [r] name
          #   @return [String, nil] The name attribute for the select input.
          option :name, default: proc { nil }

          # @!attribute [r] id
          #   @return [String, nil] The id attribute for the select input.
          option :id, default: proc { nil }

          # @!attribute [r] value
          #   @return [String, nil] The value attribute for the select input (default selected value).
          option :value, default: proc { nil }

          # @!attribute [r] disabled
          #   @return [Boolean] Whether the select is disabled.
          option :disabled, default: proc { false }

          # @!attribute [r] required
          #   @return [Boolean] Whether the select is required.
          option :required, default: proc { false }

          # @!attribute [r] multiple
          #   @return [Boolean] Whether the select allows multiple selections.
          option :multiple, default: proc { false }

          # @!attribute [r] size
          #   @return [Symbol, nil] The size of the select.
          #     Valid values: :xs, :sm, :md, :lg, :xl. When nil, default (md) is used.
          option :size, default: proc { nil }, type: proc { |v|
            %i[xs sm md lg xl].include?(v) ? v : nil
          }

          # @!attribute [r] color
          #   @return [Symbol, nil] The color variant of the select.
          #     Valid values: :primary, :secondary, :accent, :neutral,
          #     :info, :success, :warning, :error. When nil, default styling is used.
          option :color, default: proc { nil }, type: proc { |v|
            %i[primary secondary accent neutral info success warning error].include?(v) ? v : nil
          }

          # @!attribute [r] ghost
          #   @return [Boolean] Whether to use ghost style (no background).
          option :ghost, default: proc { false }

          # @!attribute [r] appearance_none
          #   @return [Boolean] Whether to use OS native style for the options dropdown.
          option :appearance_none, default: proc { false }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the select element.
          option :css_classes, default: proc { "" }

          # @!attribute [r] data
          #   @return [Hash] Data attributes to add to the select element.
          option :data, default: proc { {} }

          private

          # Builds the CSS class string for the select element.
          #
          # @return [String] The combined CSS classes
          # @api private
          def select_classes
            classes = ["select"]
            classes << "select-ghost" if ghost
            classes << "select-#{size}" if size
            classes << "select-#{color}" if color
            classes << "appearance-none" if appearance_none
            add_validator_class(classes)
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the HTML attributes hash for the select element.
          #
          # @return [Hash] The HTML attributes for the select element
          # @api private
          def select_attributes
            attrs = {
              class: select_classes
            }
            attrs[:name] = name if name
            attrs[:id] = id if id
            attrs[:value] = value if value
            attrs[:disabled] = "disabled" if disabled
            attrs[:required] = "required" if required
            attrs[:multiple] = "multiple" if multiple
            attrs[:data] = data unless data.empty?
            attrs
          end
        end

        # Individual select option component.
        #
        # Represents a single option in the select dropdown.
        class SelectOption < ApplicationComponent
          # @!attribute [r] content
          #   @return [String] The text content for the option.
          option :content, default: proc { "" }

          # @!attribute [r] value
          #   @return [String, nil] The value attribute for the option.
          option :value, default: proc { nil }

          # @!attribute [r] disabled
          #   @return [Boolean] Whether the option is disabled.
          option :disabled, default: proc { false }

          # @!attribute [r] selected
          #   @return [Boolean] Whether the option is selected by default.
          option :selected, default: proc { false }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the option element.
          option :css_classes, default: proc { "" }

          private

          # Builds the HTML attributes hash for the option element.
          #
          # @return [Hash] The HTML attributes for the option element
          # @api private
          def option_attributes
            attrs = {}
            attrs[:value] = value if value
            attrs[:disabled] = "disabled" if disabled
            attrs[:selected] = "selected" if selected
            attrs[:class] = css_classes unless css_classes.empty?
            attrs
          end
        end
      end
    end
  end
end

