# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataInput
      module InputField
        # Renders an Input field component for text input.
        #
        # Can be used as a simple input tag or as a wrapper label with content inside
        # (icons, text, badges, etc.).
        #
        # @example Basic text input
        #   <%= render DaisyuiViewComponents::Ui::DataInput::InputField::Component.new(
        #     placeholder: "Type here"
        #   ) %>
        #
        # @example Input with wrapper and icon
        #   <%= render DaisyuiViewComponents::Ui::DataInput::InputField::Component.new(
        #     placeholder: "Search",
        #     type: "search"
        #   ) do %>
        #     <svg class="h-[1em] opacity-50" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
        #       <circle cx="11" cy="11" r="8"></circle>
        #       <path d="m21 21-4.3-4.3"></path>
        #     </svg>
        #     <input type="search" class="grow" placeholder="Search" />
        #   <% end %>
        #
        # @see https://daisyui.com/components/input/ DaisyUI Input Documentation
        class Component < ApplicationComponent
          # @!attribute [r] type
          #   @return [String] Input type (text, email, password, search, tel, url, etc.).
          option :type, default: proc { "text" }

          # @!attribute [r] name
          #   @return [String, nil] Input name attribute.
          option :name, default: proc { nil }

          # @!attribute [r] id
          #   @return [String, nil] Input id attribute.
          option :id, default: proc { nil }

          # @!attribute [r] value
          #   @return [String, nil] Input value attribute.
          option :value, default: proc { nil }

          # @!attribute [r] placeholder
          #   @return [String, nil] Input placeholder text.
          option :placeholder, default: proc { nil }

          # @!attribute [r] disabled
          #   @return [Boolean] Whether the input is disabled.
          option :disabled, default: proc { false }

          # @!attribute [r] required
          #   @return [Boolean] Whether the input is required.
          option :required, default: proc { false }

          # @!attribute [r] readonly
          #   @return [Boolean] Whether the input is readonly.
          option :readonly, default: proc { false }

          # @!attribute [r] ghost
          #   @return [Boolean] Whether to use ghost style.
          option :ghost, default: proc { false }

          # @!attribute [r] color
          #   @return [Symbol, nil] Input color variant.
          option :color, default: proc { nil }, type: proc { |v|
            %i[neutral primary secondary accent info success warning error].include?(v) ? v : nil
          }

          # @!attribute [r] size
          #   @return [Symbol] Input size.
          option :size, default: proc { :md }, type: proc { |v|
            %i[xs sm md lg xl].include?(v) ? v : :md
          }

          # @!attribute [r] bordered
          #   @return [Boolean] Whether to use bordered style.
          option :bordered, default: proc { false }

          # @!attribute [r] validator
          #   @return [Boolean] Whether to use validator styling.
          option :validator, default: proc { false }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the input or wrapper.
          option :css_classes, default: proc { "" }

          # @!attribute [r] input_css_classes
          #   @return [String] Additional CSS classes for the inner input (when using wrapper mode).
          option :input_css_classes, default: proc { "" }

          # @!attribute [r] data
          #   @return [Hash] Data attributes for the input.
          option :data, default: proc { {} }

          # @!attribute [r] pattern
          #   @return [String, nil] Input pattern attribute for validation.
          option :pattern, default: proc { nil }

          # @!attribute [r] minlength
          #   @return [Integer, nil] Minimum length attribute.
          option :minlength, default: proc { nil }

          # @!attribute [r] maxlength
          #   @return [Integer, nil] Maximum length attribute.
          option :maxlength, default: proc { nil }

          # @!attribute [r] title
          #   @return [String, nil] Title attribute for validation messages.
          option :title, default: proc { nil }

          private

          # Whether to use wrapper mode (label with content).
          #
          # @return [Boolean]
          # @api private
          def wrapper_mode?
            content.present?
          end

          # Builds the CSS class string for the input or wrapper.
          #
          # @return [String] The combined CSS classes
          # @api private
          def input_classes
            classes = ["input"]
            classes << "input-ghost" if ghost
            classes << "input-#{color}" if color
            classes << "input-#{size}" if size
            classes << "input-bordered" if bordered
            classes << "validator" if validator
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the CSS class string for the inner input (wrapper mode).
          #
          # @return [String] The combined CSS classes
          # @api private
          def inner_input_classes
            classes = ["grow"]
            classes << input_css_classes unless input_css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds HTML attributes for the input.
          #
          # @return [Hash] The HTML attributes
          # @api private
          def input_attributes
            attrs = {
              type: type,
              class: wrapper_mode? ? inner_input_classes : input_classes
            }
            attrs[:name] = name if name.present?
            attrs[:id] = id if id.present?
            attrs[:value] = value if value.present?
            attrs[:placeholder] = placeholder if placeholder.present?
            attrs[:disabled] = true if disabled
            attrs[:required] = true if required
            attrs[:readonly] = true if readonly
            attrs[:pattern] = pattern if pattern.present?
            attrs[:minlength] = minlength if minlength
            attrs[:maxlength] = maxlength if maxlength
            attrs[:title] = title if title.present?
            attrs.merge!(data: data) if data.present?
            attrs
          end
        end
      end
    end
  end
end

