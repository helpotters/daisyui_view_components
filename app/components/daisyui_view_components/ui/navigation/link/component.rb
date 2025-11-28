# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Navigation
      module Link
        # Renders a Link component that adds underline style to links.
        #
        # Tailwind CSS resets the style of links by default. The link class
        # makes it look like a normal link again with an underline.
        #
        # @example Basic link
        #   <%= render DaisyuiViewComponents::Ui::Navigation::Link::Component.new(
        #     href: "#",
        #     text: "Click me"
        #   ) %>
        #
        # @example Link with primary color
        #   <%= render DaisyuiViewComponents::Ui::Navigation::Link::Component.new(
        #     href: "#",
        #     text: "Click me",
        #     color: :primary
        #   ) %>
        #
        # @example Link with hover style
        #   <%= render DaisyuiViewComponents::Ui::Navigation::Link::Component.new(
        #     href: "#",
        #     text: "Click me",
        #     hover: true
        #   ) %>
        #
        # @see https://daisyui.com/components/link/ DaisyUI Link Documentation
        class Component < ApplicationComponent
          # @!attribute [r] href
          #   @return [String, nil] The URL for the link.
          option :href, default: proc { "#" }

          # @!attribute [r] text
          #   @return [String, nil] The link text (alternative to content block).
          option :text, default: proc { nil }

          # @!attribute [r] color
          #   @return [Symbol, nil] Link color variant.
          option :color, default: proc { nil }, type: proc { |v|
            %i[neutral primary secondary accent success info warning error].include?(v) ? v : nil
          }

          # @!attribute [r] hover
          #   @return [Boolean] Whether to show underline only on hover.
          option :hover, default: proc { false }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the link.
          option :css_classes, default: proc { "" }

          # @!attribute [r] target
          #   @return [String, nil] Target attribute for the link (e.g., "_blank").
          option :target, default: proc { nil }

          # @!attribute [r] rel
          #   @return [String, nil] Rel attribute for the link (e.g., "noopener noreferrer").
          option :rel, default: proc { nil }

          private

          # Builds the CSS class string for the link.
          #
          # @return [String] The combined CSS classes
          # @api private
          def link_classes
            classes = ["link"]
            classes << "link-hover" if hover
            classes << "link-#{color}" if color
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Gets the link text from options or content.
          #
          # @return [String, nil]
          # @api private
          def link_text
            text.presence || (content.present? ? content.to_s : nil)
          end
        end
      end
    end
  end
end

