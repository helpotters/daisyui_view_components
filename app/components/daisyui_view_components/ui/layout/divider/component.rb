# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Layout
      # Divider component module for separating content.
      #
      # Divider is used to separate content vertically or horizontally
      # with an optional text label in the middle.
      module Divider
        # Renders a divider component for separating content.
        #
        # The divider can display optional text (like "OR") and supports
        # vertical/horizontal orientations, color variants, and text positioning.
        #
        # @example Basic divider with text
        #   <%= render DaisyuiViewComponents::Ui::Layout::Divider::Component.new(
        #     text: "OR"
        #   ) %>
        #
        # @example Divider without text
        #   <%= render DaisyuiViewComponents::Ui::Layout::Divider::Component.new %>
        #
        # @example Horizontal divider
        #   <%= render DaisyuiViewComponents::Ui::Layout::Divider::Component.new(
        #     text: "OR",
        #     direction: :horizontal
        #   ) %>
        #
        # @example Colored divider
        #   <%= render DaisyuiViewComponents::Ui::Layout::Divider::Component.new(
        #     text: "Primary",
        #     color: :primary
        #   ) %>
        #
        # @example Divider with text at start
        #   <%= render DaisyuiViewComponents::Ui::Layout::Divider::Component.new(
        #     text: "Start",
        #     placement: :start
        #   ) %>
        #
        # @see https://daisyui.com/components/divider/ DaisyUI Divider Documentation
        class Component < ApplicationComponent
          # @!attribute [r] text
          #   @return [String, nil] Optional text to display in the divider.
          option :text, default: proc { nil }

          # @!attribute [r] direction
          #   @return [Symbol] The direction of the divider.
          #     Valid values: :vertical (default, for stacked content),
          #     :horizontal (for side-by-side content).
          option :direction, default: proc { :vertical }, type: proc { |v|
            %i[vertical horizontal].include?(v) ? v : :vertical
          }

          # @!attribute [r] color
          #   @return [Symbol, nil] The color variant of the divider.
          #     Valid values: :neutral, :primary, :secondary, :accent,
          #     :success, :warning, :info, :error. When nil, default styling is used.
          option :color, default: proc { nil }, type: proc { |v|
            %i[neutral primary secondary accent success warning info error].include?(v) ? v : nil
          }

          # @!attribute [r] placement
          #   @return [Symbol, nil] The text placement within the divider.
          #     Valid values: :start, :end. When nil, text is centered (default).
          option :placement, default: proc { nil }, type: proc { |v|
            %i[start end].include?(v) ? v : nil
          }

          # @!attribute [r] responsive
          #   @return [Boolean] Whether to use responsive direction
          #     (vertical on mobile, horizontal on lg screens).
          option :responsive, default: proc { false }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the divider.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the divider element.
          #
          # @return [String] The combined CSS classes
          # @api private
          def divider_classes
            classes = ["divider"]

            # Direction classes
            if responsive
              classes << "lg:divider-horizontal"
            elsif direction == :horizontal
              classes << "divider-horizontal"
            end
            # Note: divider-vertical is the default, not explicitly needed

            # Color
            classes << "divider-#{color}" if color

            # Placement
            classes << "divider-#{placement}" if placement

            # Custom classes
            classes << css_classes unless css_classes.empty?

            classes.compact.join(" ")
          end
        end
      end
    end
  end
end

