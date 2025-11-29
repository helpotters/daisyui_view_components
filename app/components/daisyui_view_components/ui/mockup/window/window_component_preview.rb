# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Mockup
      module Window
        class WindowComponentPreview < ViewComponent::Preview
          # Basic window mockup
          # @label Default
          def default
            render(Window::Component.new) do
              '<div class="grid place-content-center h-80">Hello!</div>'.html_safe
            end
          end

          # Window mockup with border
          # @label With Border
          def with_border
            render(Window::Component.new(css_classes: "border border-base-300 w-full")) do
              '<div class="grid place-content-center border-t border-base-300 h-80">Hello!</div>'.html_safe
            end
          end

          # Window mockup with background color
          # @label With Background
          def with_background
            render(Window::Component.new(css_classes: "bg-base-100 border border-base-300")) do
              '<div class="grid place-content-center h-80">Hello!</div>'.html_safe
            end
          end

          # Window mockup with custom content
          # @label Custom Content
          def custom_content
            render(Window::Component.new(css_classes: "border border-base-300 w-full")) do
              '<div class="p-6 space-y-4">
                <h2 class="text-2xl font-bold">Window Title</h2>
                <p class="text-base-content/70">This is a window mockup with custom content.</p>
                <div class="flex gap-2">
                  <button class="btn btn-primary">Action</button>
                  <button class="btn btn-ghost">Cancel</button>
                </div>
              </div>'.html_safe
            end
          end

          # Window mockup with dark theme
          # @label Dark Theme
          def dark_theme
            render(Window::Component.new(css_classes: "bg-base-300 border border-base-content/20")) do
              '<div class="p-6 text-base-content">
                <div class="flex items-center gap-2 mb-4">
                  <div class="w-3 h-3 rounded-full bg-red-500"></div>
                  <div class="w-3 h-3 rounded-full bg-yellow-500"></div>
                  <div class="w-3 h-3 rounded-full bg-green-500"></div>
                </div>
                <h3 class="text-xl font-bold mb-2">OS Window</h3>
                <p class="text-sm">Window mockup with OS-style controls</p>
              </div>'.html_safe
            end
          end
        end
      end
    end
  end
end

