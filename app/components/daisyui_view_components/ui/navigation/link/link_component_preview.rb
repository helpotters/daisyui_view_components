# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Navigation
      module Link
        class LinkComponentPreview < ViewComponent::Preview
          # Basic link
          # @label Default
          def default
            render(Component.new(href: "#", text: "Click me"))
          end

          # Link in paragraph text
          # @label In Text
          def in_text
            '<p>
              Tailwind CSS resets the style of links by default.
              <br />
              Add "link" class to make it look like a
              '.html_safe +
            render(Component.new(href: "#", text: "normal link")) +
            ' again.
            </p>'.html_safe
          end

          # Primary color link
          # @label Primary
          def primary
            render(Component.new(href: "#", text: "Click me", color: :primary))
          end

          # Secondary color link
          # @label Secondary
          def secondary
            render(Component.new(href: "#", text: "Click me", color: :secondary))
          end

          # Accent color link
          # @label Accent
          def accent
            render(Component.new(href: "#", text: "Click me", color: :accent))
          end

          # Success color link
          # @label Success
          def success
            render(Component.new(href: "#", text: "Click me", color: :success))
          end

          # Info color link
          # @label Info
          def info
            render(Component.new(href: "#", text: "Click me", color: :info))
          end

          # Warning color link
          # @label Warning
          def warning
            render(Component.new(href: "#", text: "Click me", color: :warning))
          end

          # Error color link
          # @label Error
          def error
            render(Component.new(href: "#", text: "Click me", color: :error))
          end

          # Neutral color link
          # @label Neutral
          def neutral
            render(Component.new(href: "#", text: "Click me", color: :neutral))
          end

          # Link with hover style (underline only on hover)
          # @label Hover Style
          def hover_style
            render(Component.new(href: "#", text: "Click me", hover: true))
          end

          # Link with content block
          # @label With Content
          def with_content
            render(Component.new(href: "#")) do
              "Click me"
            end
          end

          # Link with target blank
          # @label External Link
          def external_link
            render(Component.new(
              href: "https://daisyui.com",
              text: "Visit daisyUI",
              target: "_blank",
              rel: "noopener noreferrer"
            ))
          end

          # Multiple links with different colors
          # @label All Colors
          def all_colors
            render do
              [
                render(Component.new(href: "#", text: "Neutral", color: :neutral)),
                render(Component.new(href: "#", text: "Primary", color: :primary)),
                render(Component.new(href: "#", text: "Secondary", color: :secondary)),
                render(Component.new(href: "#", text: "Accent", color: :accent)),
                render(Component.new(href: "#", text: "Success", color: :success)),
                render(Component.new(href: "#", text: "Info", color: :info)),
                render(Component.new(href: "#", text: "Warning", color: :warning)),
                render(Component.new(href: "#", text: "Error", color: :error))
              ].join(" | ").html_safe
            end
          end
        end
      end
    end
  end
end

