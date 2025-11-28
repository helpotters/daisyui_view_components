# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Layout
      module Indicator
        # Renders an Indicator component for placing elements on the corner of another element.
        #
        # Indicators are useful for badges, status indicators, notification counts, etc.
        # They can be positioned at various corners and edges of the main content.
        #
        # @example Status indicator
        #   <%= render DaisyuiViewComponents::Ui::Layout::Indicator::Component.new do |indicator| %>
        #     <% indicator.with_item(horizontal: :end, vertical: :top) do %>
        #       <span class="status status-success"></span>
        #     <% end %>
        #     <div class="bg-base-300 grid h-32 w-32 place-items-center">content</div>
        #   <% end %>
        #
        # @example Badge indicator on button
        #   <%= render DaisyuiViewComponents::Ui::Layout::Indicator::Component.new do |indicator| %>
        #     <% indicator.with_item(horizontal: :end, vertical: :top, css_classes: "badge badge-secondary") do %>
        #       12
        #     <% end %>
        #     <button class="btn">inbox</button>
        #   <% end %>
        #
        # @see https://daisyui.com/components/indicator/ DaisyUI Indicator Documentation
        class Component < ApplicationComponent
          renders_many :items, "IndicatorItem"

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the indicator container.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the indicator container.
          #
          # @return [String] The combined CSS classes
          # @api private
          def indicator_classes
            classes = ["indicator"]
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Individual indicator item component.
          class IndicatorItem < ApplicationComponent
          # @!attribute [r] horizontal
          #   @return [Symbol, String, nil] Horizontal alignment (:start, :center, :end, or nil for default end).
          #     Can also be a responsive class string like "sm:indicator-center".
          option :horizontal, default: proc { :end }, type: proc { |v|
            if v.is_a?(String)
              v
            elsif %i[start center end].include?(v)
              v
            else
              :end
            end
          }

          # @!attribute [r] vertical
          #   @return [Symbol, String, nil] Vertical alignment (:top, :middle, :bottom, or nil for default top).
          #     Can also be a responsive class string like "sm:indicator-middle".
          option :vertical, default: proc { :top }, type: proc { |v|
            if v.is_a?(String)
              v
            elsif %i[top middle bottom].include?(v)
              v
            else
              :top
            end
          }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the indicator item.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the indicator item.
          #
          # @return [String] The combined CSS classes
          # @api private
          def indicator_item_classes
            classes = ["indicator-item"]

            # Handle horizontal placement
            if horizontal.is_a?(String)
              # Responsive class string provided directly
              classes << horizontal
            elsif horizontal
              classes << "indicator-#{horizontal}"
            end

            # Handle vertical placement
            if vertical.is_a?(String)
              # Responsive class string provided directly
              classes << vertical
            elsif vertical
              classes << "indicator-#{vertical}"
            end

            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end
          end
        end
      end
    end
  end
end

