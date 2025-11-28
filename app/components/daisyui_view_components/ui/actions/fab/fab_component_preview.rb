# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Actions
      module Fab
        class FabComponentPreview < ViewComponent::Preview
          # Basic FAB with vertical speed dial buttons
          # @label Default (Vertical)
          def default
            render(Component.new(trigger_text: "F")) do |fab|
              fab.with_action do
                '<button class="btn btn-lg btn-circle">A</button>'.html_safe
              end
              fab.with_action do
                '<button class="btn btn-lg btn-circle">B</button>'.html_safe
              end
              fab.with_action do
                '<button class="btn btn-lg btn-circle">C</button>'.html_safe
              end
            end
          end

          # FAB with SVG icons
          # @label With Icons
          def with_icons
            render(Component.new(trigger_color: :secondary)) do |fab|
              fab.with_trigger do
                plus_icon
              end
              fab.with_action do
                "<button class=\"btn btn-lg btn-circle\">#{camera_icon}</button>".html_safe
              end
              fab.with_action do
                "<button class=\"btn btn-lg btn-circle\">#{image_icon}</button>".html_safe
              end
              fab.with_action do
                "<button class=\"btn btn-lg btn-circle\">#{video_icon}</button>".html_safe
              end
            end
          end

          # FAB with flower/quarter-circle layout
          # @label Flower Layout
          def flower
            render(Component.new(flower: true, trigger_text: "F", trigger_color: :info)) do |fab|
              fab.with_action do
                '<button class="btn btn-lg btn-circle">A</button>'.html_safe
              end
              fab.with_action do
                '<button class="btn btn-lg btn-circle">B</button>'.html_safe
              end
              fab.with_action do
                '<button class="btn btn-lg btn-circle">C</button>'.html_safe
              end
              fab.with_action do
                '<button class="btn btn-lg btn-circle">D</button>'.html_safe
              end
            end
          end

          # FAB with main action button that shows when open
          # @label With Main Action
          def with_main_action
            render(Component.new(flower: true, trigger_text: "F", trigger_color: :info)) do |fab|
              fab.with_main_action do
                '<button class="btn btn-circle btn-lg btn-success">M</button>'.html_safe
              end
              fab.with_action do
                '<div class="tooltip tooltip-left" data-tip="Action A">
                  <button class="btn btn-lg btn-circle">A</button>
                </div>'.html_safe
              end
              fab.with_action do
                '<div class="tooltip tooltip-left" data-tip="Action B">
                  <button class="btn btn-lg btn-circle">B</button>
                </div>'.html_safe
              end
              fab.with_action do
                '<div class="tooltip" data-tip="Action C">
                  <button class="btn btn-lg btn-circle">C</button>
                </div>'.html_safe
              end
              fab.with_action do
                '<div class="tooltip" data-tip="Action D">
                  <button class="btn btn-lg btn-circle">D</button>
                </div>'.html_safe
              end
            end
          end

          # FAB with close button
          # @label With Close Button
          def with_close_button
            render(Component.new(trigger_text: "+", trigger_color: :accent)) do |fab|
              fab.with_close_button do
                '<button class="btn btn-lg btn-circle btn-error">×</button>'.html_safe
              end
              fab.with_action do
                '<button class="btn btn-lg btn-circle">A</button>'.html_safe
              end
              fab.with_action do
                '<button class="btn btn-lg btn-circle">B</button>'.html_safe
              end
            end
          end

          # Small FAB
          # @label Size Small
          def size_small
            render(Component.new(trigger_text: "+", size: :sm)) do |fab|
              fab.with_action do
                '<button class="btn btn-sm btn-circle">1</button>'.html_safe
              end
              fab.with_action do
                '<button class="btn btn-sm btn-circle">2</button>'.html_safe
              end
            end
          end

          # Different color variants
          # @label Colors
          def colors
            render(Component.new(trigger_text: "!", trigger_color: :error)) do |fab|
              fab.with_action do
                '<button class="btn btn-lg btn-circle btn-warning">W</button>'.html_safe
              end
              fab.with_action do
                '<button class="btn btn-lg btn-circle btn-success">S</button>'.html_safe
              end
              fab.with_action do
                '<button class="btn btn-lg btn-circle btn-info">I</button>'.html_safe
              end
            end
          end

          private

          def plus_icon
            '<svg aria-label="New" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="2" stroke="currentColor" class="size-6">
              <path stroke-linecap="round" stroke-linejoin="round" d="M12 4.5v15m7.5-7.5h-15" />
            </svg>'.html_safe
          end

          def camera_icon
            '<svg aria-label="Camera" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor" class="size-6">
              <path stroke-linecap="round" stroke-linejoin="round" d="M6.827 6.175A2.31 2.31 0 0 1 5.186 7.23c-.38.054-.757.112-1.134.175C2.999 7.58 2.25 8.507 2.25 9.574V18a2.25 2.25 0 0 0 2.25 2.25h15A2.25 2.25 0 0 0 21.75 18V9.574c0-1.067-.75-1.994-1.802-2.169a47.865 47.865 0 0 0-1.134-.175 2.31 2.31 0 0 1-1.64-1.055l-.822-1.316a2.192 2.192 0 0 0-1.736-1.039 48.774 48.774 0 0 0-5.232 0 2.192 2.192 0 0 0-1.736 1.039l-.821 1.316Z" />
              <path stroke-linecap="round" stroke-linejoin="round" d="M16.5 12.75a4.5 4.5 0 1 1-9 0 4.5 4.5 0 0 1 9 0ZM18.75 10.5h.008v.008h-.008V10.5Z" />
            </svg>'.html_safe
          end

          def image_icon
            '<svg aria-label="Gallery" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor" class="size-6">
              <path stroke-linecap="round" stroke-linejoin="round" d="m2.25 15.75 5.159-5.159a2.25 2.25 0 0 1 3.182 0l5.159 5.159m-1.5-1.5 1.409-1.409a2.25 2.25 0 0 1 3.182 0l2.909 2.909m-18 3.75h16.5a1.5 1.5 0 0 0 1.5-1.5V6a1.5 1.5 0 0 0-1.5-1.5H3.75A1.5 1.5 0 0 0 2.25 6v12a1.5 1.5 0 0 0 1.5 1.5Zm10.5-11.25h.008v.008h-.008V8.25Zm.375 0a.375.375 0 1 1-.75 0 .375.375 0 0 1 .75 0Z" />
            </svg>'.html_safe
          end

          def video_icon
            '<svg aria-label="Video" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor" class="size-6">
              <path stroke-linecap="round" stroke-linejoin="round" d="m15.75 10.5 4.72-4.72a.75.75 0 0 1 1.28.53v11.38a.75.75 0 0 1-1.28.53l-4.72-4.72M4.5 18.75h9a2.25 2.25 0 0 0 2.25-2.25v-9a2.25 2.25 0 0 0-2.25-2.25h-9A2.25 2.25 0 0 0 2.25 7.5v9a2.25 2.25 0 0 0 2.25 2.25Z" />
            </svg>'.html_safe
          end
        end
      end
    end
  end
end

