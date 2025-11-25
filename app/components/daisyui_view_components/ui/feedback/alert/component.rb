module DaisyuiViewComponents
  module Ui
    module Feedback
      module Alert
        class Component < ApplicationComponent
          option :message, default: proc { nil }
          option :title, default: proc { nil }
          option :description, default: proc { nil }
          option :color, default: proc { nil }, type: proc { |v| %i[info success warning error].include?(v) ? v : nil }
          option :style, default: proc { nil }, type: proc { |v| %i[outline dash soft].include?(v) ? v : nil }
          option :direction, default: proc { nil }, type: proc { |v| %i[vertical horizontal].include?(v) ? v : nil }
          option :icon, default: proc { nil }
          option :actions, default: proc { nil }
          option :css_classes, default: proc { "" }

          private

          def alert_classes
            classes = ["alert"]
            classes << "alert-#{color}" if color
            classes << "alert-#{style}" if style
            classes << "alert-#{direction}" if direction
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          def icon_classes
            base_classes = "h-6 w-6 shrink-0"
            color_class = color ? "stroke-current" : "stroke-info"
            "#{base_classes} #{color_class}"
          end

          def default_icon
            return nil if icon == false
            return nil unless icon == true || icon.nil?

            case color
            when :info
              info_icon
            when :success
              success_icon
            when :warning
              warning_icon
            when :error
              error_icon
            else
              info_icon
            end
          end

          def info_icon
            '<svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" class="' + icon_classes + '"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path></svg>'
          end

          def success_icon
            '<svg xmlns="http://www.w3.org/2000/svg" class="' + icon_classes + '" fill="none" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" /></svg>'
          end

          def warning_icon
            '<svg xmlns="http://www.w3.org/2000/svg" class="' + icon_classes + '" fill="none" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z" /></svg>'
          end

          def error_icon
            '<svg xmlns="http://www.w3.org/2000/svg" class="' + icon_classes + '" fill="none" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 14l2-2m0 0l2-2m-2 2l-2-2m2 2l2 2m7-2a9 9 0 11-18 0 9 9 0 0118 0z" /></svg>'
          end

          def render_icon
            return nil if icon == false
            if icon.is_a?(String) && !icon.empty?
              return sanitize_svg(icon)
            end
            return default_icon if icon == true || (icon.nil? && color)
            nil
          end

          def sanitize_svg(svg_string)
            # Sanitize SVG to prevent XSS while allowing valid SVG elements
            # Rails sanitize helper with SVG-specific tags and attributes
            helpers.sanitize(
              svg_string,
              tags: %w[svg path circle rect line polyline polygon ellipse defs g use symbol mask marker clipPath pattern linearGradient radialGradient stop text tspan textPath],
              attributes: %w[xmlns viewBox fill stroke stroke-width stroke-linecap stroke-linejoin d cx cy r x y width height x1 y1 x2 y2 points class id transform]
            )
          end
        end
      end
    end
  end
end

