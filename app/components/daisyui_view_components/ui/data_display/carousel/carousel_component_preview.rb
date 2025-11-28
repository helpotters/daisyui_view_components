# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      module Carousel
        class CarouselComponentPreview < ViewComponent::Preview
          SAMPLE_IMAGES = [
            "https://img.daisyui.com/images/stock/photo-1559703248-dcaaec9fab78.webp",
            "https://img.daisyui.com/images/stock/photo-1565098772267-60af42b81ef2.webp",
            "https://img.daisyui.com/images/stock/photo-1572635148818-ef6fd45eb394.webp",
            "https://img.daisyui.com/images/stock/photo-1494253109108-2e30c049369b.webp",
            "https://img.daisyui.com/images/stock/photo-1550258987-190a2d41a8ba.webp"
          ].freeze

          FULL_WIDTH_IMAGES = [
            "https://img.daisyui.com/images/stock/photo-1625726411847-8cbb60cc71e6.webp",
            "https://img.daisyui.com/images/stock/photo-1609621838510-5ad474b7d25d.webp",
            "https://img.daisyui.com/images/stock/photo-1414694762283-acccc27bca85.webp",
            "https://img.daisyui.com/images/stock/photo-1665553365602-b2fb8e5d1707.webp"
          ].freeze

          # @label Default (Snap to Start)
          def default
            render(DaisyuiViewComponents::Ui::DataDisplay::Carousel::Component.new) do |carousel|
              SAMPLE_IMAGES.each do |src|
                carousel.with_item { tag.img(src: src, alt: "Sample image") }
              end
            end
          end

          # @label Snap to Center
          def snap_center
            render(DaisyuiViewComponents::Ui::DataDisplay::Carousel::Component.new(snap: :center)) do |carousel|
              SAMPLE_IMAGES.each do |src|
                carousel.with_item { tag.img(src: src, alt: "Sample image") }
              end
            end
          end

          # @label Snap to End
          def snap_end
            render(DaisyuiViewComponents::Ui::DataDisplay::Carousel::Component.new(snap: :end)) do |carousel|
              SAMPLE_IMAGES.each do |src|
                carousel.with_item { tag.img(src: src, alt: "Sample image") }
              end
            end
          end

          # @label Vertical Carousel
          def vertical
            render(DaisyuiViewComponents::Ui::DataDisplay::Carousel::Component.new(
              direction: :vertical,
              css_classes: "h-96"
            )) do |carousel|
              SAMPLE_IMAGES.each do |src|
                carousel.with_item { tag.img(src: src, alt: "Sample image") }
              end
            end
          end

          # @label Full Width with Navigation
          def full_width_navigation
            render(DaisyuiViewComponents::Ui::DataDisplay::Carousel::Component.new(
              full_width: true,
              with_navigation: true
            )) do |carousel|
              FULL_WIDTH_IMAGES.each do |src|
                carousel.with_item { tag.img(src: src, alt: "Slide", class: "w-full") }
              end
            end
          end

          # @label Full Width with Indicators
          def full_width_indicators
            render(DaisyuiViewComponents::Ui::DataDisplay::Carousel::Component.new(
              full_width: true,
              with_indicators: true
            )) do |carousel|
              FULL_WIDTH_IMAGES.each do |src|
                carousel.with_item { tag.img(src: src, alt: "Slide", class: "w-full") }
              end
            end
          end

          # @label Half Width Items
          def half_width
            render(DaisyuiViewComponents::Ui::DataDisplay::Carousel::Component.new(
              item_css_classes: "w-1/2"
            )) do |carousel|
              SAMPLE_IMAGES.each do |src|
                carousel.with_item { tag.img(src: src, alt: "Sample image") }
              end
            end
          end
        end
      end
    end
  end
end
