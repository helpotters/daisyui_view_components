# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      # Status component module for showing visual status indicators.
      #
      # Status is a really small icon to visually show the current status of an element,
      # like online, offline, error, etc.
      module Status
        # Renders a Status component for displaying visual status indicators.
        #
        # The status component supports multiple sizes and color variants.
        # It can be used with animations like animate-ping or animate-bounce.
        #
        # @example Basic status
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Status::Component.new %>
        #
        # @example Status with color
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Status::Component.new(
        #     color: :success
        #   ) %>
        #
        # @example Status with size
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Status::Component.new(
        #     size: :lg
        #   ) %>
        #
        # @example Status with ping animation
        #   <div class="inline-grid *:[grid-area:1/1]">
        #     <%= render DaisyuiViewComponents::Ui::DataDisplay::Status::Component.new(
        #       color: :error,
        #       css_classes: "animate-ping"
        #     ) %>
        #     <%= render DaisyuiViewComponents::Ui::DataDisplay::Status::Component.new(
        #       color: :error
        #     ) %>
        #   </div>
        #
        # @example Status with bounce animation
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Status::Component.new(
        #     color: :info,
        #     css_classes: "animate-bounce"
        #   ) %>
        #
        # @see https://daisyui.com/components/status/ DaisyUI Status Documentation
        class Component < ApplicationComponent
          # @!attribute [r] size
          #   @return [Symbol, nil] The size of the status indicator.
          #     Valid values: :xs, :sm, :md, :lg, :xl.
          #     Defaults to :md when nil.
          option :size, default: proc { nil }, type: proc { |v|
            %i[xs sm md lg xl].include?(v) ? v : nil
          }

          # @!attribute [r] color
          #   @return [Symbol, nil] The color variant of the status indicator.
          #     Valid values: :neutral, :primary, :secondary, :accent,
          #     :info, :success, :warning, :error. When nil, default styling is used.
          option :color, default: proc { nil }, type: proc { |v|
            %i[neutral primary secondary accent info success warning error].include?(v) ? v : nil
          }

          # @!attribute [r] tag
          #   @return [Symbol] The HTML tag to use for the status element.
          #     Valid values: :div, :span. Defaults to :span.
          option :tag, default: proc { :span }, type: proc { |v|
            %i[div span].include?(v) ? v : :span
          }

          # @!attribute [r] aria_label
          #   @return [String, nil] The aria-label for accessibility.
          option :aria_label, default: proc { nil }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the status element.
          #     Commonly used for animations (animate-ping, animate-bounce).
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the status element.
          #
          # @return [String] The combined CSS classes
          # @api private
          def status_classes
            classes = ["status"]
            classes << "status-#{size}" if size
            classes << "status-#{color}" if color
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the HTML attributes hash for the status element.
          #
          # @return [Hash] The HTML attributes
          # @api private
          def status_attributes
            attrs = { class: status_classes }
            attrs[:"aria-label"] = aria_label if aria_label
            attrs
          end
        end
      end
    end
  end
end

