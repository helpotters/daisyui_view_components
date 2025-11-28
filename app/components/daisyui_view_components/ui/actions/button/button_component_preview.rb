# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Actions
      module Button
        class ButtonComponentPreview < ViewComponent::Preview
          # @label Default
          def default
            render(DaisyuiViewComponents::Ui::Actions::Button::Component.new(
              text: "Button"
            ))
          end

          # @label Extra Small
          def size_xs
            render(DaisyuiViewComponents::Ui::Actions::Button::Component.new(
              text: "Xsmall",
              size: "xs"
            ))
          end

          # @label Small
          def size_sm
            render(DaisyuiViewComponents::Ui::Actions::Button::Component.new(
              text: "Small",
              size: "sm"
            ))
          end

          # @label Large
          def size_lg
            render(DaisyuiViewComponents::Ui::Actions::Button::Component.new(
              text: "Large",
              size: "lg"
            ))
          end

          # @label Extra Large
          def size_xl
            render(DaisyuiViewComponents::Ui::Actions::Button::Component.new(
              text: "Xlarge",
              size: "xl"
            ))
          end

          # @label Neutral
          def color_neutral
            render(DaisyuiViewComponents::Ui::Actions::Button::Component.new(
              text: "Neutral",
              color: :neutral
            ))
          end

          # @label Primary
          def color_primary
            render(DaisyuiViewComponents::Ui::Actions::Button::Component.new(
              text: "Primary",
              color: :primary
            ))
          end

          # @label Secondary
          def color_secondary
            render(DaisyuiViewComponents::Ui::Actions::Button::Component.new(
              text: "Secondary",
              color: :secondary
            ))
          end

          # @label Accent
          def color_accent
            render(DaisyuiViewComponents::Ui::Actions::Button::Component.new(
              text: "Accent",
              color: :accent
            ))
          end

          # @label Info
          def color_info
            render(DaisyuiViewComponents::Ui::Actions::Button::Component.new(
              text: "Info",
              color: :info
            ))
          end

          # @label Success
          def color_success
            render(DaisyuiViewComponents::Ui::Actions::Button::Component.new(
              text: "Success",
              color: :success
            ))
          end

          # @label Warning
          def color_warning
            render(DaisyuiViewComponents::Ui::Actions::Button::Component.new(
              text: "Warning",
              color: :warning
            ))
          end

          # @label Error
          def color_error
            render(DaisyuiViewComponents::Ui::Actions::Button::Component.new(
              text: "Error",
              color: :error
            ))
          end

          # @label Outline
          def style_outline
            render(DaisyuiViewComponents::Ui::Actions::Button::Component.new(
              text: "Outline",
              style: :outline
            ))
          end

          # @label Dash
          def style_dash
            render(DaisyuiViewComponents::Ui::Actions::Button::Component.new(
              text: "Dash",
              style: :dash
            ))
          end

          # @label Soft
          def style_soft
            render(DaisyuiViewComponents::Ui::Actions::Button::Component.new(
              text: "Soft",
              style: :soft
            ))
          end

          # @label Ghost
          def style_ghost
            render(DaisyuiViewComponents::Ui::Actions::Button::Component.new(
              text: "Ghost",
              style: :ghost
            ))
          end

          # @label Link
          def style_link
            render(DaisyuiViewComponents::Ui::Actions::Button::Component.new(
              text: "Link",
              style: :link
            ))
          end

          # @label Square
          def shape_square
            render(DaisyuiViewComponents::Ui::Actions::Button::Component.new(
              icon: '<svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" /></svg>',
              shape: :square
            ))
          end

          # @label Circle
          def shape_circle
            render(DaisyuiViewComponents::Ui::Actions::Button::Component.new(
              icon: '<svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4.318 6.318a4.5 4.5 0 000 6.364L12 20.364l7.682-7.682a4.5 4.5 0 00-6.364-6.364L12 7.636l-1.318-1.318a4.5 4.5 0 00-6.364 0z" /></svg>',
              shape: :circle,
              color: :primary
            ))
          end

          # @label Wide
          def wide
            render(DaisyuiViewComponents::Ui::Actions::Button::Component.new(
              text: "Wide Button",
              wide: true
            ))
          end

          # @label Block
          def block_button
            render(DaisyuiViewComponents::Ui::Actions::Button::Component.new(
              text: "Block Button",
              block: true
            ))
          end

          # @label Active
          def active
            render(DaisyuiViewComponents::Ui::Actions::Button::Component.new(
              text: "Active Button",
              active: true,
              color: :primary
            ))
          end

          # @label Disabled
          def disabled
            render(DaisyuiViewComponents::Ui::Actions::Button::Component.new(
              text: "Disabled Button",
              disabled: true
            ))
          end

          # @label As Link
          def as_link
            render(DaisyuiViewComponents::Ui::Actions::Button::Component.new(
              text: "Go to Homepage",
              tag: :a,
              href: "#",
              color: :primary
            ))
          end

          # @label Submit Button
          def submit_button
            render(DaisyuiViewComponents::Ui::Actions::Button::Component.new(
              text: "Submit Form",
              type: "submit",
              color: :success
            ))
          end

          # @label With Icon
          def with_icon
            render(DaisyuiViewComponents::Ui::Actions::Button::Component.new(
              text: "Settings",
              icon: '<svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10.325 4.317c.426-1.756 2.924-1.756 3.35 0a1.724 1.724 0 002.573 1.066c1.543-.94 3.31.826 2.37 2.37a1.724 1.724 0 001.065 2.572c1.756.426 1.756 2.924 0 3.35a1.724 1.724 0 00-1.066 2.573c.94 1.543-.826 3.31-2.37 2.37a1.724 1.724 0 00-2.572 1.065c-.426 1.756-2.924 1.756-3.35 0a1.724 1.724 0 00-2.573-1.066c-1.543.94-3.31-.826-2.37-2.37a1.724 1.724 0 00-1.065-2.572c-1.756-.426-1.756-2.924 0-3.35a1.724 1.724 0 001.066-2.573c-.94-1.543.826-3.31 2.37-2.37.996.608 2.296.07 2.572-1.065z" /><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" /></svg>',
              color: :neutral
            ))
          end

          # @label Icon at End
          def icon_at_end
            render(DaisyuiViewComponents::Ui::Actions::Button::Component.new(
              text: "Next",
              icon: '<svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" /></svg>',
              icon_position: :end,
              color: :primary
            ))
          end

          # @label Outline Primary
          def outline_primary
            render(DaisyuiViewComponents::Ui::Actions::Button::Component.new(
              text: "Outline Primary",
              style: :outline,
              color: :primary
            ))
          end

          # @label Soft Success
          def soft_success
            render(DaisyuiViewComponents::Ui::Actions::Button::Component.new(
              text: "Soft Success",
              style: :soft,
              color: :success
            ))
          end
        end
      end
    end
  end
end
