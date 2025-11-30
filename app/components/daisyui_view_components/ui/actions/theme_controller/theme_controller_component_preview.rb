# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Actions
      module ThemeController
        class ThemeControllerComponentPreview < ViewComponent::Preview
          # Theme controller using a toggle
          # @label With Toggle
          def with_toggle
            render(Component.new(
              value: "synthwave",
              input_type: :checkbox,
              css_classes: "toggle"
            ))
          end

          # Theme controller using a checkbox
          # @label With Checkbox
          def with_checkbox
            render(Component.new(
              value: "synthwave",
              input_type: :checkbox,
              css_classes: "checkbox"
            ))
          end

          # Theme controller using a swap (with sun/moon icons)
          # @label With Swap
          def with_swap
            render(DaisyuiViewComponents::Ui::Actions::Swap::Component.new(
              effect: :rotate,
              css_classes: "swap"
            )) do |swap|
              swap.with_on do
                '<svg class="swap-off h-10 w-10 fill-current" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                  <path d="M5.64,17l-.71.71a1,1,0,0,0,0,1.41,1,1,0,0,0,1.41,0l.71-.71A1,1,0,0,0,5.64,17ZM5,12a1,1,0,0,0-1-1H3a1,1,0,0,0,0,2H4A1,1,0,0,0,5,12Zm7-7a1,1,0,0,0,1-1V3a1,1,0,0,0-2,0V4A1,1,0,0,0,12,5ZM5.64,7.05a1,1,0,0,0,.7.29,1,1,0,0,0,.71-.29,1,1,0,0,0,0-1.41l-.71-.71A1,1,0,0,0,4.93,6.34Zm12,.29a1,1,0,0,0,.7-.29l.71-.71a1,1,0,1,0-1.41-1.41L17,5.64a1,1,0,0,0,0,1.41A1,1,0,0,0,17.66,7.34ZM21,11H20a1,1,0,0,0,0,2h1a1,1,0,0,0,0-2Zm-9,8a1,1,0,0,0-1,1v1a1,1,0,0,0,2,0V20A1,1,0,0,0,12,19ZM18.36,17A1,1,0,0,0,17,18.36l.71.71a1,1,0,0,0,1.41,0,1,1,0,0,0,0-1.41ZM12,6.5A5.5,5.5,0,1,0,17.5,12,5.51,5.51,0,0,0,12,6.5Zm0,9A3.5,3.5,0,1,1,15.5,12,3.5,3.5,0,0,1,12,15.5Z" />
                </svg>'.html_safe
              end
              swap.with_off do
                '<svg class="swap-on h-10 w-10 fill-current" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                  <path d="M21.64,13a1,1,0,0,0-1.05-.14,8.05,8.05,0,0,1-3.37.73A8.15,8.15,0,0,1,9.08,5.49a8.59,8.59,0,0,1,.25-2A1,1,0,0,0,8,2.36,10.14,10.14,0,1,0,22,14.05,1,1,0,0,0,21.64,13Zm-9.5,6.69A8.14,8.14,0,0,1,7.08,5.22v.27A10.15,10.15,0,0,0,17.22,15.63a9.79,9.79,0,0,0,2.1-.22A8.11,8.11,0,0,1,12.14,19.73Z" />
                </svg>'.html_safe
              end
              render(Component.new(
                value: "synthwave",
                input_type: :checkbox,
                css_classes: "theme-controller"
              ))
            end
          end

          # Theme controller using radio buttons
          # @label With Radio Buttons
          def with_radio_buttons
            '<div class="flex flex-col gap-2">
              <label class="label cursor-pointer">
                <span class="label-text">Light</span>
                '.html_safe +
            render(Component.new(
              value: "light",
              input_type: :radio,
              name: "theme-radio",
              css_classes: "radio radio-primary",
              checked: true
            )) +
            '</label>
              <label class="label cursor-pointer">
                <span class="label-text">Dark</span>
                '.html_safe +
            render(Component.new(
              value: "dark",
              input_type: :radio,
              name: "theme-radio",
              css_classes: "radio radio-primary"
            )) +
            '</label>
              <label class="label cursor-pointer">
                <span class="label-text">Synthwave</span>
                '.html_safe +
            render(Component.new(
              value: "synthwave",
              input_type: :radio,
              name: "theme-radio",
              css_classes: "radio radio-primary"
            )) +
            '</label>
            </div>'.html_safe
          end

          # Theme controller in dropdown (radio buttons)
          # @label In Dropdown
          def in_dropdown
            render(DaisyuiViewComponents::Ui::Actions::Dropdown::Component.new(button_text: "Theme")) do |dropdown|
              dropdown.with_dropdown_content do
                '<ul tabindex="0" class="dropdown-content bg-base-300 rounded-box z-1 w-52 p-2 shadow-2xl">
                  <li>
                    '.html_safe +
                render(Component.new(
                  value: "default",
                  input_type: :radio,
                  name: "theme-dropdown",
                  css_classes: "w-full btn btn-sm btn-block btn-ghost justify-start",
                  aria_label: "Default"
                )) +
                '</li>
                <li>
                  '.html_safe +
                render(Component.new(
                  value: "retro",
                  input_type: :radio,
                  name: "theme-dropdown",
                  css_classes: "w-full btn btn-sm btn-block btn-ghost justify-start",
                  aria_label: "Retro"
                )) +
                '</li>
                <li>
                  '.html_safe +
                render(Component.new(
                  value: "cyberpunk",
                  input_type: :radio,
                  name: "theme-dropdown",
                  css_classes: "w-full btn btn-sm btn-block btn-ghost justify-start",
                  aria_label: "Cyberpunk"
                )) +
                '</li>
                <li>
                  '.html_safe +
                render(Component.new(
                  value: "valentine",
                  input_type: :radio,
                  name: "theme-dropdown",
                  css_classes: "w-full btn btn-sm btn-block btn-ghost justify-start",
                  aria_label: "Valentine"
                )) +
                '</li>
                <li>
                  '.html_safe +
                render(Component.new(
                  value: "aqua",
                  input_type: :radio,
                  name: "theme-dropdown",
                  css_classes: "w-full btn btn-sm btn-block btn-ghost justify-start",
                  aria_label: "Aqua"
                )) +
                '</li>'.html_safe
              end
            end
          end

          # Basic theme controller (checkbox)
          # @label Default
          def default
            render(Component.new(
              value: "light",
              input_type: :checkbox
            ))
          end

          # Theme controller with checked state
          # @label Checked
          def checked
            render(Component.new(
              value: "dark",
              input_type: :checkbox,
              css_classes: "toggle",
              checked: true
            ))
          end

          # Theme controller with custom theme
          # @label Custom Theme
          def custom_theme
            render(Component.new(
              value: "cupcake",
              input_type: :checkbox,
              css_classes: "checkbox checkbox-primary",
              checked: true
            ))
          end
        end
      end
    end
  end
end

