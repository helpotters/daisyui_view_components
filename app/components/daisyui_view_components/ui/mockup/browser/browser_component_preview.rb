# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Mockup
      module Browser
        class BrowserComponentPreview < ViewComponent::Preview
          # Basic browser mockup
          # @label Default
          def default
            render(Component.new) do |browser|
              browser.with_toolbar do
                '<div class="input">https://daisyui.com</div>'.html_safe
              end
              '<div class="grid place-content-center h-80">Hello!</div>'.html_safe
            end
          end

          # Browser mockup with border
          # @label With Border
          def with_border
            render(Component.new(css_classes: "border-base-300 border w-full")) do |browser|
              browser.with_toolbar do
                '<div class="input">https://daisyui.com</div>'.html_safe
              end
              '<div class="grid place-content-center border-t border-base-300 h-80">Hello!</div>'.html_safe
            end
          end

          # Browser mockup with background color
          # @label With Background
          def with_background
            render(Component.new(css_classes: "border border-base-300 w-full")) do |browser|
              browser.with_toolbar do
                '<div class="input">https://daisyui.com</div>'.html_safe
              end
              '<div class="grid place-content-center h-80">Hello!</div>'.html_safe
            end
          end

          # Browser mockup with custom content
          # @label Custom Content
          def custom_content
            render(Component.new(css_classes: "border-base-300 border w-full")) do |browser|
              browser.with_toolbar do
                '<div class="input input-sm">https://example.com</div>'.html_safe
              end
              '<div class="p-4">
                <h2 class="text-2xl font-bold mb-4">Welcome</h2>
                <p class="text-base-content/70">This is a browser mockup with custom content.</p>
              </div>'.html_safe
            end
          end
        end
      end
    end
  end
end

