# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      module Collapse
        class CollapseComponentPreview < ViewComponent::Preview
          # Basic collapse with focus interaction
          # @label Default (Focus)
          def default
            render(Component.new(
              title: "How do I create an account?",
              content: "Click the \"Sign Up\" button in the top right corner and follow the registration process."
            ))
          end

          # Collapse with checkbox interaction (toggle)
          # @label Checkbox
          def checkbox
            render(Component.new(
              title: "How do I create an account?",
              content: "Click the \"Sign Up\" button in the top right corner and follow the registration process.",
              interaction: :checkbox
            ))
          end

          # Collapse using details/summary (SEO-friendly)
          # @label Details/Summary
          def details
            render(Component.new(
              title: "How do I create an account?",
              content: "Click the \"Sign Up\" button in the top right corner and follow the registration process.",
              interaction: :details
            ))
          end

          # Collapse with arrow icon
          # @label Arrow Icon
          def arrow_icon
            render(Component.new(
              title: "How do I create an account?",
              content: "Click the \"Sign Up\" button in the top right corner and follow the registration process.",
              icon: :arrow
            ))
          end

          # Collapse with plus/minus icon
          # @label Plus Icon
          def plus_icon
            render(Component.new(
              title: "How do I create an account?",
              content: "Click the \"Sign Up\" button in the top right corner and follow the registration process.",
              icon: :plus
            ))
          end

          # Force open collapse
          # @label Force Open
          def force_open
            render(Component.new(
              title: "I have collapse-open class",
              content: "Click the \"Sign Up\" button in the top right corner and follow the registration process.",
              state: :open,
              icon: :arrow
            ))
          end

          # Force closed collapse
          # @label Force Close
          def force_close
            render(Component.new(
              title: "I have collapse-close class",
              content: "Click the \"Sign Up\" button in the top right corner and follow the registration process.",
              state: :close,
              icon: :arrow
            ))
          end

          # Collapse without border and background
          # @label No Border/Background
          def no_border
            render(Component.new(
              title: "How do I create an account?",
              content: "Click the \"Sign Up\" button in the top right corner and follow the registration process.",
              bordered: false,
              bg: false
            ))
          end

          # Collapse with checkbox initially checked
          # @label Initially Open (Checkbox)
          def initially_open
            render(Component.new(
              title: "This collapse starts open",
              content: "The content is visible by default because checked is true.",
              interaction: :checkbox,
              checked: true,
              icon: :arrow
            ))
          end

          # Details collapse initially open
          # @label Initially Open (Details)
          def details_open
            render(Component.new(
              title: "This details collapse starts open",
              content: "The content is visible by default because checked is true.",
              interaction: :details,
              checked: true
            ))
          end
        end
      end
    end
  end
end

