# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      # Badge component module for displaying labels, tags, and status indicators.
      #
      # Badges are small UI elements used to highlight information such as
      # counts, status, labels, or categories.
      module Badge
        # Renders a badge component for displaying inline labels or status.
        #
        # Badges support multiple sizes, semantic colors, and style variants.
        # They can optionally include an icon and be rendered as different
        # HTML elements (span or div).
        #
        # @example Basic badge
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Badge::Component.new(
        #     text: "New"
        #   ) %>
        #
        # @example Colored badge
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Badge::Component.new(
        #     text: "Success",
        #     color: :success
        #   ) %>
        #
        # @example Outline badge with size
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Badge::Component.new(
        #     text: "Featured",
        #     color: :primary,
        #     style: :outline,
        #     size: "lg"
        #   ) %>
        #
        # @example Badge with custom icon
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Badge::Component.new(
        #     text: "Verified",
        #     color: :success,
        #     icon: '<svg>...</svg>'
        #   ) %>
        #
        # @example Ghost style badge
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Badge::Component.new(
        #     text: "Draft",
        #     style: :ghost,
        #     size: "sm"
        #   ) %>
        #
        # @see https://daisyui.com/components/badge/ DaisyUI Badge Documentation
        class Component < ApplicationComponent
          # @!attribute [r] text
          #   @return [String, nil] The text content to display in the badge.
          option :text, default: proc { nil }

          # @!attribute [r] size
          #   @return [String] The size variant of the badge.
          #     Valid values: "xs", "sm", "md", "lg", "xl". Defaults to "md".
          option :size, default: proc { "md" }, type: proc { |v| %w[xs sm md lg xl].include?(v) ? v : "md" }

          # @!attribute [r] color
          #   @return [Symbol, nil] The semantic color of the badge.
          #     Valid values: :primary, :secondary, :accent, :neutral,
          #     :info, :success, :warning, :error. When nil, default styling is used.
          option :color, default: proc { nil }, type: proc { |v| %i[primary secondary accent neutral info success warning error].include?(v) ? v : nil }

          # @!attribute [r] style
          #   @return [Symbol, nil] The visual style variant of the badge.
          #     Valid values: :outline, :dash, :soft, :ghost.
          #     When nil, the default solid style is used.
          option :style, default: proc { nil }, type: proc { |v| %i[outline dash soft ghost].include?(v) ? v : nil }

          # @!attribute [r] icon
          #   @return [String, nil, false] An SVG icon string to display before the text.
          #     Pass false to explicitly disable any icon.
          option :icon, default: proc { nil }

          # @!attribute [r] tag
          #   @return [Symbol] The HTML element to use for the badge.
          #     Valid values: :span, :div. Defaults to :span.
          option :tag, default: proc { :span }, type: proc { |v| %i[span div].include?(v) ? v : :span }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes to apply to the badge element.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the badge element.
          #
          # @return [String] The combined CSS classes for the badge
          # @api private
          def badge_classes
            classes = ["badge"]
            classes << "badge-#{size}"
            classes << "badge-#{color}" if color
            classes << "badge-#{style}" if style
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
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
              attributes: %w[xmlns viewBox fill stroke stroke-width stroke-linecap stroke-linejoin d cx cy r x y width height x1 y1 x2 y2 points class id transform size data-stroke]
            )
          end
        end
      end
    end
  end
end
