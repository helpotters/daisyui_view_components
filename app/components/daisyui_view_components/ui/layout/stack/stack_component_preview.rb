# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Layout
      module Stack
        class StackComponentPreview < ViewComponent::Preview
          # Basic stack with 3 divs
          # @label Default
          def default
            render(Component.new(css_classes: "h-20 w-32")) do
              '<div class="bg-primary text-primary-content grid place-content-center rounded-box">1</div>
              <div class="bg-accent text-accent-content grid place-content-center rounded-box">2</div>
              <div class="bg-secondary text-secondary-content grid place-content-center rounded-box">3</div>'.html_safe
            end
          end

          # Stack with top alignment
          # @label Align Top
          def align_top
            render(Component.new(align: :top, css_classes: "h-20 w-32")) do
              '<div class="bg-primary text-primary-content grid place-content-center rounded-box">1</div>
              <div class="bg-accent text-accent-content grid place-content-center rounded-box">2</div>
              <div class="bg-secondary text-secondary-content grid place-content-center rounded-box">3</div>'.html_safe
            end
          end

          # Stack with bottom alignment (default)
          # @label Align Bottom
          def align_bottom
            render(Component.new(align: :bottom, css_classes: "h-20 w-32")) do
              '<div class="bg-primary text-primary-content grid place-content-center rounded-box">1</div>
              <div class="bg-accent text-accent-content grid place-content-center rounded-box">2</div>
              <div class="bg-secondary text-secondary-content grid place-content-center rounded-box">3</div>'.html_safe
            end
          end

          # Stack with start alignment (horizontal)
          # @label Align Start
          def align_start
            render(Component.new(align: :start, css_classes: "h-20 w-32")) do
              '<div class="bg-primary text-primary-content grid place-content-center rounded-box">1</div>
              <div class="bg-accent text-accent-content grid place-content-center rounded-box">2</div>
              <div class="bg-secondary text-secondary-content grid place-content-center rounded-box">3</div>'.html_safe
            end
          end

          # Stack with end alignment (horizontal)
          # @label Align End
          def align_end
            render(Component.new(align: :end, css_classes: "h-20 w-32")) do
              '<div class="bg-primary text-primary-content grid place-content-center rounded-box">1</div>
              <div class="bg-accent text-accent-content grid place-content-center rounded-box">2</div>
              <div class="bg-secondary text-secondary-content grid place-content-center rounded-box">3</div>'.html_safe
            end
          end

          # Stacked images
          # @label Stacked Images
          def stacked_images
            render(Component.new(css_classes: "w-48")) do
              '<img src="https://img.daisyui.com/images/stock/photo-1572635148818-ef6fd45eb394.webp" class="rounded-box" />
              <img src="https://img.daisyui.com/images/stock/photo-1565098772267-60af42b81ef2.webp" class="rounded-box" />
              <img src="https://img.daisyui.com/images/stock/photo-1559703248-dcaaec9fab78.webp" class="rounded-box" />'.html_safe
            end
          end

          # Stacked cards
          # @label Stacked Cards
          def stacked_cards
            render(Component.new(css_classes: "size-28")) do
              '<div class="border-base-content card bg-base-100 border text-center">
                <div class="card-body">A</div>
              </div>
              <div class="border-base-content card bg-base-100 border text-center">
                <div class="card-body">B</div>
              </div>
              <div class="border-base-content card bg-base-100 border text-center">
                <div class="card-body">C</div>
              </div>'.html_safe
            end
          end

          # Stacked cards with shadows
          # @label Stacked Cards Shadows
          def stacked_cards_shadows
            render(Component.new) do
              '<div class="card bg-base-200 text-center shadow-md">
                <div class="card-body">A</div>
              </div>
              <div class="card bg-base-200 text-center shadow">
                <div class="card-body">B</div>
              </div>
              <div class="card bg-base-200 text-center shadow-sm">
                <div class="card-body">C</div>
              </div>'.html_safe
            end
          end

          # Stacked notification cards
          # @label Stacked Notifications
          def stacked_notifications
            render(Component.new) do
              '<div class="card shadow-md bg-base-100">
                <div class="card-body">
                  <h2 class="card-title">Notification 1</h2>
                  <p>You have 3 unread messages. Tap here to see.</p>
                </div>
              </div>
              <div class="card shadow-md bg-base-100">
                <div class="card-body">
                  <h2 class="card-title">Notification 2</h2>
                  <p>You have 3 unread messages. Tap here to see.</p>
                </div>
              </div>
              <div class="card shadow-md bg-base-100">
                <div class="card-body">
                  <h2 class="card-title">Notification 3</h2>
                  <p>You have 3 unread messages. Tap here to see.</p>
                </div>
              </div>'.html_safe
            end
          end

          # Stack with custom size
          # @label Custom Size
          def custom_size
            render(Component.new(css_classes: "h-32 w-40")) do
              '<div class="bg-primary text-primary-content grid place-content-center rounded-box">1</div>
              <div class="bg-accent text-accent-content grid place-content-center rounded-box">2</div>
              <div class="bg-secondary text-secondary-content grid place-content-center rounded-box">3</div>'.html_safe
            end
          end
        end
      end
    end
  end
end

