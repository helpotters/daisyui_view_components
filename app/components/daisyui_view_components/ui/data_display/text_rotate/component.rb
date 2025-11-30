# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      # Text Rotate component module for displaying rotating text.
      #
      # Text Rotate can show up to 6 lines of text, one at a time, with an
      # infinite loop animation. Duration is 10 seconds by default. The animation
      # will pause on hover.
      module TextRotate
        # Renders a Text Rotate component for displaying rotating text.
        #
        # Text Rotate displays multiple text items in a rotating animation.
        # Supports up to 6 items, custom duration, and styling options.
        #
        # @example Basic text rotate
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::TextRotate::Component.new do |text_rotate| %>
        #     <% text_rotate.with_item { "ONE" } %>
        #     <% text_rotate.with_item { "TWO" } %>
        #     <% text_rotate.with_item { "THREE" } %>
        #   <% end %>
        #
        # @example With custom duration
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::TextRotate::Component.new(duration: 6000) do |text_rotate| %>
        #     <% text_rotate.with_item { "BLAZING" } %>
        #     <% text_rotate.with_item { "FAST" } %>
        #   <% end %>
        #
        # @example With custom styling
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::TextRotate::Component.new(
        #     css_classes: "text-7xl justify-items-center"
        #   ) do |text_rotate| %>
        #     <% text_rotate.with_item { "DESIGN" } %>
        #     <% text_rotate.with_item { "DEVELOP" } %>
        #     <% text_rotate.with_item { "DEPLOY" } %>
        #   <% end %>
        #
        # @see https://daisyui.com/components/text-rotate/ DaisyUI Text Rotate Documentation
        class Component < ApplicationComponent
          # Slot for text items (up to 6 items)
          renders_many :items

          # @!attribute [r] duration
          #   @return [Integer, nil] Animation duration in milliseconds.
          #     Defaults to 10000 (10 seconds) when nil.
          #     Example: 6000 for 6 seconds.
          option :duration, default: proc { nil }, type: proc { |v|
            v.is_a?(Integer) && v > 0 ? v : nil
          }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes to apply to the text-rotate wrapper.
          #     Common classes: text-7xl, justify-items-center, leading-[2]
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the text-rotate wrapper.
          #
          # @return [String] The combined CSS classes
          # @api private
          def text_rotate_classes
            classes = ["text-rotate"]
            classes << "duration-#{duration}" if duration
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end
        end
      end
    end
  end
end

