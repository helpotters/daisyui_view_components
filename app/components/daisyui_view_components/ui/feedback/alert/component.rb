# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Feedback
      # Alert component module for displaying notification messages.
      #
      # Alerts are used to communicate important information to users,
      # such as success messages, warnings, errors, or general notifications.
      module Alert
        # Renders an alert component for displaying feedback messages.
        #
        # Alerts support semantic colors, multiple style variants, optional icons,
        # and can display structured content with titles, descriptions, and actions.
        # The icon is automatically selected based on the alert color when not
        # explicitly provided.
        #
        # @example Basic alert with message
        #   <%= render DaisyuiViewComponents::Ui::Feedback::Alert::Component.new(
        #     message: "This is an informational message."
        #   ) %>
        #
        # @example Success alert with auto icon
        #   <%= render DaisyuiViewComponents::Ui::Feedback::Alert::Component.new(
        #     message: "Your changes have been saved.",
        #     color: :success
        #   ) %>
        #
        # @example Error alert with title and description
        #   <%= render DaisyuiViewComponents::Ui::Feedback::Alert::Component.new(
        #     title: "Error",
        #     description: "Something went wrong. Please try again.",
        #     color: :error
        #   ) %>
        #
        # @example Warning alert with outline style
        #   <%= render DaisyuiViewComponents::Ui::Feedback::Alert::Component.new(
        #     message: "This action cannot be undone.",
        #     color: :warning,
        #     style: :outline
        #   ) %>
        #
        # @example Alert with custom icon
        #   <%= render DaisyuiViewComponents::Ui::Feedback::Alert::Component.new(
        #     message: "Custom notification",
        #     icon: '<svg>...</svg>'
        #   ) %>
        #
        # @example Alert without icon
        #   <%= render DaisyuiViewComponents::Ui::Feedback::Alert::Component.new(
        #     message: "No icon here",
        #     icon: false
        #   ) %>
        #
        # @example Alert with actions block
        #   <%= render DaisyuiViewComponents::Ui::Feedback::Alert::Component.new(
        #     message: "Session expiring soon",
        #     color: :warning,
        #     actions: '<button class="btn btn-sm">Extend</button>'
        #   ) %>
        #
        # @see https://daisyui.com/components/alert/ DaisyUI Alert Documentation
        class Component < ApplicationComponent
          # @!attribute [r] message
          #   @return [String, nil] The main message text for the alert.
          #     For simple alerts, this is the primary content.
          option :message, default: proc { nil }

          # @!attribute [r] title
          #   @return [String, nil] An optional title/heading for the alert.
          #     When present, the alert displays in a structured format.
          option :title, default: proc { nil }

          # @!attribute [r] description
          #   @return [String, nil] An optional description text for the alert.
          #     Used with title for more detailed alert content.
          option :description, default: proc { nil }

          # @!attribute [r] color
          #   @return [Symbol, nil] The semantic color of the alert.
          #     Valid values: :info, :success, :warning, :error.
          #     When set, an appropriate icon is automatically displayed.
          option :color, default: proc { nil }, type: proc { |v| %i[info success warning error].include?(v) ? v : nil }

          # @!attribute [r] style
          #   @return [Symbol, nil] The visual style variant of the alert.
          #     Valid values: :outline, :dash, :soft.
          #     When nil, the default solid style is used.
          option :style, default: proc { nil }, type: proc { |v| %i[outline dash soft].include?(v) ? v : nil }

          # @!attribute [r] direction
          #   @return [Symbol, nil] The layout direction of the alert content.
          #     Valid values: :vertical, :horizontal.
          #     When nil, uses the default horizontal layout.
          option :direction, default: proc { nil }, type: proc { |v| %i[vertical horizontal].include?(v) ? v : nil }

          # @!attribute [r] icon
          #   @return [String, Boolean, nil] Controls the alert icon.
          #     - String: Custom SVG icon markup
          #     - true: Show the default icon for the color
          #     - false: Explicitly hide the icon
          #     - nil: Show default icon only if color is set
          option :icon, default: proc { nil }

          # @!attribute [r] actions
          #   @return [String, nil] HTML content for action buttons/links.
          #     Rendered in the actions area of the alert.
          option :actions, default: proc { nil }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes to apply to the alert element.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the alert element.
          #
          # @return [String] The combined CSS classes for the alert
          # @api private
          def alert_classes
            classes = ["alert"]
            classes << "alert-#{color}" if color
            classes << "alert-#{style}" if style
            classes << "alert-#{direction}" if direction
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the CSS class string for the alert icon.
          #
          # @return [String] The combined CSS classes for the icon SVG
          # @api private
          def icon_classes
            base_classes = "h-6 w-6 shrink-0"
            color_class = color ? "stroke-current" : "stroke-info"
            "#{base_classes} #{color_class}"
          end

          # Returns the default SVG icon based on the alert color.
          #
          # Provides contextually appropriate icons for each semantic color:
          # - :info - Circle with "i" information symbol
          # - :success - Checkmark in a circle
          # - :warning - Triangle with exclamation mark
          # - :error - X mark in a circle
          #
          # @return [String, nil] The SVG markup for the default icon
          # @api private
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

          # Returns the SVG markup for the info icon.
          #
          # @return [String] SVG markup for the information circle icon
          # @api private
          def info_icon
            '<svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" class="' + icon_classes + '"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path></svg>'
          end

          # Returns the SVG markup for the success icon.
          #
          # @return [String] SVG markup for the success checkmark icon
          # @api private
          def success_icon
            '<svg xmlns="http://www.w3.org/2000/svg" class="' + icon_classes + '" fill="none" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" /></svg>'
          end

          # Returns the SVG markup for the warning icon.
          #
          # @return [String] SVG markup for the warning triangle icon
          # @api private
          def warning_icon
            '<svg xmlns="http://www.w3.org/2000/svg" class="' + icon_classes + '" fill="none" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z" /></svg>'
          end

          # Returns the SVG markup for the error icon.
          #
          # @return [String] SVG markup for the error X mark icon
          # @api private
          def error_icon
            '<svg xmlns="http://www.w3.org/2000/svg" class="' + icon_classes + '" fill="none" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 14l2-2m0 0l2-2m-2 2l-2-2m2 2l2 2m7-2a9 9 0 11-18 0 9 9 0 0118 0z" /></svg>'
          end

          # Renders the icon based on the current configuration.
          #
          # Handles three cases:
          # 1. icon: false - Returns nil (no icon)
          # 2. icon: String - Returns sanitized custom SVG
          # 3. icon: true or nil with color - Returns default icon
          #
          # @return [String, nil] The sanitized SVG markup or nil
          # @api private
          def render_icon
            return nil if icon == false
            if icon.is_a?(String) && !icon.empty?
              return sanitize_svg(icon)
            end
            return default_icon if icon == true || (icon.nil? && color)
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
              attributes: %w[xmlns viewBox fill stroke stroke-width stroke-linecap stroke-linejoin d cx cy r x y width height x1 y1 x2 y2 points class id transform]
            )
          end
        end
      end
    end
  end
end
