# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      module Status
        class StatusComponentPreview < ViewComponent::Preview
          # Basic status
          # @label Default
          def default
            render(Component.new)
          end

          # Extra small status
          # @label Size XS
          def size_xs
            render(Component.new(size: :xs, aria_label: "status"))
          end

          # Small status
          # @label Size SM
          def size_sm
            render(Component.new(size: :sm, aria_label: "status"))
          end

          # Medium status (default)
          # @label Size MD
          def size_md
            render(Component.new(size: :md, aria_label: "status"))
          end

          # Large status
          # @label Size LG
          def size_lg
            render(Component.new(size: :lg, aria_label: "status"))
          end

          # Extra large status
          # @label Size XL
          def size_xl
            render(Component.new(size: :xl, aria_label: "status"))
          end

          # Neutral color
          # @label Color Neutral
          def color_neutral
            render(Component.new(color: :neutral, aria_label: "status"))
          end

          # Primary color
          # @label Color Primary
          def color_primary
            render(Component.new(color: :primary, aria_label: "status"))
          end

          # Secondary color
          # @label Color Secondary
          def color_secondary
            render(Component.new(color: :secondary, aria_label: "status"))
          end

          # Accent color
          # @label Color Accent
          def color_accent
            render(Component.new(color: :accent, aria_label: "status"))
          end

          # Info color
          # @label Color Info
          def color_info
            render(Component.new(color: :info, aria_label: "info"))
          end

          # Success color
          # @label Color Success
          def color_success
            render(Component.new(color: :success, aria_label: "success"))
          end

          # Warning color
          # @label Color Warning
          def color_warning
            render(Component.new(color: :warning, aria_label: "warning"))
          end

          # Error color
          # @label Color Error
          def color_error
            render(Component.new(color: :error, aria_label: "error"))
          end

          # Status with ping animation
          # @label Ping Animation
          def ping_animation
            '<div class="inline-grid *:[grid-area:1/1]">
              '.html_safe +
            render(Component.new(color: :error, css_classes: "animate-ping")) +
            render(Component.new(color: :error)) +
            '</div> Server is down'.html_safe
          end

          # Status with bounce animation
          # @label Bounce Animation
          def bounce_animation
            render(Component.new(color: :info, css_classes: "animate-bounce")) +
            ' Unread messages'.html_safe
          end


          # Status with div tag
          # @label Div Tag
          def div_tag
            render(Component.new(tag: :div, aria_label: "status"))
          end
        end
      end
    end
  end
end

