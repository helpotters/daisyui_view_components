# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataInput
      # Textarea component module for multi-line text input.
      #
      # Textarea allows users to enter text in multiple lines. It supports
      # various sizes, colors, ghost style, and standard HTML attributes.
      module Textarea
        # Renders a Textarea component for multi-line text input.
        #
        # The textarea supports multiple sizes, color variants, ghost style,
        # and standard HTML attributes like placeholder, disabled, required, etc.
        #
        # @example Basic textarea
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Textarea::Component.new(
        #     placeholder: "Bio"
        #   ) %>
        #
        # @example Textarea with ghost style
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Textarea::Component.new(
        #     placeholder: "Bio",
        #     ghost: true
        #   ) %>
        #
        # @example Textarea with color
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Textarea::Component.new(
        #     placeholder: "Primary",
        #     color: :primary
        #   ) %>
        #
        # @example Textarea with size
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Textarea::Component.new(
        #     placeholder: "Bio",
        #     size: :lg
        #   ) %>
        #
        # @example Disabled textarea
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Textarea::Component.new(
        #     placeholder: "Bio",
        #     disabled: true
        #   ) %>
        #
        # @see https://daisyui.com/components/textarea/ DaisyUI Textarea Documentation
        class Component < ApplicationComponent
          include Validator

          # @!attribute [r] name
          #   @return [String, nil] The name attribute for the textarea.
          option :name, default: proc { nil }

          # @!attribute [r] id
          #   @return [String, nil] The id attribute for the textarea.
          option :id, default: proc { nil }

          # @!attribute [r] value
          #   @return [String, nil] The value/content of the textarea.
          option :value, default: proc { nil }

          # @!attribute [r] placeholder
          #   @return [String, nil] Placeholder text for the textarea.
          option :placeholder, default: proc { nil }

          # @!attribute [r] disabled
          #   @return [Boolean] Whether the textarea is disabled.
          option :disabled, default: proc { false }

          # @!attribute [r] required
          #   @return [Boolean] Whether the textarea is required.
          option :required, default: proc { false }

          # @!attribute [r] readonly
          #   @return [Boolean] Whether the textarea is readonly.
          option :readonly, default: proc { false }

          # @!attribute [r] ghost
          #   @return [Boolean] Whether to use ghost style (no background).
          option :ghost, default: proc { false }

          # @!attribute [r] color
          #   @return [Symbol, nil] Textarea color variant.
          #     Valid values: :neutral, :primary, :secondary, :accent, :info, :success, :warning, :error
          option :color, default: proc { nil }, type: proc { |v|
            %i[neutral primary secondary accent info success warning error].include?(v) ? v : nil
          }

          # @!attribute [r] size
          #   @return [Symbol, nil] Textarea size.
          #     Valid values: :xs, :sm, :md, :lg, :xl
          #     When nil, uses the default size (md).
          option :size, default: proc { nil }, type: proc { |v|
            %i[xs sm md lg xl].include?(v) ? v : nil
          }

          # @!attribute [r] rows
          #   @return [Integer, nil] Number of visible text lines (rows attribute).
          option :rows, default: proc { nil }

          # @!attribute [r] cols
          #   @return [Integer, nil] Visible width in character columns (cols attribute).
          option :cols, default: proc { nil }

          # @!attribute [r] maxlength
          #   @return [Integer, nil] Maximum number of characters allowed.
          option :maxlength, default: proc { nil }

          # @!attribute [r] minlength
          #   @return [Integer, nil] Minimum number of characters required.
          option :minlength, default: proc { nil }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the textarea.
          option :css_classes, default: proc { "" }

          # @!attribute [r] data
          #   @return [Hash] Data attributes for the textarea.
          option :data, default: proc { {} }

          private

          # Builds the CSS class string for the textarea.
          #
          # @return [String] The combined CSS classes
          # @api private
          def textarea_classes
            classes = ["textarea"]
            classes << "textarea-ghost" if ghost
            classes << "textarea-#{color}" if color
            classes << "textarea-#{size}" if size
            add_validator_class(classes)
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds HTML attributes for the textarea.
          #
          # @return [Hash] The HTML attributes
          # @api private
          def textarea_attributes
            attrs = {
              class: textarea_classes
            }
            attrs[:name] = name if name.present?
            attrs[:id] = id if id.present?
            attrs[:placeholder] = placeholder if placeholder.present?
            attrs[:disabled] = true if disabled
            attrs[:required] = true if required
            attrs[:readonly] = true if readonly
            attrs[:rows] = rows if rows
            attrs[:cols] = cols if cols
            attrs[:maxlength] = maxlength if maxlength
            attrs[:minlength] = minlength if minlength
            attrs.merge!(data: data) if data.present?
            attrs
          end
        end
      end
    end
  end
end

