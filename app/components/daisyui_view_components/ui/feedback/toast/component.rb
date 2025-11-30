# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Feedback
      # Toast component module for displaying stacked notifications.
      #
      # Toast is a wrapper component that positions elements (typically alerts)
      # on the corner of the page. It supports various horizontal and vertical
      # placement options.
      module Toast
        # Renders a Toast component for displaying stacked notifications.
        #
        # Toast is a container that positions its content on the corner of the page.
        # It's commonly used with Alert components to display notifications.
        # The default position is bottom-right (toast-end toast-bottom).
        #
        # @example Basic toast with alert
        #   <%= render DaisyuiViewComponents::Ui::Feedback::Toast::Component.new do |toast| %>
        #     <%= render DaisyuiViewComponents::Ui::Feedback::Alert::Component.new(
        #       message: "New message arrived."
        #     ) %>
        #   <% end %>
        #
        # @example Toast positioned top-left
        #   <%= render DaisyuiViewComponents::Ui::Feedback::Toast::Component.new(
        #     horizontal_placement: :start,
        #     vertical_placement: :top
        #   ) do |toast| %>
        #     <%= render DaisyuiViewComponents::Ui::Feedback::Alert::Component.new(
        #       message: "New mail arrived."
        #     ) %>
        #   <% end %>
        #
        # @example Toast with multiple alerts
        #   <%= render DaisyuiViewComponents::Ui::Feedback::Toast::Component.new do |toast| %>
        #     <%= render DaisyuiViewComponents::Ui::Feedback::Alert::Component.new(
        #       message: "New mail arrived.",
        #       color: :info
        #     ) %>
        #     <%= render DaisyuiViewComponents::Ui::Feedback::Alert::Component.new(
        #       message: "Message sent successfully.",
        #       color: :success
        #     ) %>
        #   <% end %>
        #
        # @see https://daisyui.com/components/toast/ DaisyUI Toast Documentation
        class Component < ApplicationComponent
          # @!attribute [r] horizontal_placement
          #   @return [Symbol, nil] Horizontal alignment of the toast.
          #     Valid values: :start (left), :center, :end (right, default).
          #     When nil, uses the default (:end).
          option :horizontal_placement, default: proc { nil }, type: proc { |v|
            %i[start center end].include?(v) ? v : nil
          }

          # @!attribute [r] vertical_placement
          #   @return [Symbol, nil] Vertical alignment of the toast.
          #     Valid values: :top, :middle, :bottom (default).
          #     When nil, uses the default (:bottom).
          option :vertical_placement, default: proc { nil }, type: proc { |v|
            %i[top middle bottom].include?(v) ? v : nil
          }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the toast container.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the toast container.
          #
          # @return [String] The combined CSS classes
          # @api private
          def toast_classes
            classes = ["toast"]
            classes << "toast-#{horizontal_placement}" if horizontal_placement && horizontal_placement != :end
            classes << "toast-#{vertical_placement}" if vertical_placement && vertical_placement != :bottom
            # Add default classes if not specified
            classes << "toast-end" if horizontal_placement.nil?
            classes << "toast-bottom" if vertical_placement.nil?
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end
        end
      end
    end
  end
end

