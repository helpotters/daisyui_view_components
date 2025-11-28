# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Actions
      # Button component module for user actions and choices.
      #
      # Buttons are interactive elements that allow users to take actions
      # or make choices with a single tap or click.
      module Button
        # Renders a button component for user interactions.
        #
        # Buttons support multiple sizes, semantic colors, style variants,
        # and shape modifiers. They can render as different HTML elements
        # (button, a, input) and support icons.
        #
        # @example Basic button
        #   <%= render DaisyuiViewComponents::Ui::Actions::Button::Component.new(
        #     text: "Click me"
        #   ) %>
        #
        # @example Primary colored button
        #   <%= render DaisyuiViewComponents::Ui::Actions::Button::Component.new(
        #     text: "Submit",
        #     color: :primary
        #   ) %>
        #
        # @example Outline button with size
        #   <%= render DaisyuiViewComponents::Ui::Actions::Button::Component.new(
        #     text: "Learn More",
        #     color: :secondary,
        #     style: :outline,
        #     size: "lg"
        #   ) %>
        #
        # @example Button as a link
        #   <%= render DaisyuiViewComponents::Ui::Actions::Button::Component.new(
        #     text: "Go Home",
        #     tag: :a,
        #     href: "/home",
        #     color: :accent
        #   ) %>
        #
        # @example Circle button with icon
        #   <%= render DaisyuiViewComponents::Ui::Actions::Button::Component.new(
        #     icon: '<svg>...</svg>',
        #     shape: :circle,
        #     color: :primary
        #   ) %>
        #
        # @example Disabled button
        #   <%= render DaisyuiViewComponents::Ui::Actions::Button::Component.new(
        #     text: "Unavailable",
        #     disabled: true
        #   ) %>
        #
        # @see https://daisyui.com/components/button/ DaisyUI Button Documentation
        class Component < ApplicationComponent
          # @!attribute [r] text
          #   @return [String, nil] The text content to display in the button.
          option :text, default: proc { nil }

          # @!attribute [r] size
          #   @return [String] The size variant of the button.
          #     Valid values: "xs", "sm", "md", "lg", "xl". Defaults to "md".
          option :size, default: proc { "md" }, type: proc { |v| %w[xs sm md lg xl].include?(v) ? v : "md" }

          # @!attribute [r] color
          #   @return [Symbol, nil] The semantic color of the button.
          #     Valid values: :primary, :secondary, :accent, :neutral,
          #     :info, :success, :warning, :error. When nil, default styling is used.
          option :color, default: proc { nil }, type: proc { |v| %i[primary secondary accent neutral info success warning error].include?(v) ? v : nil }

          # @!attribute [r] style
          #   @return [Symbol, nil] The visual style variant of the button.
          #     Valid values: :outline, :dash, :soft, :ghost, :link.
          #     When nil, the default solid style is used.
          option :style, default: proc { nil }, type: proc { |v| %i[outline dash soft ghost link].include?(v) ? v : nil }

          # @!attribute [r] shape
          #   @return [Symbol, nil] The shape modifier of the button.
          #     Valid values: :square, :circle.
          #     When nil, the default rectangular shape is used.
          option :shape, default: proc { nil }, type: proc { |v| %i[square circle].include?(v) ? v : nil }

          # @!attribute [r] wide
          #   @return [Boolean] Whether the button has extra horizontal padding.
          option :wide, default: proc { false }

          # @!attribute [r] block
          #   @return [Boolean] Whether the button is full width.
          option :block, default: proc { false }

          # @!attribute [r] active
          #   @return [Boolean] Whether the button appears in an active state.
          option :active, default: proc { false }

          # @!attribute [r] disabled
          #   @return [Boolean] Whether the button is disabled.
          option :disabled, default: proc { false }

          # @!attribute [r] icon
          #   @return [String, nil, false] An SVG icon string to display.
          #     Pass false to explicitly disable any icon.
          option :icon, default: proc { nil }

          # @!attribute [r] icon_position
          #   @return [Symbol] Position of the icon relative to text.
          #     Valid values: :start, :end. Defaults to :start.
          option :icon_position, default: proc { :start }, type: proc { |v| %i[start end].include?(v) ? v : :start }

          # @!attribute [r] tag
          #   @return [Symbol] The HTML element to use for the button.
          #     Valid values: :button, :a, :input. Defaults to :button.
          option :tag, default: proc { :button }, type: proc { |v| %i[button a input].include?(v) ? v : :button }

          # @!attribute [r] type
          #   @return [String, nil] The type attribute for button/input elements.
          #     Common values: "button", "submit", "reset".
          option :type, default: proc { nil }

          # @!attribute [r] href
          #   @return [String, nil] The URL for anchor tag buttons.
          option :href, default: proc { nil }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes to apply to the button element.
          option :css_classes, default: proc { "" }

          # @!attribute [r] html_options
          #   @return [Hash] Additional HTML attributes to apply to the button element.
          option :html_options, default: proc { {} }

          private

          # Builds the CSS class string for the button element.
          #
          # @return [String] The combined CSS classes for the button
          # @api private
          def button_classes
            classes = ["btn"]
            classes << "btn-#{size}" unless size == "md"
            classes << "btn-#{color}" if color
            classes << "btn-#{style}" if style
            classes << "btn-#{shape}" if shape
            classes << "btn-wide" if wide
            classes << "btn-block" if block
            classes << "btn-active" if active
            classes << "btn-disabled" if disabled
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the HTML attributes hash for the button element.
          #
          # @return [Hash] The combined HTML attributes
          # @api private
          def button_attributes
            attrs = { class: button_classes }
            attrs[:type] = resolved_type if tag == :button || tag == :input
            attrs[:href] = href if tag == :a && href
            attrs[:disabled] = true if disabled && tag != :a
            attrs[:value] = text if tag == :input
            attrs.merge(html_options)
          end

          # Resolves the type attribute for button/input elements.
          #
          # @return [String] The type attribute value
          # @api private
          def resolved_type
            type || "button"
          end

          # Renders the icon if provided and valid.
          #
          # @return [String, nil] The sanitized SVG string, or nil if no icon
          # @api private
          def render_icon
            return nil if icon == false
            return sanitize_svg(icon) if icon.is_a?(String) && !icon.empty?
            nil
          end

          # Sanitizes an SVG string to prevent XSS attacks.
          #
          # Allows only safe SVG elements and attributes while stripping
          # potentially dangerous content like scripts or event handlers.
          #
          # @param svg_string [String] The raw SVG markup to sanitize
          # @return [String] The sanitized SVG markup
          # @api private
          def sanitize_svg(svg_string)
            helpers.sanitize(
              svg_string,
              tags: %w[svg path circle rect line polyline polygon ellipse defs g use symbol mask marker clipPath pattern linearGradient radialGradient stop text tspan textPath],
              attributes: %w[xmlns viewBox fill stroke stroke-width stroke-linecap stroke-linejoin d cx cy r x y width height x1 y1 x2 y2 points class id transform size data-stroke aria-hidden]
            )
          end
        end
      end
    end
  end
end

