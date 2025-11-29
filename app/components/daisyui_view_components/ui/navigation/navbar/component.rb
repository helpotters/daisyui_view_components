# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Navigation
      module Navbar
        # Renders a Navbar component for displaying a navigation bar on the top of the page.
        #
        # The navbar supports three main sections: start (left), center (middle), and end (right).
        # Each section can contain any content, typically including titles, links, buttons, or icons.
        #
        # @example Basic navbar with title only
        #   <%= render DaisyuiViewComponents::Ui::Navigation::Navbar::Component.new do |navbar| %>
        #     <% navbar.with_start do %>
        #       <a class="btn btn-ghost text-xl">daisyUI</a>
        #     <% end %>
        #   <% end %>
        #
        # @example Navbar with title and icon
        #   <%= render DaisyuiViewComponents::Ui::Navigation::Navbar::Component.new do |navbar| %>
        #     <% navbar.with_start do %>
        #       <a class="btn btn-ghost text-xl">daisyUI</a>
        #     <% end %>
        #     <% navbar.with_end_section do %>
        #       <button class="btn btn-square btn-ghost">
        #         <svg>...</svg>
        #       </button>
        #     <% end %>
        #   <% end %>
        #
        # @example Navbar with start, center, and end sections
        #   <%= render DaisyuiViewComponents::Ui::Navigation::Navbar::Component.new do |navbar| %>
        #     <% navbar.with_start do %>
        #       <a class="btn btn-ghost text-xl">daisyUI</a>
        #     <% end %>
        #     <% navbar.with_center do %>
        #       <ul class="menu menu-horizontal px-1">
        #         <li><a>Item 1</a></li>
        #         <li><a>Item 2</a></li>
        #       </ul>
        #     <% end %>
        #     <% navbar.with_end_section do %>
        #       <a class="btn">Button</a>
        #     <% end %>
        #   <% end %>
        #
        # @see https://daisyui.com/components/navbar/ DaisyUI Navbar Documentation
        class Component < ApplicationComponent
          renders_one :start
          renders_one :center
          renders_one :end_section

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the navbar container.
          option :css_classes, default: proc { "" }

          # @!attribute [r] start_classes
          #   @return [String] Additional CSS classes for the navbar-start section.
          option :start_classes, default: proc { "" }

          # @!attribute [r] center_classes
          #   @return [String] Additional CSS classes for the navbar-center section.
          option :center_classes, default: proc { "" }

          # @!attribute [r] end_classes
          #   @return [String] Additional CSS classes for the navbar-end section.
          option :end_classes, default: proc { "" }

          private

          # Builds the CSS class string for the navbar container.
          #
          # @return [String] The combined CSS classes
          # @api private
          def navbar_classes
            classes = ["navbar"]
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the CSS class string for the navbar-start section.
          #
          # @return [String] The combined CSS classes
          # @api private
          def start_classes_string
            classes = ["navbar-start"]
            classes << start_classes unless start_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the CSS class string for the navbar-center section.
          #
          # @return [String] The combined CSS classes
          # @api private
          def center_classes_string
            classes = ["navbar-center"]
            classes << center_classes unless center_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the CSS class string for the navbar-end section.
          #
          # @return [String] The combined CSS classes
          # @api private
          def end_classes_string
            classes = ["navbar-end"]
            classes << end_classes unless end_classes.empty?
            classes.compact.join(" ")
          end
        end
      end
    end
  end
end

