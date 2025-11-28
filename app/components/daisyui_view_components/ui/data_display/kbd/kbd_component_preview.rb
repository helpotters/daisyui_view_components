# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      module Kbd
        class KbdComponentPreview < ViewComponent::Preview
          # Basic keyboard key
          # @label Default
          def default
            render(Component.new) do
              "K"
            end
          end

          # All sizes
          # @label Sizes
          def sizes
            render do
              [
                render(Component.new(size: :xs)) { "Xsmall" },
                render(Component.new(size: :sm)) { "Small" },
                render(Component.new(size: :md)) { "Medium" },
                render(Component.new(size: :lg)) { "Large" },
                render(Component.new(size: :xl)) { "Xlarge" }
              ].join(" ").html_safe
            end
          end

          # Keyboard key in text
          # @label In Text
          def in_text
            'Press '.html_safe +
            render(Component.new(size: :sm)) { "F" } +
            ' to pay respects.'.html_safe
          end

          # Key combination
          # @label Key Combination
          def key_combination
            render(Component.new) { "ctrl" } +
            ' + '.html_safe +
            render(Component.new) { "shift" } +
            ' + '.html_safe +
            render(Component.new) { "del" }
          end

          # Function keys (Mac style)
          # @label Function Keys
          def function_keys
            render do
              [
                render(Component.new) { "⌘" },
                render(Component.new) { "⌥" },
                render(Component.new) { "⇧" },
                render(Component.new) { "⌃" }
              ].join(" ").html_safe
            end
          end

          # Arrow keys
          # @label Arrow Keys
          def arrow_keys
            '<div class="flex w-full justify-center">
              '.html_safe +
            render(Component.new) { "▲" } +
            '</div>
            <div class="flex w-full justify-center gap-12">
              '.html_safe +
            render(Component.new) { "◀︎" } +
            ' '.html_safe +
            render(Component.new) { "▶︎" } +
            '</div>
            <div class="flex w-full justify-center">
              '.html_safe +
            render(Component.new) { "▼" } +
            '</div>'.html_safe
          end

          # Common shortcuts
          # @label Common Shortcuts
          def common_shortcuts
            render do
              [
                render(Component.new(size: :sm)) { "⌘" } + ' + '.html_safe + render(Component.new(size: :sm)) { "K" },
                render(Component.new(size: :sm)) { "⌘" } + ' + '.html_safe + render(Component.new(size: :sm)) { "S" },
                render(Component.new(size: :sm)) { "Ctrl" } + ' + '.html_safe + render(Component.new(size: :sm)) { "C" },
                render(Component.new(size: :sm)) { "Ctrl" } + ' + '.html_safe + render(Component.new(size: :sm)) { "V" }
              ].join("<br/>").html_safe
            end
          end
        end
      end
    end
  end
end

