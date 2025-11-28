# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Actions
      module Fab
        # Renders a FAB (Floating Action Button) with Speed Dial buttons.
        #
        # FAB stays in the bottom corner of screen. Clicking or focusing it
        # shows additional buttons in a vertical arrangement or a flower shape
        # (quarter circle).
        #
        # @example Basic FAB with speed dial buttons
        #   <%= render DaisyuiViewComponents::Ui::Actions::Fab::Component.new do |fab| %>
        #     <% fab.with_trigger do %>
        #       <svg>...</svg>
        #     <% end %>
        #     <% fab.with_action do %>
        #       <button class="btn btn-lg btn-circle">A</button>
        #     <% end %>
        #     <% fab.with_action do %>
        #       <button class="btn btn-lg btn-circle">B</button>
        #     <% end %>
        #   <% end %>
        #
        # @example FAB with flower layout
        #   <%= render DaisyuiViewComponents::Ui::Actions::Fab::Component.new(
        #     flower: true
        #   ) do |fab| %>
        #     ...
        #   <% end %>
        #
        # @example FAB with main action button
        #   <%= render DaisyuiViewComponents::Ui::Actions::Fab::Component.new do |fab| %>
        #     <% fab.with_trigger { "+" } %>
        #     <% fab.with_main_action do %>
        #       <button class="btn btn-circle btn-lg btn-success">✓</button>
        #     <% end %>
        #     ...
        #   <% end %>
        #
        # @see https://daisyui.com/components/fab/ DaisyUI FAB Documentation
        class Component < ApplicationComponent
          # Slot for the main trigger button content
          renders_one :trigger

          # Slot for the close button (optional)
          renders_one :close_button

          # Slot for the main action button (shows when open, optional)
          renders_one :main_action

          # Slots for speed dial action buttons
          renders_many :actions

          # @!attribute [r] flower
          #   @return [Boolean] Whether to use flower/quarter-circle layout.
          option :flower, default: proc { false }

          # @!attribute [r] trigger_text
          #   @return [String, nil] Text for the trigger button (if not using slot).
          option :trigger_text, default: proc { nil }

          # @!attribute [r] trigger_color
          #   @return [Symbol, nil] Color for the trigger button.
          #     Valid values: :primary, :secondary, :accent, :info, :success, :warning, :error
          option :trigger_color, default: proc { :primary }, type: proc { |v|
            %i[primary secondary accent info success warning error neutral].include?(v) ? v : :primary
          }

          # @!attribute [r] size
          #   @return [Symbol] Size for buttons.
          #     Valid values: :xs, :sm, :md, :lg, :xl
          option :size, default: proc { :lg }, type: proc { |v|
            %i[xs sm md lg xl].include?(v) ? v : :lg
          }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the FAB container.
          option :css_classes, default: proc { "" }

          # @!attribute [r] trigger_classes
          #   @return [String] Additional CSS classes for the trigger button.
          option :trigger_classes, default: proc { "" }

          private

          # Builds the CSS class string for the FAB container.
          #
          # @return [String] The combined CSS classes
          # @api private
          def fab_classes
            classes = ["fab"]
            classes << "fab-flower" if flower
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the CSS class string for the trigger button.
          #
          # @return [String] The combined CSS classes
          # @api private
          def trigger_button_classes
            classes = ["btn", "btn-circle"]
            classes << "btn-#{size}" if size
            classes << "btn-#{trigger_color}" if trigger_color
            classes << trigger_classes unless trigger_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the CSS class string for action buttons.
          #
          # @return [String] The combined CSS classes
          # @api private
          def action_button_classes
            classes = ["btn", "btn-circle"]
            classes << "btn-#{size}" if size
            classes.compact.join(" ")
          end

          # Whether we have a trigger
          #
          # @return [Boolean]
          # @api private
          def has_trigger?
            trigger? || trigger_text.present?
          end
        end
      end
    end
  end
end

