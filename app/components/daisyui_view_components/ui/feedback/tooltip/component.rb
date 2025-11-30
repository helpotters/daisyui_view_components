# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Feedback
      # Tooltip component module for displaying hover messages.
      #
      # Tooltips are used to show additional information when hovering over an element.
      # They support simple text tooltips via data-tip attribute or custom content
      # via tooltip-content div.
      module Tooltip
        # Renders a Tooltip component for displaying hover messages.
        #
        # The tooltip wraps an element and displays a message when hovering over it.
        # It supports simple text tooltips or custom content, various placements,
        # color variants, and can be forced open.
        #
        # @example Basic tooltip with text
        #   <%= render DaisyuiViewComponents::Ui::Feedback::Tooltip::Component.new(
        #     tip: "hello"
        #   ) do %>
        #     <button class="btn">Hover me</button>
        #   <% end %>
        #
        # @example Tooltip with custom content
        #   <%= render DaisyuiViewComponents::Ui::Feedback::Tooltip::Component.new do |tooltip| %>
        #     <%= tooltip.with_tooltip_content do %>
        #       <div class="animate-bounce text-orange-400 -rotate-10 text-2xl font-black">Wow!</div>
        #     <% end %>
        #     <button class="btn">Hover me</button>
        #   <% end %>
        #
        # @example Tooltip with placement
        #   <%= render DaisyuiViewComponents::Ui::Feedback::Tooltip::Component.new(
        #     tip: "hello",
        #     placement: :bottom
        #   ) do %>
        #     <button class="btn">Hover me</button>
        #   <% end %>
        #
        # @example Tooltip with color
        #   <%= render DaisyuiViewComponents::Ui::Feedback::Tooltip::Component.new(
        #     tip: "primary",
        #     color: :primary
        #   ) do %>
        #     <button class="btn btn-primary">primary</button>
        #   <% end %>
        #
        # @example Force open tooltip
        #   <%= render DaisyuiViewComponents::Ui::Feedback::Tooltip::Component.new(
        #     tip: "hello",
        #     open: true
        #   ) do %>
        #     <button class="btn">Force open</button>
        #   <% end %>
        #
        # @see https://daisyui.com/components/tooltip/ DaisyUI Tooltip Documentation
        class Component < ApplicationComponent
          # @!attribute [r] tip
          #   @return [String, nil] The tooltip text to display via data-tip attribute.
          #     When provided, this creates a simple text tooltip.
          #     When nil, use tooltip_content slot for custom content.
          option :tip, default: proc { nil }

          # @!attribute [r] placement
          #   @return [Symbol, nil] The placement of the tooltip.
          #     Valid values: :top (default), :bottom, :left, :right.
          #     When nil, uses the default (:top).
          option :placement, default: proc { nil }, type: proc { |v|
            %i[top bottom left right].include?(v) ? v : nil
          }

          # @!attribute [r] color
          #   @return [Symbol, nil] The color variant of the tooltip.
          #     Valid values: :neutral, :primary, :secondary, :accent,
          #     :info, :success, :warning, :error. When nil, default styling is used.
          option :color, default: proc { nil }, type: proc { |v|
            %i[neutral primary secondary accent info success warning error].include?(v) ? v : nil
          }

          # @!attribute [r] open
          #   @return [Boolean] Whether to force the tooltip open.
          #     When true, adds the tooltip-open class.
          option :open, default: proc { false }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the tooltip container.
          option :css_classes, default: proc { "" }

          renders_one :tooltip_content

          private

          # Builds the CSS class string for the tooltip container.
          #
          # @return [String] The combined CSS classes
          # @api private
          def tooltip_classes
            classes = ["tooltip"]
            classes << "tooltip-#{placement}" if placement && placement != :top
            classes << "tooltip-#{color}" if color
            classes << "tooltip-open" if open
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the attributes hash for the tooltip container.
          #
          # @return [Hash] The attributes for the tooltip container
          # @api private
          def tooltip_attributes
            attrs = { class: tooltip_classes }
            attrs[:"data-tip"] = tip if tip.present?
            attrs
          end
        end
      end
    end
  end
end

