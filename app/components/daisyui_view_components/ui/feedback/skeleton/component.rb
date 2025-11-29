# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Feedback
      # Skeleton component module for showing loading states.
      #
      # Skeleton is a component that can be used to show a loading state of a component.
      # It displays a placeholder with a loading animation.
      module Skeleton
        # Renders a Skeleton component for displaying loading placeholders.
        #
        # The skeleton supports text animation mode and can be styled with custom CSS classes
        # for sizing and shape (e.g., rounded-full for circles, h-32 w-32 for rectangles).
        #
        # @example Basic skeleton
        #   <%= render DaisyuiViewComponents::Ui::Feedback::Skeleton::Component.new(
        #     css_classes: "h-32 w-32"
        #   ) %>
        #
        # @example Circle skeleton
        #   <%= render DaisyuiViewComponents::Ui::Feedback::Skeleton::Component.new(
        #     css_classes: "h-16 w-16 rounded-full"
        #   ) %>
        #
        # @example Skeleton with text animation
        #   <%= render DaisyuiViewComponents::Ui::Feedback::Skeleton::Component.new(
        #     text: true
        #   ) do %>
        #     AI is thinking harder...
        #   <% end %>
        #
        # @example Skeleton with custom styling
        #   <%= render DaisyuiViewComponents::Ui::Feedback::Skeleton::Component.new(
        #     css_classes: "h-4 w-20"
        #   ) %>
        #
        # @see https://daisyui.com/components/skeleton/ DaisyUI Skeleton Documentation
        class Component < ApplicationComponent
          # @!attribute [r] text
          #   @return [Boolean] If true, uses skeleton-text modifier to animate text color
          #     instead of background color. Useful for text content.
          option :text, default: proc { false }

          # @!attribute [r] tag
          #   @return [Symbol] The HTML tag to use for the skeleton element.
          #     Valid values: :div, :span. Defaults to :div.
          option :tag, default: proc { :div }, type: proc { |v|
            %i[div span].include?(v) ? v : :div
          }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the skeleton element.
          #     Commonly used for sizing (h-32 w-32), shape (rounded-full), etc.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the skeleton element.
          #
          # @return [String] The combined CSS classes
          # @api private
          def skeleton_classes
            classes = ["skeleton"]
            classes << "skeleton-text" if text
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end
        end
      end
    end
  end
end

