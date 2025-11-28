# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      module ChatBubble
        class ChatBubbleComponentPreview < ViewComponent::Preview
          # Basic chat bubble aligned to start (left)
          # @label Start Placement
          def start_and_end
            render(Component.new(
              message: "It's over Anakin, I have the high ground.",
              placement: :start
            ))
          end

          # Chat bubble aligned to end (right) - typically for current user
          # @label End Placement
          def end_placement
            render(Component.new(
              message: "You underestimate my power!",
              placement: :end
            ))
          end

          # Chat bubbles with author avatar images
          # @label With Image
          def with_image
            render(Component.new(
              message: "It was said that you would destroy the Sith, not join them.",
              placement: :start,
              image_src: "https://img.daisyui.com/images/profile/demo/kenobee@192.webp",
              image_alt: "Obi-Wan Kenobi"
            ))
          end

          # Chat with header (name) and footer (status)
          # @label With Header and Footer
          def with_header_and_footer
            render(Component.new(
              message: "You were the Chosen One!",
              placement: :start,
              image_src: "https://img.daisyui.com/images/profile/demo/kenobee@192.webp",
              header: "Obi-Wan Kenobi",
              time: "12:45",
              footer: "Delivered"
            ))
          end

          # Chat bubbles with different color variants
          # @label Colors
          def colors
            render(Component.new(
              message: "What kind of nonsense is this",
              placement: :start,
              color: :primary
            ))
          end

          # Complete chat example with all features
          # @label Full Example
          def full_example
            render(Component.new(
              message: "I loved you.",
              placement: :start,
              image_src: "https://img.daisyui.com/images/profile/demo/kenobee@192.webp",
              header: "Obi-Wan Kenobi",
              time: "1 hour ago",
              footer: "Delivered",
              color: :primary
            ))
          end
        end
      end
    end
  end
end

