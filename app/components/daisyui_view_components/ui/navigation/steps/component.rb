# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Navigation
      # Steps component module for showing a list of steps in a process.
      #
      # Steps can be used to show a list of steps in a process. Each step can have
      # a color variant and an optional icon.
      module Steps
        # Renders a Steps component for displaying a process flow.
        #
        # The steps component supports horizontal and vertical layouts, responsive
        # layouts, and each step can have a color variant and optional icon.
        #
        # @example Basic horizontal steps
        #   <%= render DaisyuiViewComponents::Ui::Navigation::Steps::Component.new do |steps| %>
        #     <% steps.with_item(color: :primary) { "Register" } %>
        #     <% steps.with_item(color: :primary) { "Choose plan" } %>
        #     <% steps.with_item { "Purchase" } %>
        #     <% steps.with_item { "Receive Product" } %>
        #   <% end %>
        #
        # @example Vertical steps
        #   <%= render DaisyuiViewComponents::Ui::Navigation::Steps::Component.new(
        #     direction: :vertical
        #   ) do |steps| %>
        #     <% steps.with_item(color: :primary) { "Register" } %>
        #     <% steps.with_item(color: :primary) { "Choose plan" } %>
        #     <% steps.with_item { "Purchase" } %>
        #   <% end %>
        #
        # @example Steps with icons
        #   <%= render DaisyuiViewComponents::Ui::Navigation::Steps::Component.new do |steps| %>
        #     <% steps.with_item(color: :neutral) do |step| %>
        #       <% step.with_icon { "😕" } %>
        #       Step 1
        #     <% end %>
        #     <% steps.with_item(color: :neutral) do |step| %>
        #       <% step.with_icon { "😃" } %>
        #       Step 2
        #     <% end %>
        #   <% end %>
        #
        # @see https://daisyui.com/components/steps/ DaisyUI Steps Documentation
        class Component < ApplicationComponent
          # Slot for step items
          renders_many :items, lambda { |color: nil, css_classes: "", **options|
            StepItem.new(
              color: color,
              css_classes: css_classes,
              **options
            )
          }

          # @!attribute [r] direction
          #   @return [Symbol, nil] Direction of the steps layout.
          #     Valid values: :vertical, :horizontal.
          #     :vertical is the default when nil.
          option :direction, default: proc { nil }, type: proc { |v|
            %i[vertical horizontal].include?(v) ? v : nil
          }

          # @!attribute [r] responsive_direction
          #   @return [String, nil] Responsive direction classes (e.g., "steps-vertical lg:steps-horizontal").
          #     When provided, overrides the direction option.
          option :responsive_direction, default: proc { nil }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the steps container.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the steps container.
          #
          # @return [String] The combined CSS classes
          # @api private
          def steps_classes
            classes = ["steps"]

            if responsive_direction.present?
              # Use responsive direction classes directly
              classes << responsive_direction.split(" ")
            elsif direction
              classes << "steps-#{direction}"
            end
            # If neither is set, default is vertical (no class needed for vertical)

            classes << css_classes unless css_classes.empty?
            classes.flatten.compact.join(" ")
          end
        end

        # Individual step item component.
        #
        # Represents a single step in the steps list.
        class StepItem < ApplicationComponent
          # Slot for step icon
          renders_one :icon

          # @!attribute [r] color
          #   @return [Symbol, nil] The color variant of the step.
          #     Valid values: :neutral, :primary, :secondary, :accent,
          #     :info, :success, :warning, :error. When nil, default styling is used.
          option :color, default: proc { nil }, type: proc { |v|
            %i[neutral primary secondary accent info success warning error].include?(v) ? v : nil
          }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the step item.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the step item.
          #
          # @return [String] The combined CSS classes
          # @api private
          def step_classes
            classes = ["step"]
            classes << "step-#{color}" if color
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end
        end
      end
    end
  end
end

