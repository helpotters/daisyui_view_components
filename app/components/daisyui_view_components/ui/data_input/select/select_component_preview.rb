# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataInput
      module Select
        class SelectComponentPreview < ViewComponent::Preview
          # Basic select
          # @label Default
          def default
            render(Component.new) do |select|
              select.with_option(content: "Pick a color", disabled: true, selected: true)
              select.with_option(content: "Crimson")
              select.with_option(content: "Amber")
              select.with_option(content: "Velvet")
            end
          end

          # Ghost style (no background)
          # @label Ghost
          def ghost
            render(Component.new(ghost: true)) do |select|
              select.with_option(content: "Pick a font", disabled: true, selected: true)
              select.with_option(content: "Inter")
              select.with_option(content: "Poppins")
              select.with_option(content: "Raleway")
            end
          end

          # Primary color
          # @label Color Primary
          def color_primary
            render(Component.new(color: :primary)) do |select|
              select.with_option(content: "Pick a text editor", disabled: true, selected: true)
              select.with_option(content: "VScode")
              select.with_option(content: "VScode fork")
              select.with_option(content: "Another VScode fork")
            end
          end

          # Secondary color
          # @label Color Secondary
          def color_secondary
            render(Component.new(color: :secondary)) do |select|
              select.with_option(content: "Pick a language", disabled: true, selected: true)
              select.with_option(content: "Zig")
              select.with_option(content: "Go")
              select.with_option(content: "Rust")
            end
          end

          # Accent color
          # @label Color Accent
          def color_accent
            render(Component.new(color: :accent)) do |select|
              select.with_option(content: "Color scheme", disabled: true, selected: true)
              select.with_option(content: "Light mode")
              select.with_option(content: "Dark mode")
            end
          end

          # Success color
          # @label Color Success
          def color_success
            render(Component.new(color: :success)) do |select|
              select.with_option(content: "Status", disabled: true, selected: true)
              select.with_option(content: "Active")
              select.with_option(content: "Pending")
            end
          end

          # Warning color
          # @label Color Warning
          def color_warning
            render(Component.new(color: :warning)) do |select|
              select.with_option(content: "Priority", disabled: true, selected: true)
              select.with_option(content: "High")
              select.with_option(content: "Medium")
            end
          end

          # Info color
          # @label Color Info
          def color_info
            render(Component.new(color: :info)) do |select|
              select.with_option(content: "Information", disabled: true, selected: true)
              select.with_option(content: "Option 1")
              select.with_option(content: "Option 2")
            end
          end

          # Error color
          # @label Color Error
          def color_error
            render(Component.new(color: :error)) do |select|
              select.with_option(content: "Error level", disabled: true, selected: true)
              select.with_option(content: "Critical")
              select.with_option(content: "Warning")
            end
          end

          # Extra small size
          # @label Size XS
          def size_xs
            render(Component.new(size: :xs)) do |select|
              select.with_option(content: "Xsmall", disabled: true, selected: true)
              select.with_option(content: "Xsmall Apple")
              select.with_option(content: "Xsmall Orange")
            end
          end

          # Small size
          # @label Size SM
          def size_sm
            render(Component.new(size: :sm)) do |select|
              select.with_option(content: "Small", disabled: true, selected: true)
              select.with_option(content: "Small Apple")
              select.with_option(content: "Small Orange")
            end
          end

          # Medium size (default)
          # @label Size MD
          def size_md
            render(Component.new(size: :md)) do |select|
              select.with_option(content: "Medium", disabled: true, selected: true)
              select.with_option(content: "Medium Apple")
              select.with_option(content: "Medium Orange")
            end
          end

          # Large size
          # @label Size LG
          def size_lg
            render(Component.new(size: :lg)) do |select|
              select.with_option(content: "Large", disabled: true, selected: true)
              select.with_option(content: "Large Apple")
              select.with_option(content: "Large Orange")
            end
          end

          # Extra large size
          # @label Size XL
          def size_xl
            render(Component.new(size: :xl)) do |select|
              select.with_option(content: "Xlarge", disabled: true, selected: true)
              select.with_option(content: "Xlarge Apple")
              select.with_option(content: "Xlarge Orange")
            end
          end

          # Disabled select
          # @label Disabled
          def disabled
            render(Component.new(disabled: true)) do |select|
              select.with_option(content: "You can't touch this")
            end
          end

          # Select with OS native style
          # @label Appearance None
          def appearance_none
            render(Component.new(appearance_none: true)) do |select|
              select.with_option(content: "Pick a color", disabled: true, selected: true)
              select.with_option(content: "Crimson")
              select.with_option(content: "Amber")
              select.with_option(content: "Velvet")
            end
          end

          # Select with form attributes
          # @label Form Integration
          def form_integration
            render(Component.new(
              name: "browser",
              id: "browser-select"
            )) do |select|
              select.with_option(content: "Pick a browser", disabled: true, selected: true)
              select.with_option(content: "Chrome", value: "chrome")
              select.with_option(content: "FireFox", value: "firefox")
              select.with_option(content: "Safari", value: "safari")
            end
          end
        end
      end
    end
  end
end
