# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataInput
      module FileInput
        # Renders a file input component for uploading files.
        #
        # @example Basic file input
        #   <%= render DaisyuiViewComponents::Ui::DataInput::FileInput::Component.new %>
        #
        # @example File input with color and size
        #   <%= render DaisyuiViewComponents::Ui::DataInput::FileInput::Component.new(
        #     color: :primary,
        #     size: :lg
        #   ) %>
        #
        # @example File input with accept and multiple
        #   <%= render DaisyuiViewComponents::Ui::DataInput::FileInput::Component.new(
        #     name: "images[]",
        #     accept: "image/*",
        #     multiple: true
        #   ) %>
        #
        # @example Ghost style file input
        #   <%= render DaisyuiViewComponents::Ui::DataInput::FileInput::Component.new(
        #     ghost: true
        #   ) %>
        #
        # @see https://daisyui.com/components/file-input/ DaisyUI File Input Documentation
        class Component < ApplicationComponent
          # @!attribute [r] name
          #   @return [String, nil] The name attribute for the input.
          option :name, default: proc { nil }

          # @!attribute [r] id
          #   @return [String, nil] The id attribute for the input.
          option :id, default: proc { nil }

          # @!attribute [r] accept
          #   @return [String, nil] File types to accept (e.g., "image/*", ".pdf,.doc").
          option :accept, default: proc { nil }

          # @!attribute [r] multiple
          #   @return [Boolean] Whether to allow multiple file selection.
          option :multiple, default: proc { false }

          # @!attribute [r] disabled
          #   @return [Boolean] Whether the input is disabled.
          option :disabled, default: proc { false }

          # @!attribute [r] required
          #   @return [Boolean] Whether the input is required.
          option :required, default: proc { false }

          # @!attribute [r] ghost
          #   @return [Boolean] Whether to use ghost style.
          option :ghost, default: proc { false }

          # @!attribute [r] color
          #   @return [Symbol, nil] The color variant.
          #     Valid values: :neutral, :primary, :secondary, :accent, :info, :success, :warning, :error
          option :color, default: proc { nil }, type: proc { |v|
            %i[neutral primary secondary accent info success warning error].include?(v) ? v : nil
          }

          # @!attribute [r] size
          #   @return [Symbol, nil] The size of the input.
          #     Valid values: :xs, :sm, :md, :lg, :xl
          option :size, default: proc { nil }, type: proc { |v|
            %i[xs sm md lg xl].include?(v) ? v : nil
          }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the input.
          option :css_classes, default: proc { "" }

          # @!attribute [r] data
          #   @return [Hash] Data attributes for the input.
          option :data, default: proc { {} }

          private

          # Builds the CSS class string for the file input.
          #
          # @return [String] The combined CSS classes
          # @api private
          def file_input_classes
            classes = ["file-input"]
            classes << "file-input-ghost" if ghost
            classes << "file-input-#{color}" if color
            classes << "file-input-#{size}" if size
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the HTML attributes for the input.
          #
          # @return [Hash] The HTML attributes
          # @api private
          def input_attributes
            attrs = { type: "file", class: file_input_classes }
            attrs[:name] = name if name.present?
            attrs[:id] = id if id.present?
            attrs[:accept] = accept if accept.present?
            attrs[:multiple] = true if multiple
            attrs[:disabled] = true if disabled
            attrs[:required] = true if required
            attrs[:data] = data unless data.empty?
            attrs
          end
        end
      end
    end
  end
end

