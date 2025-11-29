# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Actions
      module Swap
        class SwapComponentPreview < ViewComponent::Preview
          # Basic swap with text
          # @label Default
          def default
            render(Component.new) do |swap|
              swap.with_on { "ON" }
              swap.with_off { "OFF" }
            end
          end

          # Swap with icons
          # @label With Icons
          def with_icons
            render(Component.new) do |swap|
              swap.with_on do
                '<svg class="fill-current" xmlns="http://www.w3.org/2000/svg" width="48" height="48" viewBox="0 0 24 24">
                  <path d="M14,3.23V5.29C16.89,6.15 19,8.83 19,12C19,15.17 16.89,17.84 14,18.7V20.77C18,19.86 21,16.28 21,12C21,7.72 18,4.14 14,3.23M16.5,12C16.5,10.23 15.5,8.71 14,7.97V16C15.5,15.29 16.5,13.76 16.5,12M3,9V15H7L12,20V4L7,9H3Z" />
                </svg>'.html_safe
              end
              swap.with_off do
                '<svg class="fill-current" xmlns="http://www.w3.org/2000/svg" width="48" height="48" viewBox="0 0 24 24">
                  <path d="M3,9H7L12,4V20L7,15H3V9M16.59,12L14,9.41L15.41,8L18,10.59L20.59,8L22,9.41L19.41,12L22,14.59L20.59,16L18,13.41L15.41,16L14,14.59L16.59,12Z" />
                </svg>'.html_safe
              end
            end
          end

          # Swap with rotate effect
          # @label Rotate Effect
          def rotate_effect
            render(Component.new(effect: :rotate, css_classes: "btn btn-circle")) do |swap|
              swap.with_on do
                '<svg class="swap-on fill-current" xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 512 512">
                  <polygon points="400 145.49 366.51 112 256 222.51 145.49 112 112 145.49 222.51 256 112 366.51 145.49 400 256 289.49 366.51 400 400 366.51 289.49 256 400 145.49" />
                </svg>'.html_safe
              end
              swap.with_off do
                '<svg class="swap-off fill-current" xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 512 512">
                  <path d="M64,384H448V341.33H64Zm0-106.67H448V234.67H64ZM64,128v42.67H448V128Z" />
                </svg>'.html_safe
              end
            end
          end

          # Swap with flip effect
          # @label Flip Effect
          def flip_effect
            render(Component.new(effect: :flip, css_classes: "text-9xl")) do |swap|
              swap.with_on { "😈" }
              swap.with_off { "😇" }
            end
          end

          # Swap with active class (no checkbox)
          # @label Active Class
          def active_class
            render(Component.new(active: true, css_classes: "text-6xl")) do |swap|
              swap.with_on { "🥳" }
              swap.with_off { "😭" }
            end
          end

          # Swap without active class (inactive)
          # @label Inactive
          def inactive
            render(Component.new(active: false, css_classes: "text-6xl")) do |swap|
              swap.with_on { "🥵" }
              swap.with_off { "🥶" }
            end
          end

          # Swap with checked checkbox
          # @label Checked
          def checked
            render(Component.new(checkbox_checked: true)) do |swap|
              swap.with_on { "ON" }
              swap.with_off { "OFF" }
            end
          end

          # Swap with custom classes
          # @label Custom Styling
          def custom_styling
            render(Component.new(css_classes: "btn btn-primary")) do |swap|
              swap.with_on { "Active" }
              swap.with_off { "Inactive" }
            end
          end
        end
      end
    end
  end
end

