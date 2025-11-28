# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataInput
      module InputField
        class InputFieldComponentPreview < ViewComponent::Preview
          # Basic text input
          # @label Default
          def default
            render(Component.new(placeholder: "Type here"))
          end

          # Text input with bordered style
          # @label Bordered
          def bordered
            render(Component.new(placeholder: "Type here", bordered: true))
          end

          # Ghost style input
          # @label Ghost
          def ghost
            render(Component.new(placeholder: "Type here", ghost: true))
          end

          # Input sizes
          # @label Sizes
          def sizes
            render do
              [
                render(Component.new(placeholder: "Extra small", size: :xs)),
                render(Component.new(placeholder: "Small", size: :sm)),
                render(Component.new(placeholder: "Medium (default)", size: :md)),
                render(Component.new(placeholder: "Large", size: :lg)),
                render(Component.new(placeholder: "Extra large", size: :xl))
              ].join("\n").html_safe
            end
          end

          # Input colors
          # @label Colors
          def colors
            render do
              [
                render(Component.new(placeholder: "Neutral", color: :neutral, bordered: true)),
                render(Component.new(placeholder: "Primary", color: :primary, bordered: true)),
                render(Component.new(placeholder: "Secondary", color: :secondary, bordered: true)),
                render(Component.new(placeholder: "Accent", color: :accent, bordered: true)),
                render(Component.new(placeholder: "Info", color: :info, bordered: true)),
                render(Component.new(placeholder: "Success", color: :success, bordered: true)),
                render(Component.new(placeholder: "Warning", color: :warning, bordered: true)),
                render(Component.new(placeholder: "Error", color: :error, bordered: true))
              ].join("\n").html_safe
            end
          end

          # Input with wrapper and search icon
          # @label With Icon (Search)
          def with_icon_search
            render(Component.new(placeholder: "Search", type: "search", css_classes: "input")) do
              '<svg class="h-[1em] opacity-50" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                <g stroke-linejoin="round" stroke-linecap="round" stroke-width="2.5" fill="none" stroke="currentColor">
                  <circle cx="11" cy="11" r="8"></circle>
                  <path d="m21 21-4.3-4.3"></path>
                </g>
              </svg>
              <input type="search" class="grow" placeholder="Search" />'.html_safe
            end
          end

          # Input with wrapper, icon, and keyboard shortcuts
          # @label With Icon and Kbd
          def with_icon_and_kbd
            render(Component.new(css_classes: "input")) do
              '<svg class="h-[1em] opacity-50" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                <g stroke-linejoin="round" stroke-linecap="round" stroke-width="2.5" fill="none" stroke="currentColor">
                  <circle cx="11" cy="11" r="8"></circle>
                  <path d="m21 21-4.3-4.3"></path>
                </g>
              </svg>
              <input type="search" class="grow" placeholder="Search" />
              <kbd class="kbd kbd-sm">⌘</kbd>
              <kbd class="kbd kbd-sm">K</kbd>'.html_safe
            end
          end

          # Input with wrapper, text label, and badge
          # @label With Label and Badge
          def with_label_and_badge
            render(Component.new(css_classes: "input")) do
              'Path
              <input type="text" class="grow" placeholder="src/app/" />
              <span class="badge badge-neutral badge-xs">Optional</span>'.html_safe
            end
          end

          # Email input
          # @label Email
          def email
            render(Component.new(type: "email", placeholder: "Email", bordered: true))
          end

          # Password input
          # @label Password
          def password
            render(Component.new(type: "password", placeholder: "Password", bordered: true))
          end

          # Phone input with validator
          # @label Phone with Validator
          def phone_with_validator
            render(Component.new(
              type: "tel",
              placeholder: "Phone",
              pattern: "[0-9]*",
              minlength: 10,
              maxlength: 10,
              title: "Must be 10 digits",
              bordered: true,
              input_css_classes: "tabular-nums"
            ))
          end

          # URL input with validator and icon
          # @label URL with Validator
          def url_with_validator
            render(Component.new(
              type: "url",
              placeholder: "https://",
              value: "https://",
              pattern: "^(https?://)?([a-zA-Z0-9]([a-zA-Z0-9\\-].*[a-zA-Z0-9])?\\.)+[a-zA-Z].*$",
              title: "Must be valid URL",
              validator: true,
              css_classes: "input validator"
            )) do
              '<svg class="h-[1em] opacity-50" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                <g stroke-linejoin="round" stroke-linecap="round" stroke-width="2.5" fill="none" stroke="currentColor">
                  <path d="M10 13a5 5 0 0 0 7.54.54l3-3a5 5 0 0 0-7.07-7.07l-1.72 1.71"></path>
                  <path d="M14 11a5 5 0 0 0-7.54-.54l-3 3a5 5 0 0 0 7.07 7.07l1.71-1.71"></path>
                </g>
              </svg>
              <input type="url" required placeholder="https://" value="https://" pattern="^(https?://)?([a-zA-Z0-9]([a-zA-Z0-9\\-].*[a-zA-Z0-9])?\\.)+[a-zA-Z].*$" title="Must be valid URL" class="grow" />'.html_safe
            end
          end

          # Disabled input
          # @label Disabled
          def disabled
            render(Component.new(placeholder: "Disabled input", disabled: true, bordered: true))
          end

          # Readonly input
          # @label Readonly
          def readonly
            render(Component.new(value: "Readonly value", readonly: true, bordered: true))
          end

          # Required input
          # @label Required
          def required
            render(Component.new(placeholder: "Required field", required: true, bordered: true))
          end
        end
      end
    end
  end
end

