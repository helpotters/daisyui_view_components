# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Feedback
      module Tooltip
        class TooltipComponentPreview < ViewComponent::Preview
          # Basic tooltip with text
          # @label Default
          def default
            render(Component.new(tip: "hello")) do
              '<button class="btn">Hover me</button>'.html_safe
            end
          end

          # Tooltip with custom content
          # @label With Custom Content
          def with_custom_content
            render(Component.new) do |tooltip|
              tooltip.with_tooltip_content do
                '<div class="animate-bounce text-orange-400 -rotate-10 text-2xl font-black">Wow!</div>'.html_safe
              end
              '<button class="btn">Hover me</button>'.html_safe
            end
          end

          # Force open tooltip
          # @label Force Open
          def force_open
            render(Component.new(tip: "hello", open: true)) do
              '<button class="btn">Force open</button>'.html_safe
            end
          end

          # Tooltip on top (default)
          # @label Top
          def top
            render(Component.new(tip: "hello", placement: :top, open: true)) do
              '<button class="btn">Top</button>'.html_safe
            end
          end

          # Tooltip on bottom
          # @label Bottom
          def bottom
            render(Component.new(tip: "hello", placement: :bottom, open: true)) do
              '<button class="btn">Bottom</button>'.html_safe
            end
          end

          # Tooltip on left
          # @label Left
          def left
            render(Component.new(tip: "hello", placement: :left, open: true)) do
              '<button class="btn">Left</button>'.html_safe
            end
          end

          # Tooltip on right
          # @label Right
          def right
            render(Component.new(tip: "hello", placement: :right, open: true)) do
              '<button class="btn">Right</button>'.html_safe
            end
          end

          # Neutral color tooltip
          # @label Color Neutral
          def color_neutral
            render(Component.new(tip: "neutral", color: :neutral, open: true)) do
              '<button class="btn btn-neutral">neutral</button>'.html_safe
            end
          end

          # Primary color tooltip
          # @label Color Primary
          def color_primary
            render(Component.new(tip: "primary", color: :primary, open: true)) do
              '<button class="btn btn-primary">primary</button>'.html_safe
            end
          end

          # Secondary color tooltip
          # @label Color Secondary
          def color_secondary
            render(Component.new(tip: "secondary", color: :secondary, open: true)) do
              '<button class="btn btn-secondary">secondary</button>'.html_safe
            end
          end

          # Accent color tooltip
          # @label Color Accent
          def color_accent
            render(Component.new(tip: "accent", color: :accent, open: true)) do
              '<button class="btn btn-accent">accent</button>'.html_safe
            end
          end

          # Info color tooltip
          # @label Color Info
          def color_info
            render(Component.new(tip: "info", color: :info, open: true)) do
              '<button class="btn btn-info">info</button>'.html_safe
            end
          end

          # Success color tooltip
          # @label Color Success
          def color_success
            render(Component.new(tip: "success", color: :success, open: true)) do
              '<button class="btn btn-success">success</button>'.html_safe
            end
          end

          # Warning color tooltip
          # @label Color Warning
          def color_warning
            render(Component.new(tip: "warning", color: :warning, open: true)) do
              '<button class="btn btn-warning">warning</button>'.html_safe
            end
          end

          # Error color tooltip
          # @label Color Error
          def color_error
            render(Component.new(tip: "error", color: :error, open: true)) do
              '<button class="btn btn-error">error</button>'.html_safe
            end
          end

          # Responsive tooltip (only show for large screen)
          # @label Responsive
          def responsive
            render(Component.new(tip: "hello", css_classes: "lg:tooltip")) do
              '<button class="btn">Hover me</button>'.html_safe
            end
          end
        end
      end
    end
  end
end

