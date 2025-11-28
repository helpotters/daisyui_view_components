# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      module List
        # Renders a List component for displaying information in rows.
        #
        # List is a vertical layout to display information in rows. Each row
        # is a horizontal grid layout. By default, the second child of a list-row
        # will fill the remaining space.
        #
        # @example Basic list with rows
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::List::Component.new do |list| %>
        #     <% list.with_row do %>
        #       <div>Item 1</div>
        #       <div>Description</div>
        #     <% end %>
        #     <% list.with_row do %>
        #       <div>Item 2</div>
        #       <div>Description</div>
        #     <% end %>
        #   <% end %>
        #
        # @example List with header
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::List::Component.new(
        #     css_classes: "bg-base-100 rounded-box shadow-md"
        #   ) do |list| %>
        #     <li class="p-4 pb-2 text-xs opacity-60 tracking-wide">Header</li>
        #     <% list.with_row do %>
        #       <div>Item</div>
        #       <div>Description</div>
        #     <% end %>
        #   <% end %>
        #
        # @see https://daisyui.com/components/list/ DaisyUI List Documentation
        class Component < ApplicationComponent
          renders_many :rows, "ListRow"

          # @!attribute [r] tag
          #   @return [Symbol] HTML tag to use (:ul default or :ol).
          option :tag, default: proc { :ul }, type: proc { |v| %i[ul ol].include?(v) ? v : :ul }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the list container.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the list container.
          #
          # @return [String] The combined CSS classes
          # @api private
          def list_classes
            classes = ["list"]
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Individual list row component.
          class ListRow < ApplicationComponent
            # @!attribute [r] css_classes
            #   @return [String] Additional CSS classes for the list row.
            option :css_classes, default: proc { "" }

            private

            # Builds the CSS class string for the list row.
            #
            # @return [String] The combined CSS classes
            # @api private
            def list_row_classes
              classes = ["list-row"]
              classes << css_classes unless css_classes.empty?
              classes.compact.join(" ")
            end
          end
        end
      end
    end
  end
end

