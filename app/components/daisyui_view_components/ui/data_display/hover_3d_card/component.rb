# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      module Hover3dCard
        # Renders a hover 3D card component that adds a 3D hover effect to its content.
        #
        # When hovering over the component, it tilts and rotates based on mouse position,
        # creating an interactive 3D effect. The component uses 8 hover zones to detect
        # mouse movement and apply rotation.
        #
        # @example Basic 3D image hover effect
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Hover3dCard::Component.new do %>
        #     <figure class="max-w-100 rounded-2xl">
        #       <img src="image.jpg" alt="3D card" />
        #     </figure>
        #   <% end %>
        #
        # @example 3D card as a link
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Hover3dCard::Component.new(
        #     href: "/card-details"
        #   ) do %>
        #     <div class="card w-96 bg-black text-white">
        #       <div class="card-body">
        #         <h2 class="card-title">BANK OF LATVERIA</h2>
        #       </div>
        #     </div>
        #   <% end %>
        #
        # @note Only use non-interactive content inside the hover-3d wrapper.
        #   If you want to make the entire card clickable, use the href option
        #   instead of putting interactive elements like buttons or links inside.
        #
        # @see https://daisyui.com/components/hover-3d/ DaisyUI Hover 3D Card Documentation
        class Component < ApplicationComponent
          # @!attribute [r] href
          #   @return [String, nil] URL for making the entire card a link.
          #     When provided, renders an `<a>` tag instead of a `<div>`.
          option :href, default: proc { nil }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the hover-3d wrapper.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the hover-3d wrapper.
          #
          # @return [String] The combined CSS classes
          # @api private
          def hover_3d_classes
            classes = ["hover-3d"]
            classes << "cursor-pointer" if href.present?
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # The HTML tag to use (a or div).
          #
          # @return [Symbol] :a if href present, :div otherwise
          # @api private
          def wrapper_tag
            href.present? ? :a : :div
          end

          # Builds the HTML attributes for the wrapper.
          #
          # @return [Hash] The HTML attributes
          # @api private
          def wrapper_attributes
            attrs = { class: hover_3d_classes }
            attrs[:href] = href if href.present?
            attrs
          end
        end
      end
    end
  end
end

