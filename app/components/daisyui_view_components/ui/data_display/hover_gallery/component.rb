# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      module HoverGallery
        # Renders a hover gallery component for displaying multiple images.
        #
        # The first image is visible by default. When hovering horizontally,
        # other images show up. Useful for product cards, portfolios, or image galleries.
        # Can include up to 10 images.
        #
        # @example Basic hover gallery with images array
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::HoverGallery::Component.new(
        #     images: [
        #       { src: "image1.jpg", alt: "Image 1" },
        #       { src: "image2.jpg", alt: "Image 2" },
        #       { src: "image3.jpg", alt: "Image 3" }
        #     ]
        #   ) %>
        #
        # @example Hover gallery with slots
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::HoverGallery::Component.new do |gallery| %>
        #     <img src="image1.jpg" alt="Image 1" />
        #     <img src="image2.jpg" alt="Image 2" />
        #     <img src="image3.jpg" alt="Image 3" />
        #   <% end %>
        #
        # @example Hover gallery in a card
        #   <div class="card">
        #     <%= render DaisyuiViewComponents::Ui::DataDisplay::HoverGallery::Component.new(
        #       images: [...],
        #       tag: :figure
        #     ) %>
        #     <div class="card-body">...</div>
        #   </div>
        #
        # @see https://daisyui.com/components/hover-gallery/ DaisyUI Hover Gallery Documentation
        class Component < ApplicationComponent
          # Slots for individual images
          renders_many :images, lambda { |src:, alt: "", **options|
            GalleryImage.new(src: src, alt: alt, **options)
          }

          # @!attribute [r] images_data
          #   @return [Array<Hash>] Array of image hashes with :src and :alt keys.
          #     Alternative to using slots.
          option :images_data, default: proc { [] }

          # @!attribute [r] tag
          #   @return [Symbol] HTML tag to use (:figure or :div).
          option :tag, default: proc { :figure }, type: proc { |v|
            %i[figure div].include?(v) ? v : :figure
          }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the hover-gallery container.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the hover-gallery container.
          #
          # @return [String] The combined CSS classes
          # @api private
          def hover_gallery_classes
            classes = ["hover-gallery"]
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Normalizes images data to a consistent format.
          #
          # @return [Array<Hash>] Array of hashes with :src and :alt
          # @api private
          def normalized_images
            images_data.map do |img|
              case img
              when String
                { src: img, alt: "" }
              when Hash
                { src: img[:src] || img["src"] || "", alt: img[:alt] || img["alt"] || "" }
              else
                { src: img.to_s, alt: "" }
              end
            end
          end

          # Whether to use images_data or slots.
          #
          # @return [Boolean]
          # @api private
          def use_images_data?
            images_data.present? && images.empty?
          end
        end

        # Individual gallery image component.
        class GalleryImage < ApplicationComponent
          # @!attribute [r] src
          #   @return [String] Image source URL.
          option :src, default: proc { "" }

          # @!attribute [r] alt
          #   @return [String] Image alt text.
          option :alt, default: proc { "" }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the image.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the image.
          #
          # @return [String] The combined CSS classes
          # @api private
          def image_classes
            classes = []
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end
        end
      end
    end
  end
end

