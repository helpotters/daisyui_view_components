# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Navigation
      module Steps
        class StepsComponentPreview < ViewComponent::Preview
          # Basic horizontal steps
          # @label Default
          def default
            render(Component.new) do |steps|
              steps.with_item(color: :primary) { "Register" }
              steps.with_item(color: :primary) { "Choose plan" }
              steps.with_item { "Purchase" }
              steps.with_item { "Receive Product" }
            end
          end

          # Vertical steps
          # @label Vertical
          def vertical
            render(Component.new(direction: :vertical)) do |steps|
              steps.with_item(color: :primary) { "Register" }
              steps.with_item(color: :primary) { "Choose plan" }
              steps.with_item { "Purchase" }
              steps.with_item { "Receive Product" }
            end
          end

          # Horizontal steps
          # @label Horizontal
          def horizontal
            render(Component.new(direction: :horizontal)) do |steps|
              steps.with_item(color: :primary) { "Register" }
              steps.with_item(color: :primary) { "Choose plan" }
              steps.with_item { "Purchase" }
              steps.with_item { "Receive Product" }
            end
          end

          # Responsive steps (vertical on small, horizontal on large)
          # @label Responsive
          def responsive
            render(Component.new(
              responsive_direction: "steps-vertical lg:steps-horizontal"
            )) do |steps|
              steps.with_item(color: :primary) { "Register" }
              steps.with_item(color: :primary) { "Choose plan" }
              steps.with_item { "Purchase" }
              steps.with_item { "Receive Product" }
            end
          end

          # Steps with icons
          # @label With Icons
          def with_icons
            render(Component.new) do |steps|
              steps.with_item(color: :neutral) do |step|
                step.with_icon { "😕" }
                "Step 1"
              end
              steps.with_item(color: :neutral) do |step|
                step.with_icon { "😃" }
                "Step 2"
              end
              steps.with_item do |step|
                step.with_icon { "😍" }
                "Step 3"
              end
            end
          end

          # Steps with different colors
          # @label With Colors
          def with_colors
            render(Component.new) do |steps|
              steps.with_item(color: :primary) { "Step 1" }
              steps.with_item(color: :secondary) { "Step 2" }
              steps.with_item(color: :accent) { "Step 3" }
              steps.with_item(color: :info) { "Step 4" }
              steps.with_item(color: :success) { "Step 5" }
              steps.with_item(color: :warning) { "Step 6" }
              steps.with_item(color: :error) { "Step 7" }
              steps.with_item(color: :neutral) { "Step 8" }
            end
          end

          # Steps with mixed states
          # @label Mixed States
          def mixed_states
            render(Component.new) do |steps|
              steps.with_item(color: :primary) { "Completed" }
              steps.with_item(color: :primary) { "In Progress" }
              steps.with_item(color: :warning) { "Pending" }
              steps.with_item { "Not Started" }
            end
          end

          # Long horizontal steps (with overflow)
          # @label Long Steps
          def long_steps
            render(Component.new(css_classes: "overflow-x-auto")) do |steps|
              steps.with_item { "start" }
              steps.with_item(color: :secondary) { "2" }
              steps.with_item(color: :secondary) { "3" }
              steps.with_item(color: :secondary) { "4" }
              steps.with_item { "5" }
              steps.with_item(color: :accent) { "6" }
              steps.with_item(color: :accent) { "7" }
              steps.with_item { "8" }
              steps.with_item(color: :error) { "9" }
              steps.with_item(color: :error) { "10" }
              steps.with_item { "11" }
              steps.with_item { "12" }
              steps.with_item(color: :warning) { "13" }
              steps.with_item(color: :warning) { "14" }
              steps.with_item { "15" }
              steps.with_item(color: :neutral) { "16" }
              steps.with_item(color: :neutral) { "17" }
              steps.with_item(color: :neutral) { "18" }
              steps.with_item(color: :neutral) { "19" }
              steps.with_item(color: :neutral) { "20" }
              steps.with_item(color: :neutral) { "21" }
              steps.with_item(color: :neutral) { "22" }
              steps.with_item(color: :neutral) { "23" }
              steps.with_item(color: :neutral) { "end" }
            end
          end
        end
      end
    end
  end
end

