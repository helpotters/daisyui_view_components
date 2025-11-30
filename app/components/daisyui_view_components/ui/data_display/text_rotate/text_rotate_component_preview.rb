# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      module TextRotate
        class TextRotateComponentPreview < ViewComponent::Preview
          # Basic text rotate with 3 words
          # @label Default
          def default
            render(Component.new) do |text_rotate|
              text_rotate.with_item { "ONE" }
              text_rotate.with_item { "TWO" }
              text_rotate.with_item { "THREE" }
            end
          end

          # Rotating 6 words with big font size, horizontally centered
          # @label Six Words
          def six_words
            render(Component.new(css_classes: "text-7xl justify-items-center")) do |text_rotate|
              text_rotate.with_item { "DESIGN" }
              text_rotate.with_item { "DEVELOP" }
              text_rotate.with_item { "DEPLOY" }
              text_rotate.with_item { "SCALE" }
              text_rotate.with_item { "MAINTAIN" }
              text_rotate.with_item { "REPEAT" }
            end
          end

          # Rotating words in a sentence with different colors
          # @label In Sentence
          def in_sentence
            '<span>
              Providing AI Agents for 
              <span class="text-rotate">
                <span>
                  <span class="bg-teal-400 text-teal-800 px-2">Designers</span>
                  <span class="bg-red-400 text-red-800 px-2">Developers</span>
                  <span class="bg-blue-400 text-blue-800 px-2">Managers</span>
                </span>
              </span>
            </span>'.html_safe
          end

          # Rotating 3 words with custom duration (6 seconds)
          # @label Custom Duration
          def custom_duration
            render(Component.new(
              duration: 6000,
              css_classes: "text-7xl justify-items-center"
            )) do |text_rotate|
              text_rotate.with_item { "BLAZING" }
              text_rotate.with_item do
                '<span class="font-bold italic px-2">FAST ▶︎▶︎</span>'.html_safe
              end
            end
          end

          # Custom line height for tall fonts
          # @label Custom Line Height
          def custom_line_height
            render(Component.new(css_classes: "text-7xl leading-[2] justify-items-center")) do |text_rotate|
              text_rotate.with_item { "📐 DESIGN" }
              text_rotate.with_item { "⌨️ DEVELOP" }
              text_rotate.with_item { "🌎 DEPLOY" }
              text_rotate.with_item { "🌱 SCALE" }
              text_rotate.with_item { "🔧 MAINTAIN" }
              text_rotate.with_item { "♻️ REPEAT" }
            end
          end

          # Two words rotation
          # @label Two Words
          def two_words
            render(Component.new) do |text_rotate|
              text_rotate.with_item { "Hello" }
              text_rotate.with_item { "World" }
            end
          end

          # Four words with styling
          # @label Four Words
          def four_words
            render(Component.new(css_classes: "text-4xl font-bold")) do |text_rotate|
              text_rotate.with_item { "Fast" }
              text_rotate.with_item { "Reliable" }
              text_rotate.with_item { "Secure" }
              text_rotate.with_item { "Scalable" }
            end
          end
        end
      end
    end
  end
end

