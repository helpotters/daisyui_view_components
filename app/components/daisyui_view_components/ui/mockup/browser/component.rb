# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Mockup
      module Browser
        # Renders a Browser mockup component that shows a box that looks like a browser window.
        #
        # The browser mockup includes a toolbar section (typically for address bar) and a content area.
        # It's useful for displaying screenshots, demos, or previews in a browser-like container.
        #
        # @example Basic browser mockup
        #   <%= render DaisyuiViewComponents::Ui::Mockup::Browser::Component.new do |browser| %>
        #     <% browser.with_toolbar do %>
        #       <div class="input">https://daisyui.com</div>
        #     <% end %>
        #     <div class="grid place-content-center h-80">Hello!</div>
        #   <% end %>
        #
        # @example Browser mockup with border
        #   <%= render DaisyuiViewComponents::Ui::Mockup::Browser::Component.new(
        #     css_classes: "border-base-300 border w-full"
        #   ) do |browser| %>
        #     <% browser.with_toolbar do %>
        #       <div class="input">https://daisyui.com</div>
        #     <% end %>
        #     <div class="grid place-content-center border-t border-base-300 h-80">Hello!</div>
        #   <% end %>
        #
        # @see https://daisyui.com/components/mockup-browser/ DaisyUI Browser Mockup Documentation
        class Component < ApplicationComponent
          renders_one :toolbar

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the browser mockup container.
          option :css_classes, default: proc { "" }

          # @!attribute [r] toolbar_classes
          #   @return [String] Additional CSS classes for the toolbar section.
          option :toolbar_classes, default: proc { "" }

          private

          # Builds the CSS class string for the browser mockup container.
          #
          # @return [String] The combined CSS classes
          # @api private
          def browser_classes
            classes = ["mockup-browser"]
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the CSS class string for the toolbar.
          #
          # @return [String] The combined CSS classes
          # @api private
          def toolbar_classes_string
            classes = ["mockup-browser-toolbar"]
            classes << toolbar_classes unless toolbar_classes.empty?
            classes.compact.join(" ")
          end
        end
      end
    end
  end
end

