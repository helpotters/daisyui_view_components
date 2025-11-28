# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      module Kbd
        # Renders a Kbd component for displaying keyboard shortcuts.
        #
        # Used to show keyboard keys or shortcut combinations in a styled format.
        #
        # @example Basic keyboard key
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Kbd::Component.new do %>
        #     K
        #   <% end %>
        #
        # @example Small keyboard key
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Kbd::Component.new(size: :sm) do %>
        #     F
        #   <% end %>
        #
        # @example Key combination
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Kbd::Component.new do %>ctrl<% end %>
        #   +
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Kbd::Component.new do %>shift<% end %>
        #   +
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Kbd::Component.new do %>del<% end %>
        #
        # @see https://daisyui.com/components/kbd/ DaisyUI Kbd Documentation
        class Component < ApplicationComponent
          # @!attribute [r] size
          #   @return [Symbol] Size of the keyboard key.
          #     Valid values: :xs, :sm, :md (default), :lg, :xl
          option :size, default: proc { :md }, type: proc { |v|
            %i[xs sm md lg xl].include?(v) ? v : :md
          }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the kbd element.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the kbd element.
          #
          # @return [String] The combined CSS classes
          # @api private
          def kbd_classes
            classes = ["kbd"]
            classes << "kbd-#{size}" if size
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end
        end
      end
    end
  end
end

