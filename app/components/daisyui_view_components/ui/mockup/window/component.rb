# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Mockup
      module Window
        # Renders a Window mockup component that shows a box that looks like an operating system window.
        #
        # The window mockup is useful for displaying content in a window-like container,
        # similar to an OS window frame. It can be styled with borders and background colors.
        #
        # @example Basic window mockup
        #   <%= render DaisyuiViewComponents::Ui::Mockup::Window::Component.new do %>
        #     <div class="grid place-content-center h-80">Hello!</div>
        #   <% end %>
        #
        # @example Window mockup with border
        #   <%= render DaisyuiViewComponents::Ui::Mockup::Window::Component.new(
        #     css_classes: "border border-base-300 w-full"
        #   ) do %>
        #     <div class="grid place-content-center border-t border-base-300 h-80">Hello!</div>
        #   <% end %>
        #
        # @example Window mockup with background color
        #   <%= render DaisyuiViewComponents::Ui::Mockup::Window::Component.new(
        #     css_classes: "bg-base-100 border border-base-300"
        #   ) do %>
        #     <div class="grid place-content-center h-80">Hello!</div>
        #   <% end %>
        #
        # @see https://daisyui.com/components/mockup-window/ DaisyUI Window Mockup Documentation
        class Component < ApplicationComponent
          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the window mockup container.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the window mockup container.
          #
          # @return [String] The combined CSS classes
          # @api private
          def window_classes
            classes = ["mockup-window"]
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end
        end
      end
    end
  end
end

