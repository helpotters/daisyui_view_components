# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Feedback
      module RadialProgress
        # Renders a RadialProgress component that shows the progress of a task or the passing of time
        # in a circular/radial format.
        #
        # The radial progress uses a `<div>` element (not `<progress>`) with CSS custom properties
        # to control the progress value, size, and thickness. It supports custom colors, backgrounds,
        # and borders.
        #
        # @example Basic radial progress
        #   <%= render DaisyuiViewComponents::Ui::Feedback::RadialProgress::Component.new(value: 70) do %>
        #     70%
        #   <% end %>
        #
        # @example Radial progress with custom color
        #   <%= render DaisyuiViewComponents::Ui::Feedback::RadialProgress::Component.new(
        #     value: 70,
        #     text_color: :primary
        #   ) do %>
        #     70%
        #   <% end %>
        #
        # @example Radial progress with custom size and thickness
        #   <%= render DaisyuiViewComponents::Ui::Feedback::RadialProgress::Component.new(
        #     value: 70,
        #     size: "12rem",
        #     thickness: "2px"
        #   ) do %>
        #     70%
        #   <% end %>
        #
        # @see https://daisyui.com/components/radial-progress/ DaisyUI Radial Progress Documentation
        class Component < ApplicationComponent
          # @!attribute [r] value
          #   @return [Integer] The current progress value (0-100).
          #     Required for the radial progress to display correctly.
          option :value, type: proc { |v| v.is_a?(Integer) ? v : nil }

          # @!attribute [r] size
          #   @return [String, nil] The size of the radial progress.
          #     Uses CSS custom property `--size`. Defaults to 5rem if not specified.
          option :size, default: proc { nil }

          # @!attribute [r] thickness
          #   @return [String, nil] The thickness of the progress ring.
          #     Uses CSS custom property `--thickness`. Defaults to 10% of size if not specified.
          option :thickness, default: proc { nil }

          # @!attribute [r] text_color
          #   @return [Symbol, String, nil] The text color variant or custom class.
          #     Valid values: :primary, :secondary, :accent, :info, :success, :warning, :error,
          #     or a string for custom classes (e.g., "text-primary").
          option :text_color, default: proc { nil }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the radial progress element.
          #     Can include background colors, borders, etc.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the radial progress element.
          #
          # @return [String] The combined CSS classes
          # @api private
          def radial_progress_classes
            classes = ["radial-progress"]
            
            case text_color
            when Symbol
              classes << "text-#{text_color}" if %i[primary secondary accent info success warning error].include?(text_color)
            when String
              classes << text_color
            end
            
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the inline style string with CSS custom properties.
          #
          # @return [String] The inline style string
          # @api private
          def radial_progress_style
            styles = []
            styles << "--value:#{value};" if value
            styles << "--size:#{size};" if size
            styles << "--thickness:#{thickness};" if thickness
            styles.join(" ")
          end
        end
      end
    end
  end
end

