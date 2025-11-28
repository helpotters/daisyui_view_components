# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Layout
      module Mask
        # Renders a Mask component that crops the content of the element to common shapes.
        #
        # Mask applies CSS mask-image to create various geometric shapes like circles,
        # squares, hearts, stars, triangles, etc.
        #
        # @example Basic circle mask
        #   <%= render DaisyuiViewComponents::Ui::Layout::Mask::Component.new(style: :circle) do %>
        #     <img src="image.jpg" alt="Masked image" />
        #   <% end %>
        #
        # @example Heart mask on image
        #   <%= render DaisyuiViewComponents::Ui::Layout::Mask::Component.new(style: :heart) do %>
        #     <img src="image.jpg" alt="Heart shaped" />
        #   <% end %>
        #
        # @example Half mask
        #   <%= render DaisyuiViewComponents::Ui::Layout::Mask::Component.new(
        #     style: :circle,
        #     half: 1
        #   ) do %>
        #     <img src="image.jpg" alt="Half circle" />
        #   <% end %>
        #
        # @see https://daisyui.com/components/mask/ DaisyUI Mask Documentation
        class Component < ApplicationComponent
          # @!attribute [r] style
          #   @return [Symbol, nil] The mask shape style.
          #     Valid values: :squircle, :heart, :hexagon, :hexagon_2, :decagon, :pentagon,
          #     :diamond, :square, :circle, :star, :star_2, :triangle, :triangle_2,
          #     :triangle_3, :triangle_4
          option :style, default: proc { nil }, type: proc { |v|
            %i[squircle heart hexagon hexagon_2 decagon pentagon diamond square circle star star_2 triangle triangle_2 triangle_3 triangle_4].include?(v) ? v : nil
          }

          # @!attribute [r] half
          #   @return [Integer, nil] The half mask modifier (1 or 2).
          #     When 1, crops only the first half of mask.
          #     When 2, crops only the second half of mask.
          option :half, default: proc { nil }, type: proc { |v|
            [1, 2].include?(v) ? v : nil
          }

          # @!attribute [r] tag
          #   @return [Symbol] HTML tag to use (:div default, or :img, :figure, etc.).
          option :tag, default: proc { :div }, type: proc { |v| v.is_a?(Symbol) ? v : :div }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the mask element.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the mask element.
          #
          # @return [String] The combined CSS classes
          # @api private
          def mask_classes
            classes = ["mask"]
            classes << "mask-#{style.to_s.gsub('_', '-')}" if style
            classes << "mask-half-#{half}" if half
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end
        end
      end
    end
  end
end

