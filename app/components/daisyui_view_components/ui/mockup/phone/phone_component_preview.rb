# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Mockup
      module Phone
        class PhoneComponentPreview < ViewComponent::Preview
          # Basic iPhone mockup
          # @label Default
          def default
            render(Phone::Component.new) do |phone|
              phone.with_display do
                '<div class="text-white grid place-content-center bg-neutral-900 h-full">
                  It\'s Glowtime.
                </div>'.html_safe
              end
            end
          end

          # Phone mockup with color and wallpaper
          # @label With Wallpaper
          def with_wallpaper
            render(Phone::Component.new(css_classes: "border-[#ff8938]")) do |phone|
              phone.with_display do
                '<img alt="wallpaper" src="https://img.daisyui.com/images/stock/453966.webp" />'.html_safe
              end
            end
          end

          # Phone mockup with custom content
          # @label Custom Content
          def custom_content
            render(Phone::Component.new) do |phone|
              phone.with_display do
                '<div class="bg-gradient-to-br from-purple-500 to-pink-500 text-white grid place-content-center h-full">
                  <div class="text-center">
                    <h2 class="text-2xl font-bold mb-2">Hello World</h2>
                    <p class="text-sm opacity-90">Welcome to the app</p>
                  </div>
                </div>'.html_safe
              end
            end
          end

          # Phone mockup with dark theme
          # @label Dark Theme
          def dark_theme
            render(Phone::Component.new) do |phone|
              phone.with_display do
                '<div class="bg-base-300 text-base-content grid place-content-center h-full">
                  <div class="text-center p-4">
                    <div class="text-4xl mb-4">🌙</div>
                    <h3 class="text-xl font-bold">Dark Mode</h3>
                    <p class="text-sm mt-2">Beautiful dark interface</p>
                  </div>
                </div>'.html_safe
              end
            end
          end
        end
      end
    end
  end
end

