# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Actions
      # Swap component module for toggling visibility of two elements.
      #
      # Swap allows you to toggle the visibility of two elements using a checkbox
      # or a class name. It supports rotate and flip effects.
      module Swap
        # Renders a Swap component for toggling between two elements.
        #
        # The swap component supports checkbox-based toggling or class-based activation.
        # It can include rotate or flip effects for smooth transitions.
        #
        # @example Basic swap with checkbox
        #   <%= render DaisyuiViewComponents::Ui::Actions::Swap::Component.new do |swap| %>
        #     <%= tag.input(type: "checkbox") %>
        #     <% swap.with_on { "ON" } %>
        #     <% swap.with_off { "OFF" } %>
        #   <% end %>
        #
        # @example Swap with active class (no checkbox)
        #   <%= render DaisyuiViewComponents::Ui::Actions::Swap::Component.new(active: true) do |swap| %>
        #     <% swap.with_on { "🥳" } %>
        #     <% swap.with_off { "😭" } %>
        #   <% end %>
        #
        # @example Swap with rotate effect
        #   <%= render DaisyuiViewComponents::Ui::Actions::Swap::Component.new(
        #     effect: :rotate
        #   ) do |swap| %>
        #     <%= tag.input(type: "checkbox") %>
        #     <% swap.with_on { "Icon 1" } %>
        #     <% swap.with_off { "Icon 2" } %>
        #   <% end %>
        #
        # @example Swap with flip effect
        #   <%= render DaisyuiViewComponents::Ui::Actions::Swap::Component.new(
        #     effect: :flip
        #   ) do |swap| %>
        #     <%= tag.input(type: "checkbox") %>
        #     <% swap.with_on { "😈" } %>
        #     <% swap.with_off { "😇" } %>
        #   <% end %>
        #
        # @see https://daisyui.com/components/swap/ DaisyUI Swap Documentation
        class Component < ApplicationComponent
          # Slot for the element shown when swap is active/checked
          renders_one :on

          # Slot for the element shown when swap is inactive/unchecked
          renders_one :off

          # Slot for the element shown when checkbox is indeterminate
          renders_one :indeterminate

          # @!attribute [r] active
          #   @return [Boolean] If true, adds swap-active class to activate swap without checkbox.
          option :active, default: proc { false }

          # @!attribute [r] effect
          #   @return [Symbol, nil] The animation effect for the swap.
          #     Valid values: :rotate, :flip. When nil, no effect is applied.
          option :effect, default: proc { nil }, type: proc { |v|
            %i[rotate flip].include?(v) ? v : nil
          }

          # @!attribute [r] use_checkbox
          #   @return [Boolean] If true, includes a checkbox input. Defaults to true unless active is true.
          option :use_checkbox, default: proc { true }

          # @!attribute [r] checkbox_checked
          #   @return [Boolean] Whether the checkbox is checked by default.
          option :checkbox_checked, default: proc { false }

          # @!attribute [r] checkbox_name
          #   @return [String, nil] The name attribute for the checkbox.
          option :checkbox_name, default: proc { nil }

          # @!attribute [r] checkbox_id
          #   @return [String, nil] The id attribute for the checkbox.
          option :checkbox_id, default: proc { nil }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the swap label element.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the swap label element.
          #
          # @return [String] The combined CSS classes
          # @api private
          def swap_classes
            classes = ["swap"]
            classes << "swap-active" if active
            classes << "swap-#{effect}" if effect
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Whether to render the checkbox input.
          #
          # @return [Boolean]
          # @api private
          def render_checkbox?
            use_checkbox && !active
          end
        end
      end
    end
  end
end

