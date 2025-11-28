# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      # Avatar component module for displaying user images or placeholders.
      #
      # Avatars are used to represent users or entities with a profile image
      # or a text placeholder when no image is available.
      module Avatar
        # Renders an avatar component with an image or text placeholder.
        #
        # The avatar supports multiple sizes, rounding styles, and can display
        # an online/offline status indicator. When no image is provided, it can
        # show a text placeholder (e.g., initials).
        #
        # @example Basic avatar with image
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Avatar::Component.new(
        #     src: "https://example.com/avatar.jpg",
        #     alt: "User Name"
        #   ) %>
        #
        # @example Avatar with placeholder text (initials)
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Avatar::Component.new(
        #     placeholder: "JD"
        #   ) %>
        #
        # @example Large avatar with online status
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Avatar::Component.new(
        #     src: user.avatar_url,
        #     alt: user.name,
        #     size: 32,
        #     status: :online
        #   ) %>
        #
        # @example Circular avatar
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Avatar::Component.new(
        #     src: avatar_url,
        #     rounded: "rounded-full"
        #   ) %>
        #
        # @example Small placeholder avatar with offline status
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Avatar::Component.new(
        #     placeholder: "AB",
        #     size: 12,
        #     status: :offline
        #   ) %>
        #
        # @see https://daisyui.com/components/avatar/ DaisyUI Avatar Documentation
        class Component < ApplicationComponent
          # @!attribute [r] src
          #   @return [String, nil] The URL of the avatar image.
          #     When nil or empty, a placeholder will be shown if provided.
          option :src, default: proc { nil }

          # @!attribute [r] alt
          #   @return [String, nil] The alt text for the avatar image.
          #     Used for accessibility when displaying an image.
          option :alt, default: proc { nil }

          # @!attribute [r] placeholder
          #   @return [String, nil] Text to display when no image is provided.
          #     Typically used for initials (e.g., "JD" for John Doe).
          option :placeholder, default: proc { nil }

          # @!attribute [r] size
          #   @return [Integer] The size of the avatar in Tailwind width units.
          #     Valid values: 8, 12, 16, 20, 24, 32. Defaults to 24.
          option :size, default: proc { 24 }, type: proc { |v| [8, 12, 16, 20, 24, 32].include?(v) ? v : 24 }

          # @!attribute [r] rounded
          #   @return [String] The border-radius style for the avatar.
          #     Valid values: "rounded", "rounded-xl", "rounded-full".
          #     Defaults to "rounded".
          option :rounded, default: proc { "rounded" }, type: proc { |v| %w[rounded rounded-xl rounded-full].include?(v) ? v : "rounded" }

          # @!attribute [r] status
          #   @return [Symbol, nil] The online status indicator to display.
          #     Accepts :online or :offline. When nil, no status is shown.
          option :status, default: proc { nil }, type: proc { |v| %i[online offline].include?(v) ? v : nil }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes to apply to the avatar container.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the avatar container.
          #
          # @return [String] The combined CSS classes for the avatar wrapper
          # @api private
          def avatar_classes
            classes = ["avatar"]
            classes << "avatar-#{status}" if status
            classes << "avatar-placeholder" if placeholder?
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the CSS class string for the inner avatar element.
          #
          # @return [String] The combined CSS classes for the inner element
          # @api private
          def inner_classes
            classes = ["w-#{size}"]
            if placeholder?
              classes << "bg-neutral text-neutral-content rounded-full"
            else
              classes << rounded
            end
            classes.compact.join(" ")
          end

          # Checks if a placeholder should be displayed instead of an image.
          #
          # @return [Boolean] true if placeholder text is provided
          # @api private
          def placeholder?
            placeholder.present?
          end

          # Returns the placeholder text to display.
          #
          # @return [String] The placeholder text, or empty string if not available
          # @api private
          def placeholder_text
            return placeholder if placeholder.is_a?(String)
            return placeholder.to_s if placeholder.respond_to?(:to_s)
            ""
          end

          # Determines the appropriate text size class for the placeholder.
          #
          # Maps avatar sizes to corresponding Tailwind text size classes
          # for optimal visual appearance.
          #
          # @return [String] The Tailwind text size class (e.g., "text-xl")
          # @api private
          def placeholder_text_size
            case size
            when 8
              "text-xs"
            when 12
              "text-sm"
            when 16
              "text-base"
            when 20
              "text-lg"
            when 24
              "text-xl"
            when 32
              "text-2xl"
            else
              "text-base"
            end
          end
        end
      end
    end
  end
end
