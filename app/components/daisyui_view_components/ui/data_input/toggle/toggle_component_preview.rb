# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataInput
      module Toggle
        class ToggleComponentPreview < ViewComponent::Preview
          # Basic toggle (switch)
          # @label Default
          def default
            render(Component.new(checked: true))
          end

          # Toggle with fieldset and label
          # @label With Fieldset
          def with_fieldset
            render(DaisyuiViewComponents::Ui::DataInput::Fieldset::Component.new(
              legend: "Login options",
              bordered: true,
              css_classes: "w-64"
            )) do |fieldset|
              '<label class="label">
                '.html_safe +
              render(Component.new(checked: true)) +
              'Remember me
              </label>'.html_safe
            end
          end

          # Toggle sizes
          # @label Sizes
          def sizes
            render do
              [
                render(Component.new(checked: true, size: :xs)),
                render(Component.new(checked: true, size: :sm)),
                render(Component.new(checked: true, size: :md)),
                render(Component.new(checked: true, size: :lg)),
                render(Component.new(checked: true, size: :xl))
              ].join("\n").html_safe
            end
          end

          # Toggle colors
          # @label Colors
          def colors
            render do
              [
                render(Component.new(checked: true, color: :primary)),
                render(Component.new(checked: true, color: :secondary)),
                render(Component.new(checked: true, color: :accent)),
                render(Component.new(checked: true, color: :neutral)),
                render(Component.new(checked: true, color: :info)),
                render(Component.new(checked: true, color: :success)),
                render(Component.new(checked: true, color: :warning)),
                render(Component.new(checked: true, color: :error))
              ].join("\n").html_safe
            end
          end

          # Disabled toggle
          # @label Disabled
          def disabled
            render do
              [
                render(Component.new(disabled: true)),
                render(Component.new(disabled: true, checked: true))
              ].join("\n").html_safe
            end
          end

          # Toggle with icons inside
          # @label With Icons
          def with_icons
            '<label class="toggle text-base-content">
              <input type="checkbox" />
              <svg aria-label="enabled" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                <g
                  stroke-linejoin="round"
                  stroke-linecap="round"
                  stroke-width="4"
                  fill="none"
                  stroke="currentColor"
                >
                  <path d="M20 6 9 17l-5-5"></path>
                </g>
              </svg>
              <svg
                aria-label="disabled"
                xmlns="http://www.w3.org/2000/svg"
                viewBox="0 0 24 24"
                fill="none"
                stroke="currentColor"
                stroke-width="4"
                stroke-linecap="round"
                stroke-linejoin="round"
              >
                <path d="M18 6 6 18" />
                <path d="m6 6 12 12" />
              </svg>
            </label>'.html_safe
          end

          # Toggle with custom colors
          # @label Custom Colors
          def custom_colors
            render(Component.new(
              checked: true,
              css_classes: "border-indigo-600 bg-indigo-500 checked:border-orange-500 checked:bg-orange-400 checked:text-orange-800"
            ))
          end

          # Indeterminate toggle (requires JS)
          # @label Indeterminate
          def indeterminate
            render(Component.new(id: "my-toggle", css_classes: "toggle"))
          end
        end
      end
    end
  end
end

