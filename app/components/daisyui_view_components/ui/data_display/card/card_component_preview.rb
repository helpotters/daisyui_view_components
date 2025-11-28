# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      module Card
        class CardComponentPreview < ViewComponent::Preview
          # Basic card with title, body, and image
          def default
            render(DaisyuiViewComponents::Ui::DataDisplay::Card::Component.new(
              title: "Card Title",
              body_text: "A card component has a figure, a body part, and inside body there are title and actions parts",
              image_src: "https://img.daisyui.com/images/stock/photo-1606107557195-0e29a4b5b4aa.webp",
              image_alt: "Shoes"
            ))
          end

          # Card with action button using slots
          def with_actions
            render(DaisyuiViewComponents::Ui::DataDisplay::Card::Component.new(
              title: "Card Title",
              image_src: "https://img.daisyui.com/images/stock/photo-1606107557195-0e29a4b5b4aa.webp",
              image_alt: "Shoes"
            )) do |card|
              card.with_body { "A card component has a figure, a body part, and inside body there are title and actions parts".html_safe }
              card.with_actions { '<button class="btn btn-primary">Buy Now</button>'.html_safe }
            end
          end

          # Card with border style
          def border_style
            render(DaisyuiViewComponents::Ui::DataDisplay::Card::Component.new(
              title: "Bordered Card",
              body_text: "This card uses the border style instead of shadow.",
              style: :border
            ))
          end

          # Card with dash style
          def dash_style
            render(DaisyuiViewComponents::Ui::DataDisplay::Card::Component.new(
              title: "Dashed Card",
              body_text: "This card uses the dash border style.",
              style: :dash
            ))
          end

          # Card with image on the side
          def side_image
            render(DaisyuiViewComponents::Ui::DataDisplay::Card::Component.new(
              title: "New movie is released!",
              body_text: "Click the button to watch on Jetflix app.",
              image_src: "https://img.daisyui.com/images/stock/photo-1635805737707-575885ab0820.webp",
              image_alt: "Movie",
              side: true
            ))
          end

          # Responsive card (vertical on mobile, horizontal on large screens)
          def responsive_side
            render(DaisyuiViewComponents::Ui::DataDisplay::Card::Component.new(
              title: "New album is released!",
              body_text: "Click the button to listen on Spotiwhy app.",
              image_src: "https://img.daisyui.com/images/stock/photo-1494232410401-ad00d5433cfa.webp",
              image_alt: "Album",
              responsive_side: true
            ))
          end

          # Card with full background image
          def image_full
            render(DaisyuiViewComponents::Ui::DataDisplay::Card::Component.new(
              title: "Shoes!",
              body_text: "If a dog chews shoes whose shoes does he choose?",
              image_src: "https://img.daisyui.com/images/stock/photo-1606107557195-0e29a4b5b4aa.webp",
              image_alt: "Shoes",
              image_full: true
            ))
          end

          # Card with glass effect
          def glass
            render(DaisyuiViewComponents::Ui::DataDisplay::Card::Component.new(
              title: "Glass Effect",
              body_text: "This card has a glass morphism effect.",
              image_src: "https://img.daisyui.com/images/stock/photo-1606107557195-0e29a4b5b4aa.webp",
              image_alt: "Shoes",
              glass: true
            ))
          end

          # Compact card
          def compact
            render(DaisyuiViewComponents::Ui::DataDisplay::Card::Component.new(
              title: "Compact Card",
              body_text: "This card uses compact padding.",
              compact: true
            ))
          end

          # Card without image
          def no_image
            render(DaisyuiViewComponents::Ui::DataDisplay::Card::Component.new(
              title: "No Image Card",
              body_text: "This card doesn't have an image, just text content."
            ))
          end
        end
      end
    end
  end
end
