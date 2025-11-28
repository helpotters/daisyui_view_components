# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      # Diff component module for side-by-side comparison.
      #
      # Diff component shows a side-by-side comparison of two items with
      # a draggable resizer control to reveal/hide portions of each item.
      module Diff
        # Renders a diff component for comparing two items.
        #
        # The diff uses a resizer control that can be dragged to reveal
        # more or less of each item. It's commonly used for before/after
        # image comparisons.
        #
        # @example Basic image comparison
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Diff::Component.new(
        #     image_1_src: "/images/photo.jpg",
        #     image_2_src: "/images/photo-blur.jpg",
        #     alt: "Photo comparison"
        #   ) %>
        #
        # @example With custom aspect ratio
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Diff::Component.new(
        #     image_1_src: "/before.jpg",
        #     image_2_src: "/after.jpg",
        #     alt: "Before and after",
        #     aspect_ratio: "aspect-4/3"
        #   ) %>
        #
        # @example With custom content using slots
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Diff::Component.new do |diff| %>
        #     <% diff.with_item_1 do %>
        #       <div class="bg-primary text-primary-content grid place-content-center text-9xl font-black">
        #         BEFORE
        #       </div>
        #     <% end %>
        #     <% diff.with_item_2 do %>
        #       <div class="bg-base-200 grid place-content-center text-9xl font-black">
        #         AFTER
        #       </div>
        #     <% end %>
        #   <% end %>
        #
        # @see https://daisyui.com/components/diff/ DaisyUI Diff Documentation
        class Component < ApplicationComponent
          # Slot for custom first item content
          renders_one :item_1

          # Slot for custom second item content
          renders_one :item_2

          # @!attribute [r] image_1_src
          #   @return [String, nil] The source URL for the first image.
          option :image_1_src, default: proc { nil }

          # @!attribute [r] image_2_src
          #   @return [String, nil] The source URL for the second image.
          option :image_2_src, default: proc { nil }

          # @!attribute [r] alt
          #   @return [String] The alt text for images (used for both images).
          option :alt, default: proc { "Comparison" }

          # @!attribute [r] alt_1
          #   @return [String, nil] Alt text for the first image (overrides alt).
          option :alt_1, default: proc { nil }

          # @!attribute [r] alt_2
          #   @return [String, nil] Alt text for the second image (overrides alt).
          option :alt_2, default: proc { nil }

          # @!attribute [r] aspect_ratio
          #   @return [String] The aspect ratio class for the diff container.
          #     Examples: "aspect-16/9", "aspect-4/3", "aspect-square"
          option :aspect_ratio, default: proc { "aspect-16/9" }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the diff container.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the diff container.
          #
          # @return [String] The combined CSS classes
          # @api private
          def diff_classes
            classes = ["diff"]
            classes << aspect_ratio if aspect_ratio.present?
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Returns the alt text for the first image.
          #
          # @return [String] The alt text
          # @api private
          def computed_alt_1
            alt_1 || alt
          end

          # Returns the alt text for the second image.
          #
          # @return [String] The alt text
          # @api private
          def computed_alt_2
            alt_2 || alt
          end

          # Determines if the first item should render an image.
          #
          # @return [Boolean] true if image_1_src is present and no slot
          # @api private
          def render_image_1?
            !item_1? && image_1_src.present?
          end

          # Determines if the second item should render an image.
          #
          # @return [Boolean] true if image_2_src is present and no slot
          # @api private
          def render_image_2?
            !item_2? && image_2_src.present?
          end

          # Determines if item 1 has content to render.
          #
          # @return [Boolean] true if slot or image is available
          # @api private
          def has_item_1?
            item_1? || image_1_src.present?
          end

          # Determines if item 2 has content to render.
          #
          # @return [Boolean] true if slot or image is available
          # @api private
          def has_item_2?
            item_2? || image_2_src.present?
          end
        end
      end
    end
  end
end

