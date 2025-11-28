# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Navigation
      module Breadcrumbs
        class Component < ApplicationComponent
          # Each item can be:
          # - A String (rendered as plain text)
          # - A Hash with keys: :label, :href (optional), :icon (optional)
          option :items, default: proc { [] }
          option :size, default: proc { nil }, type: proc { |v| %w[xs sm lg xl].include?(v) ? v : nil }
          option :css_classes, default: proc { "" }

          private

          def breadcrumbs_classes
            classes = ["breadcrumbs"]
            classes << "text-#{size}" if size
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          def item_label(item)
            return item if item.is_a?(String)
            return item[:label] || item["label"] if item.is_a?(Hash)
            item.respond_to?(:label) ? item.label : item.to_s
          end

          def item_href(item)
            return nil unless item.is_a?(Hash)
            item[:href] || item["href"]
          end

          def item_icon(item)
            return nil unless item.is_a?(Hash)
            icon = item[:icon] || item["icon"]
            return nil if icon.nil? || icon == false
            sanitize_svg(icon) if icon.is_a?(String) && !icon.empty?
          end

          def last_item?(index)
            index == items.length - 1
          end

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

