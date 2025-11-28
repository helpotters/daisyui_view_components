# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataInput
      module FileInput
        class FileInputComponentPreview < ViewComponent::Preview
          # Basic file input
          # @label Default
          def default
            render(Component.new)
          end

          # Ghost style file input
          # @label Ghost
          def ghost
            render(Component.new(ghost: true))
          end

          # Extra small file input
          # @label Size XS
          def size_xs
            render(Component.new(size: :xs))
          end

          # Small file input
          # @label Size SM
          def size_sm
            render(Component.new(size: :sm))
          end

          # Large file input
          # @label Size LG
          def size_lg
            render(Component.new(size: :lg))
          end

          # Extra large file input
          # @label Size XL
          def size_xl
            render(Component.new(size: :xl))
          end

          # Primary color file input
          # @label Primary
          def primary
            render(Component.new(color: :primary))
          end

          # Secondary color file input
          # @label Secondary
          def secondary
            render(Component.new(color: :secondary))
          end

          # Accent color file input
          # @label Accent
          def accent
            render(Component.new(color: :accent))
          end

          # Success color file input
          # @label Success
          def success
            render(Component.new(color: :success))
          end

          # Warning color file input
          # @label Warning
          def warning
            render(Component.new(color: :warning))
          end

          # Error color file input
          # @label Error
          def error
            render(Component.new(color: :error))
          end

          # File input with accept filter for images
          # @label Accept Images
          def accept_images
            render(Component.new(accept: "image/*", name: "image"))
          end

          # File input for multiple files
          # @label Multiple
          def multiple
            render(Component.new(multiple: true, name: "files[]"))
          end

          # Disabled file input
          # @label Disabled
          def disabled
            render(Component.new(disabled: true))
          end

          # Required file input
          # @label Required
          def required
            render(Component.new(required: true, name: "document"))
          end
        end
      end
    end
  end
end
