# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataInput
      module Rating
        class RatingComponentPreview < ViewComponent::Preview
          # Basic 5-star rating
          # @label Default
          def default
            render(Component.new(name: "rating-1", value: 2))
          end

          # Read-only rating
          # @label Read Only
          def read_only
            render(Component.new(value: 3, read_only: true))
          end

          # Extra small size
          # @label Size XS
          def size_xs
            render(Component.new(name: "rating-2", value: 3, size: :xs))
          end

          # Small size
          # @label Size SM
          def size_sm
            render(Component.new(name: "rating-2", value: 3, size: :sm))
          end

          # Medium size (default)
          # @label Size MD
          def size_md
            render(Component.new(name: "rating-2", value: 3, size: :md))
          end

          # Large size
          # @label Size LG
          def size_lg
            render(Component.new(name: "rating-2", value: 3, size: :lg))
          end

          # Extra large size
          # @label Size XL
          def size_xl
            render(Component.new(name: "rating-2", value: 3, size: :xl))
          end

          # Half-star rating
          # @label Half Star
          def half_star
            render(Component.new(name: "rating-3", value: 2.5, half: true))
          end

          # Half-star rating with clear option
          # @label Half Star With Clear
          def half_star_with_clear
            render(Component.new(name: "rating-4", value: 1.5, half: true, show_clear: true, size: :lg))
          end

          # Star-2 mask shape
          # @label Star 2
          def star_2
            render(Component.new(name: "rating-5", value: 3, mask_shape: :"star-2"))
          end

          # Star-2 with warning color
          # @label Star 2 Warning
          def star_2_warning
            render(Component.new(
              name: "rating-6",
              value: 2,
              mask_shape: :"star-2",
              css_classes: "bg-orange-400"
            ))
          end

          # Heart mask shape
          # @label Heart
          def heart
            render(Component.new(name: "rating-7", value: 4, mask_shape: :heart))
          end

          # Rating with custom items using slots
          # @label Custom Items
          def custom_items
            render(Component.new(name: "rating-8")) do |rating|
              rating.with_item(aria_label: "1 star", css_classes: "mask mask-star")
              rating.with_item(checked: true, aria_label: "2 star", css_classes: "mask mask-star")
              rating.with_item(aria_label: "3 star", css_classes: "mask mask-star")
              rating.with_item(aria_label: "4 star", css_classes: "mask mask-star")
              rating.with_item(aria_label: "5 star", css_classes: "mask mask-star")
            end
          end
        end
      end
    end
  end
end

