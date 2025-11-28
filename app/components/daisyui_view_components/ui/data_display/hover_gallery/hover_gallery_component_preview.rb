# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      module HoverGallery
        class HoverGalleryComponentPreview < ViewComponent::Preview
          # Basic hover gallery with 4 images
          # @label Default
          def default
            render(Component.new(
              images_data: [
                { src: "https://img.daisyui.com/images/stock/daisyui-hat-1.webp", alt: "Tailwind CSS image hover gallery" },
                { src: "https://img.daisyui.com/images/stock/daisyui-hat-2.webp", alt: "Tailwind CSS image hover gallery" },
                { src: "https://img.daisyui.com/images/stock/daisyui-hat-3.webp", alt: "Tailwind CSS image hover gallery" },
                { src: "https://img.daisyui.com/images/stock/daisyui-hat-4.webp", alt: "Tailwind CSS image hover gallery" }
              ],
              css_classes: "max-w-60"
            ))
          end

          # Hover gallery with slots
          # @label With Slots
          def with_slots
            render(Component.new(css_classes: "max-w-60")) do |gallery|
              gallery.with_image(src: "https://img.daisyui.com/images/stock/daisyui-hat-1.webp", alt: "Image 1")
              gallery.with_image(src: "https://img.daisyui.com/images/stock/daisyui-hat-2.webp", alt: "Image 2")
              gallery.with_image(src: "https://img.daisyui.com/images/stock/daisyui-hat-3.webp", alt: "Image 3")
              gallery.with_image(src: "https://img.daisyui.com/images/stock/daisyui-hat-4.webp", alt: "Image 4")
            end
          end

          # Hover gallery in a card
          # @label In Card
          def in_card
            '<div class="card card-sm bg-base-200 max-w-60 shadow">
              '.html_safe +
            render(Component.new(tag: :figure)) do |gallery|
              gallery.with_image(src: "https://img.daisyui.com/images/stock/daisyui-hat-1.webp", alt: "daisyUI Hat")
              gallery.with_image(src: "https://img.daisyui.com/images/stock/daisyui-hat-2.webp", alt: "daisyUI Hat")
              gallery.with_image(src: "https://img.daisyui.com/images/stock/daisyui-hat-3.webp", alt: "daisyUI Hat")
              gallery.with_image(src: "https://img.daisyui.com/images/stock/daisyui-hat-4.webp", alt: "daisyUI Hat")
            end +
            '<div class="card-body">
                <h2 class="card-title flex justify-between">
                  daisyUI Hat
                  <span class="font-normal">$25</span>
                </h2>
                <p>High Quality classic cap hat with stitch logo</p>
              </div>
            </div>'.html_safe
          end

          # Hover gallery with 2 images
          # @label Two Images
          def two_images
            render(Component.new(
              images_data: [
                { src: "https://img.daisyui.com/images/stock/daisyui-hat-1.webp", alt: "Image 1" },
                { src: "https://img.daisyui.com/images/stock/daisyui-hat-2.webp", alt: "Image 2" }
              ],
              css_classes: "max-w-60"
            ))
          end

          # Hover gallery with 6 images
          # @label Six Images
          def six_images
            render(Component.new(
              images_data: [
                { src: "https://img.daisyui.com/images/stock/daisyui-hat-1.webp", alt: "Image 1" },
                { src: "https://img.daisyui.com/images/stock/daisyui-hat-2.webp", alt: "Image 2" },
                { src: "https://img.daisyui.com/images/stock/daisyui-hat-3.webp", alt: "Image 3" },
                { src: "https://img.daisyui.com/images/stock/daisyui-hat-4.webp", alt: "Image 4" },
                { src: "https://img.daisyui.com/images/stock/daisyui-hat-1.webp", alt: "Image 5" },
                { src: "https://img.daisyui.com/images/stock/daisyui-hat-2.webp", alt: "Image 6" }
              ],
              css_classes: "max-w-60"
            ))
          end

          # Hover gallery using div tag
          # @label Div Tag
          def div_tag
            render(Component.new(
              tag: :div,
              images_data: [
                { src: "https://img.daisyui.com/images/stock/daisyui-hat-1.webp", alt: "Image 1" },
                { src: "https://img.daisyui.com/images/stock/daisyui-hat-2.webp", alt: "Image 2" },
                { src: "https://img.daisyui.com/images/stock/daisyui-hat-3.webp", alt: "Image 3" }
              ],
              css_classes: "max-w-60"
            ))
          end
        end
      end
    end
  end
end

