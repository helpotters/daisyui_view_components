# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Mockup
      module Phone
        # Renders a Phone mockup component that shows a mockup of an iPhone.
        #
        # The phone mockup includes a camera section and a display area for content.
        # It's useful for displaying mobile app screenshots, demos, or previews in a phone-like container.
        #
        # @example Basic phone mockup
        #   <%= render DaisyuiViewComponents::Ui::Mockup::Phone::Component.new do |phone| %>
        #     <% phone.with_display do %>
        #       <div class="text-white grid place-content-center bg-neutral-900 h-full">
        #         It's Glowtime.
        #       </div>
        #     <% end %>
        #   <% end %>
        #
        # @example Phone mockup with image
        #   <%= render DaisyuiViewComponents::Ui::Mockup::Phone::Component.new(
        #     css_classes: "border-[#ff8938]"
        #   ) do |phone| %>
        #     <% phone.with_display do %>
        #       <img alt="wallpaper" src="https://img.daisyui.com/images/stock/453966.webp" />
        #     <% end %>
        #   <% end %>
        #
        # @see https://daisyui.com/components/mockup-phone/ DaisyUI Phone Mockup Documentation
        class Component < ApplicationComponent
          renders_one :camera
          renders_one :display

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the phone mockup container.
          option :css_classes, default: proc { "" }

          # @!attribute [r] camera_classes
          #   @return [String] Additional CSS classes for the camera section.
          option :camera_classes, default: proc { "" }

          # @!attribute [r] display_classes
          #   @return [String] Additional CSS classes for the display section.
          option :display_classes, default: proc { "" }

          private

          # Builds the CSS class string for the phone mockup container.
          #
          # @return [String] The combined CSS classes
          # @api private
          def phone_classes
            classes = ["mockup-phone"]
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the CSS class string for the camera section.
          #
          # @return [String] The combined CSS classes
          # @api private
          def camera_classes_string
            classes = ["mockup-phone-camera"]
            classes << camera_classes unless camera_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the CSS class string for the display section.
          #
          # @return [String] The combined CSS classes
          # @api private
          def display_classes_string
            classes = ["mockup-phone-display"]
            classes << display_classes unless display_classes.empty?
            classes.compact.join(" ")
          end
        end
      end
    end
  end
end

