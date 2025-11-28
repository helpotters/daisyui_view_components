# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Layout
      module Indicator
        class IndicatorComponentPreview < ViewComponent::Preview
          # Status indicator (default position: top-end)
          # @label Status Indicator
          def status_indicator
            render(Component.new) do |indicator|
              indicator.with_item(horizontal: :end, vertical: :top, css_classes: "status status-success")
              '<div class="bg-base-300 grid h-32 w-32 place-items-center">content</div>'.html_safe
            end
          end

          # Badge as indicator
          # @label Badge Indicator
          def badge_indicator
            render(Component.new) do |indicator|
              indicator.with_item(horizontal: :end, vertical: :top, css_classes: "badge badge-primary") do
                "New"
              end
              '<div class="bg-base-300 grid h-32 w-32 place-items-center">content</div>'.html_safe
            end
          end

          # Badge indicator on button
          # @label Button with Badge
          def button_with_badge
            render(Component.new) do |indicator|
              indicator.with_item(horizontal: :end, vertical: :top, css_classes: "badge badge-secondary") do
                "12"
              end
              '<button class="btn">inbox</button>'.html_safe
            end
          end

          # Indicator on avatar
          # @label Avatar with Badge
          def avatar_with_badge
            render(Component.new) do |indicator|
              indicator.with_item(horizontal: :end, vertical: :top, css_classes: "badge badge-secondary") do
                "Justice"
              end
              '<div class="avatar indicator">
                <div class="h-20 w-20 rounded-lg">
                  <img alt="Tailwind CSS examples" src="https://img.daisyui.com/images/profile/demo/[email protected]" />
                </div>
              </div>'.html_safe
            end
          end

          # Indicator on input
          # @label Input with Badge
          def input_with_badge
            render(Component.new) do |indicator|
              indicator.with_item(horizontal: :end, vertical: :top, css_classes: "badge") do
                "Required"
              end
              '<input type="text" placeholder="Your email address" class="input input-bordered" />'.html_safe
            end
          end

          # Multiple indicators at different positions
          # @label Multiple Positions
          def multiple_positions
            render(Component.new) do |indicator|
              indicator.with_item(horizontal: :start, vertical: :top, css_classes: "badge") { "↖︎" }
              indicator.with_item(horizontal: :center, vertical: :top, css_classes: "badge") { "↑" }
              indicator.with_item(horizontal: :end, vertical: :top, css_classes: "badge") { "↗︎" }
              indicator.with_item(horizontal: :start, vertical: :middle, css_classes: "badge") { "←" }
              indicator.with_item(horizontal: :center, vertical: :middle, css_classes: "badge") { "●" }
              indicator.with_item(horizontal: :end, vertical: :middle, css_classes: "badge") { "→" }
              indicator.with_item(horizontal: :start, vertical: :bottom, css_classes: "badge") { "↙︎" }
              indicator.with_item(horizontal: :center, vertical: :bottom, css_classes: "badge") { "↓" }
              indicator.with_item(horizontal: :end, vertical: :bottom, css_classes: "badge") { "↘︎" }
              '<div class="bg-base-300 grid h-32 w-60 place-items-center">Box</div>'.html_safe
            end
          end

          # Responsive indicator position
          # @label Responsive Position
          def responsive_position
            render(Component.new) do |indicator|
              indicator.with_item(
                horizontal: "indicator-start sm:indicator-middle md:indicator-bottom lg:indicator-center xl:indicator-end",
                vertical: "",
                css_classes: "badge badge-secondary"
              )
              '<div class="bg-base-300 grid h-32 w-32 place-items-center">content</div>'.html_safe
            end
          end

          # Indicator at bottom-start
          # @label Bottom Start
          def bottom_start
            render(Component.new) do |indicator|
              indicator.with_item(horizontal: :start, vertical: :bottom, css_classes: "badge badge-primary") do
                "New"
              end
              '<div class="bg-base-300 grid h-32 w-32 place-items-center">content</div>'.html_safe
            end
          end

          # Indicator at center-middle
          # @label Center Middle
          def center_middle
            render(Component.new) do |indicator|
              indicator.with_item(horizontal: :center, vertical: :middle, css_classes: "badge badge-accent") do
                "●"
              end
              '<div class="bg-base-300 grid h-32 w-32 place-items-center">content</div>'.html_safe
            end
          end
        end
      end
    end
  end
end

