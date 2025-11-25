module DaisyuiViewComponents
  module Ui
    module DataDisplay
      module Badge
        class Component < ApplicationComponent
          option :text, default: proc { nil }
          option :size, default: proc { "md" }, type: proc { |v| %w[xs sm md lg xl].include?(v) ? v : "md" }
          option :color, default: proc { nil }, type: proc { |v| %i[primary secondary accent neutral info success warning error].include?(v) ? v : nil }
          option :style, default: proc { nil }, type: proc { |v| %i[outline dash soft ghost].include?(v) ? v : nil }
          option :icon, default: proc { nil }
          option :tag, default: proc { :span }, type: proc { |v| %i[span div].include?(v) ? v : :span }
          option :css_classes, default: proc { "" }

          private

          def badge_classes
            classes = ["badge"]
            classes << "badge-#{size}"
            classes << "badge-#{color}" if color
            classes << "badge-#{style}" if style
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          def render_icon
            return nil if icon == false
            return sanitize_svg(icon) if icon.is_a?(String) && !icon.empty?
            nil
          end

          def sanitize_svg(svg_string)
            # Sanitize SVG to prevent XSS while allowing valid SVG elements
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

