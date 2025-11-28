# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Layout
      module Join
        # Renders a Join component for grouping multiple items.
        #
        # Join applies border radius to the first and last item. It can be used
        # to create a horizontal or vertical list of items (buttons, inputs, etc.).
        #
        # @example Basic horizontal join with buttons
        #   <%= render DaisyuiViewComponents::Ui::Layout::Join::Component.new do %>
        #     <button class="btn join-item">Button</button>
        #     <button class="btn join-item">Button</button>
        #     <button class="btn join-item">Button</button>
        #   <% end %>
        #
        # @example Vertical join
        #   <%= render DaisyuiViewComponents::Ui::Layout::Join::Component.new(direction: :vertical) do %>
        #     <button class="btn join-item">Button</button>
        #     <button class="btn join-item">Button</button>
        #   <% end %>
        #
        # @example Responsive join (vertical on small, horizontal on large)
        #   <%= render DaisyuiViewComponents::Ui::Layout::Join::Component.new(
        #     responsive_direction: "join-vertical lg:join-horizontal"
        #   ) do %>
        #     <button class="btn join-item">Button</button>
        #     <button class="btn join-item">Button</button>
        #   <% end %>
        #
        # @see https://daisyui.com/components/join/ DaisyUI Join Documentation
        class Component < ApplicationComponent
          # @!attribute [r] direction
          #   @return [Symbol, nil] Direction of the join (:horizontal, :vertical, or nil for default horizontal).
          #     If nil and responsive_direction is not set, defaults to horizontal.
          option :direction, default: proc { nil }, type: proc { |v|
            %i[horizontal vertical].include?(v) ? v : nil
          }

          # @!attribute [r] responsive_direction
          #   @return [String, nil] Responsive direction classes (e.g., "join-vertical lg:join-horizontal").
          #     When provided, overrides the direction option.
          option :responsive_direction, default: proc { nil }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the join container.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the join container.
          #
          # @return [String] The combined CSS classes
          # @api private
          def join_classes
            classes = ["join"]

            if responsive_direction.present?
              # Use responsive direction classes directly
              classes << responsive_direction.split(" ")
            elsif direction
              classes << "join-#{direction}"
            end
            # If neither is set, default is horizontal (no class needed)

            classes << css_classes unless css_classes.empty?
            classes.flatten.compact.join(" ")
          end
        end
      end
    end
  end
end

