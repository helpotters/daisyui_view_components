# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Mockup
      module Code
        class CodeComponentPreview < ViewComponent::Preview
          # Basic code mockup with line prefix
          # @label Default
          def default
            render(Component.new(css_classes: "w-full")) do |code|
              code.with_line(prefix: "$", content: "npm i daisyui")
            end
          end

          # Multi-line code mockup
          # @label Multi Line
          def multi_line
            render(Component.new(css_classes: "w-full")) do |code|
              code.with_line(prefix: "$", content: "npm i daisyui")
              code.with_line(prefix: ">", css_classes: "text-warning", content: "installing...")
              code.with_line(prefix: ">", css_classes: "text-success", content: "Done!")
            end
          end

          # Highlighted line
          # @label Highlighted Line
          def highlighted_line
            render(Component.new(css_classes: "w-full")) do |code|
              code.with_line(prefix: "1", content: "npm i daisyui")
              code.with_line(prefix: "2", content: "installing...")
              code.with_line(prefix: "3", css_classes: "bg-warning text-warning-content", content: "Error!")
            end
          end

          # Long line that will scroll
          # @label Long Line
          def long_line
            render(Component.new(css_classes: "w-full")) do |code|
              code.with_line(prefix: "~", content: "Magnam dolore beatae necessitatibus nemopsum itaque sit. Et porro quae qui et et dolore ratione.")
            end
          end

          # Without prefix
          # @label Without Prefix
          def without_prefix
            render(Component.new(css_classes: "w-full")) do |code|
              code.with_line(content: "without prefix")
            end
          end

          # With color
          # @label With Color
          def with_color
            render(Component.new(css_classes: "bg-primary text-primary-content w-full")) do |code|
              code.with_line(content: "can be any color!")
            end
          end

          # Complex example with multiple lines and styling
          # @label Complex Example
          def complex_example
            render(Component.new(css_classes: "w-full")) do |code|
              code.with_line(prefix: "$", content: "git clone https://github.com/saadeghi/daisyui.git")
              code.with_line(prefix: ">", css_classes: "text-info", content: "Cloning into 'daisyui'...")
              code.with_line(prefix: ">", css_classes: "text-success", content: "remote: Counting objects: 1234, done.")
              code.with_line(prefix: ">", css_classes: "text-success", content: "remote: Compressing objects: 100% (567/567), done.")
              code.with_line(prefix: ">", css_classes: "text-warning", content: "Receiving objects: 50% (617/1234)")
              code.with_line(prefix: ">", css_classes: "text-success", content: "Receiving objects: 100% (1234/1234), done.")
            end
          end
        end
      end
    end
  end
end

