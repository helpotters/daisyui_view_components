# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Actions
      module Dropdown
        class DropdownComponentPreview < ViewComponent::Preview
          # Basic dropdown using details/summary
          # @label Default
          def default
            render(Component.new(button_text: "Click me")) do |dropdown|
              dropdown.with_dropdown_content do
                menu_html
              end
            end
          end

          # Dropdown aligned to end (right)
          # @label Align End
          def align_end
            render(Component.new(button_text: "Align End", align: :end)) do |dropdown|
              dropdown.with_dropdown_content do
                menu_html
              end
            end
          end

          # Dropdown aligned to center
          # @label Align Center
          def align_center
            render(Component.new(button_text: "Align Center", align: :center)) do |dropdown|
              dropdown.with_dropdown_content do
                menu_html
              end
            end
          end

          # Dropdown that opens from top
          # @label Position Top
          def position_top
            render(Component.new(button_text: "Opens Top", position: :top, css_classes: "mt-32")) do |dropdown|
              dropdown.with_dropdown_content do
                menu_html
              end
            end
          end

          # Dropdown that opens from left
          # @label Position Left
          def position_left
            render(Component.new(button_text: "Opens Left", position: :left)) do |dropdown|
              dropdown.with_dropdown_content do
                menu_html
              end
            end
          end

          # Dropdown that opens from right
          # @label Position Right
          def position_right
            render(Component.new(button_text: "Opens Right", position: :right)) do |dropdown|
              dropdown.with_dropdown_content do
                menu_html
              end
            end
          end

          # Dropdown that opens on hover
          # @label Hover
          def hover
            render(Component.new(button_text: "Hover me", hover: true)) do |dropdown|
              dropdown.with_dropdown_content do
                menu_html
              end
            end
          end

          # Dropdown forced open
          # @label Force Open
          def force_open
            render(Component.new(button_text: "Always Open", open: true)) do |dropdown|
              dropdown.with_dropdown_content do
                menu_html
              end
            end
          end

          # Dropdown using CSS focus method
          # @label Focus Method
          def focus_method
            render(Component.new(button_text: "Focus Method", method: :focus)) do |dropdown|
              dropdown.with_dropdown_content do
                menu_html
              end
            end
          end

          # Dropdown with custom trigger
          # @label Custom Trigger
          def custom_trigger
            render(Component.new) do |dropdown|
              dropdown.with_trigger do
                '<span class="flex items-center gap-2">
                  <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" class="w-4 h-4 stroke-current">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7"></path>
                  </svg>
                  Custom
                </span>'.html_safe
              end
              dropdown.with_dropdown_content do
                menu_html
              end
            end
          end

          # Dropdown with card content
          # @label Card Content
          def card_content
            render(Component.new(button_text: "Info", align: :end)) do |dropdown|
              dropdown.with_dropdown_content do
                '<div class="card card-sm dropdown-content bg-base-100 rounded-box z-1 w-64 shadow">
                  <div class="card-body">
                    <h2 class="card-title">Need more info?</h2>
                    <p>Here is some helpful information!</p>
                  </div>
                </div>'.html_safe
              end
            end
          end

          private

          def menu_html
            '<ul class="menu dropdown-content bg-base-100 rounded-box z-1 w-52 p-2 shadow">
              <li><a>Item 1</a></li>
              <li><a>Item 2</a></li>
              <li><a>Item 3</a></li>
            </ul>'.html_safe
          end
        end
      end
    end
  end
end

