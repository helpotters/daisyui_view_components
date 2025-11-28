# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Actions
      module Dropdown
        # Renders a dropdown component that opens a menu or content when clicked.
        #
        # Supports multiple implementation methods:
        # - details/summary (default, most compatible)
        # - CSS focus (for div-based dropdowns)
        #
        # @example Basic dropdown with menu
        #   <%= render DaisyuiViewComponents::Ui::Actions::Dropdown::Component.new(
        #     button_text: "Click me"
        #   ) do |dropdown| %>
        #     <% dropdown.with_dropdown_content do %>
        #       <ul class="menu dropdown-content bg-base-100 rounded-box z-1 w-52 p-2 shadow">
        #         <li><a>Item 1</a></li>
        #         <li><a>Item 2</a></li>
        #       </ul>
        #     <% end %>
        #   <% end %>
        #
        # @example Dropdown aligned to end
        #   <%= render DaisyuiViewComponents::Ui::Actions::Dropdown::Component.new(
        #     button_text: "Options",
        #     align: :end
        #   ) do |dropdown| %>
        #     ...
        #   <% end %>
        #
        # @example Dropdown that opens on hover
        #   <%= render DaisyuiViewComponents::Ui::Actions::Dropdown::Component.new(
        #     button_text: "Hover me",
        #     hover: true
        #   ) do |dropdown| %>
        #     ...
        #   <% end %>
        #
        # @see https://daisyui.com/components/dropdown/ DaisyUI Dropdown Documentation
        class Component < ApplicationComponent
          # Slot for custom trigger/button content
          renders_one :trigger

          # Slot for dropdown content
          renders_one :dropdown_content

          # @!attribute [r] button_text
          #   @return [String, nil] Text for the dropdown button.
          option :button_text, default: proc { nil }

          # @!attribute [r] method
          #   @return [Symbol] The implementation method.
          #     :details (default) uses details/summary elements
          #     :focus uses CSS focus with div/tabindex
          option :method, default: proc { :details }, type: proc { |v|
            %i[details focus].include?(v) ? v : :details
          }

          # @!attribute [r] align
          #   @return [Symbol, nil] Horizontal alignment.
          #     :start (default), :center, :end
          option :align, default: proc { nil }, type: proc { |v|
            %i[start center end].include?(v) ? v : nil
          }

          # @!attribute [r] position
          #   @return [Symbol, nil] Position where dropdown opens.
          #     :top, :bottom (default), :left, :right
          option :position, default: proc { nil }, type: proc { |v|
            %i[top bottom left right].include?(v) ? v : nil
          }

          # @!attribute [r] hover
          #   @return [Boolean] Whether dropdown opens on hover.
          option :hover, default: proc { false }

          # @!attribute [r] open
          #   @return [Boolean] Force dropdown to be open.
          option :open, default: proc { false }

          # @!attribute [r] close
          #   @return [Boolean] Force dropdown to be closed.
          option :close, default: proc { false }

          # @!attribute [r] button_class
          #   @return [String] CSS classes for the button.
          option :button_class, default: proc { "btn m-1" }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the dropdown container.
          option :css_classes, default: proc { "" }

          # @!attribute [r] content_classes
          #   @return [String] Additional CSS classes for the dropdown content.
          option :content_classes, default: proc { "" }

          private

          # Builds the CSS class string for the dropdown container.
          #
          # @return [String] The combined CSS classes
          # @api private
          def dropdown_classes
            classes = ["dropdown"]
            classes << "dropdown-#{align}" if align && align != :start
            classes << "dropdown-#{position}" if position && position != :bottom
            classes << "dropdown-hover" if hover
            classes << "dropdown-open" if open
            classes << "dropdown-close" if close
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the CSS class string for the dropdown content wrapper.
          #
          # @return [String] The combined CSS classes
          # @api private
          def dropdown_content_classes
            classes = ["dropdown-content"]
            classes << content_classes unless content_classes.empty?
            classes.compact.join(" ")
          end

          # Whether to use details/summary method
          #
          # @return [Boolean]
          # @api private
          def details_method?
            method == :details
          end

          # Whether to use CSS focus method
          #
          # @return [Boolean]
          # @api private
          def focus_method?
            method == :focus
          end

          # Whether we have a button or custom trigger
          #
          # @return [Boolean]
          # @api private
          def has_trigger?
            trigger? || button_text.present?
          end
        end
      end
    end
  end
end

