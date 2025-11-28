# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Navigation
      # Breadcrumbs component module for hierarchical navigation.
      #
      # Breadcrumbs help users understand their current location within a
      # website's hierarchy and provide a way to navigate back to parent pages.
      module Breadcrumbs
        # Renders a breadcrumbs component for navigation trail display.
        #
        # Breadcrumbs display a list of links representing the user's path
        # through the site hierarchy. Each item can be a plain string, or
        # a hash with label, href, and optional icon.
        #
        # @example Basic breadcrumbs with strings
        #   <%= render DaisyuiViewComponents::Ui::Navigation::Breadcrumbs::Component.new(
        #     items: ["Home", "Products", "Electronics"]
        #   ) %>
        #
        # @example Breadcrumbs with links
        #   <%= render DaisyuiViewComponents::Ui::Navigation::Breadcrumbs::Component.new(
        #     items: [
        #       { label: "Home", href: "/" },
        #       { label: "Products", href: "/products" },
        #       { label: "Electronics" }
        #     ]
        #   ) %>
        #
        # @example Breadcrumbs with icons
        #   <%= render DaisyuiViewComponents::Ui::Navigation::Breadcrumbs::Component.new(
        #     items: [
        #       { label: "Home", href: "/", icon: '<svg>...</svg>' },
        #       { label: "Documents", href: "/docs", icon: '<svg>...</svg>' },
        #       { label: "Current Page" }
        #     ]
        #   ) %>
        #
        # @example Small breadcrumbs
        #   <%= render DaisyuiViewComponents::Ui::Navigation::Breadcrumbs::Component.new(
        #     items: breadcrumb_items,
        #     size: "sm"
        #   ) %>
        #
        # @example Large breadcrumbs with custom classes
        #   <%= render DaisyuiViewComponents::Ui::Navigation::Breadcrumbs::Component.new(
        #     items: navigation_items,
        #     size: "lg",
        #     css_classes: "max-w-xl"
        #   ) %>
        #
        # @note The last item in the breadcrumbs is typically rendered without
        #   a link, representing the current page.
        #
        # @see https://daisyui.com/components/breadcrumbs/ DaisyUI Breadcrumbs Documentation
        class Component < ApplicationComponent
          # @!attribute [r] items
          #   @return [Array<String, Hash>] Array of breadcrumb items to display.
          #     Each item can be:
          #     - A String (rendered as plain text)
          #     - A Hash with keys:
          #       - :label [String] The display text (required)
          #       - :href [String] The link URL (optional, omit for current page)
          #       - :icon [String] SVG icon markup (optional)
          option :items, default: proc { [] }

          # @!attribute [r] size
          #   @return [String, nil] The text size of the breadcrumbs.
          #     Valid values: "xs", "sm", "lg", "xl".
          #     When nil, uses the default text size.
          option :size, default: proc { nil }, type: proc { |v| %w[xs sm lg xl].include?(v) ? v : nil }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes to apply to the breadcrumbs container.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the breadcrumbs container.
          #
          # @return [String] The combined CSS classes for the breadcrumbs
          # @api private
          def breadcrumbs_classes
            classes = ["breadcrumbs"]
            classes << "text-#{size}" if size
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Extracts the label text from a breadcrumb item.
          #
          # @param item [String, Hash, Object] The breadcrumb item
          # @return [String] The label text to display
          # @api private
          def item_label(item)
            return item if item.is_a?(String)
            return item[:label] || item["label"] if item.is_a?(Hash)
            item.respond_to?(:label) ? item.label : item.to_s
          end

          # Extracts the href URL from a breadcrumb item.
          #
          # @param item [Hash] The breadcrumb item
          # @return [String, nil] The URL for the link, or nil if not a Hash
          # @api private
          def item_href(item)
            return nil unless item.is_a?(Hash)
            item[:href] || item["href"]
          end

          # Extracts and sanitizes the icon from a breadcrumb item.
          #
          # @param item [Hash] The breadcrumb item
          # @return [String, nil] The sanitized SVG markup, or nil if no icon
          # @api private
          def item_icon(item)
            return nil unless item.is_a?(Hash)
            icon = item[:icon] || item["icon"]
            return nil if icon.nil? || icon == false
            sanitize_svg(icon) if icon.is_a?(String) && !icon.empty?
          end

          # Checks if the given index is the last item in the breadcrumbs.
          #
          # Used to determine whether to render the item as a link or plain text.
          #
          # @param index [Integer] The index of the current item
          # @return [Boolean] true if this is the last item
          # @api private
          def last_item?(index)
            index == items.length - 1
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
