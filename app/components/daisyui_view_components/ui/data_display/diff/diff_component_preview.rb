# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      module Diff
        class DiffComponentPreview < ViewComponent::Preview
          # Basic image comparison
          # @label Default
          def default
            render(Component.new(
              image_1_src: "https://img.daisyui.com/images/stock/photo-1560717789-0ac7c58ac90a.webp",
              image_2_src: "https://img.daisyui.com/images/stock/photo-1560717789-0ac7c58ac90a-blur.webp",
              alt: "daisy"
            ))
          end

          # Image comparison with 4:3 aspect ratio
          # @label Aspect 4:3
          def aspect_4_3
            render(Component.new(
              image_1_src: "https://img.daisyui.com/images/stock/photo-1560717789-0ac7c58ac90a.webp",
              image_2_src: "https://img.daisyui.com/images/stock/photo-1560717789-0ac7c58ac90a-blur.webp",
              alt: "daisy",
              aspect_ratio: "aspect-4/3"
            ))
          end

          # Square aspect ratio
          # @label Square
          def square
            render(Component.new(
              image_1_src: "https://img.daisyui.com/images/stock/photo-1560717789-0ac7c58ac90a.webp",
              image_2_src: "https://img.daisyui.com/images/stock/photo-1560717789-0ac7c58ac90a-blur.webp",
              alt: "daisy",
              aspect_ratio: "aspect-square"
            ))
          end

          # Text comparison using slots
          # @label Text Comparison
          def text_comparison
            render(Component.new) do |diff|
              diff.with_item_1 do
                '<div class="bg-primary text-primary-content grid place-content-center text-9xl font-black h-full">DAISY</div>'.html_safe
              end
              diff.with_item_2 do
                '<div class="bg-base-200 grid place-content-center text-9xl font-black h-full">DAISY</div>'.html_safe
              end
            end
          end

          # Before/After style comparison
          # @label Before After
          def before_after
            render(Component.new) do |diff|
              diff.with_item_1 do
                '<div class="bg-success text-success-content grid place-content-center text-4xl font-bold h-full">AFTER</div>'.html_safe
              end
              diff.with_item_2 do
                '<div class="bg-error text-error-content grid place-content-center text-4xl font-bold h-full">BEFORE</div>'.html_safe
              end
            end
          end

          # With separate alt texts
          # @label Separate Alt Texts
          def separate_alts
            render(Component.new(
              image_1_src: "https://img.daisyui.com/images/stock/photo-1560717789-0ac7c58ac90a.webp",
              image_2_src: "https://img.daisyui.com/images/stock/photo-1560717789-0ac7c58ac90a-blur.webp",
              alt_1: "Sharp daisy image",
              alt_2: "Blurred daisy image"
            ))
          end
        end
      end
    end
  end
end

