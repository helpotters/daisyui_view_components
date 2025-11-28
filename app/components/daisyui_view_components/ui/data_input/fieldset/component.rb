# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataInput
      module Fieldset
        # Renders a fieldset component for grouping related form elements.
        #
        # Fieldset includes a fieldset-legend as a title and optional labels
        # as descriptions for form inputs.
        #
        # @example Basic fieldset with legend
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Fieldset::Component.new(
        #     legend: "Page title"
        #   ) do %>
        #     <input type="text" class="input" placeholder="My awesome page" />
        #     <p class="label">You can edit page title later on from settings</p>
        #   <% end %>
        #
        # @example Fieldset with border and background
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Fieldset::Component.new(
        #     legend: "Page title",
        #     bordered: true,
        #     bg: true
        #   ) do %>
        #     ...
        #   <% end %>
        #
        # @example Fieldset with multiple inputs
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Fieldset::Component.new(
        #     legend: "Page details",
        #     bordered: true
        #   ) do %>
        #     <label class="label">Title</label>
        #     <input type="text" class="input" placeholder="My awesome page" />
        #     <label class="label">Slug</label>
        #     <input type="text" class="input" placeholder="my-awesome-page" />
        #   <% end %>
        #
        # @see https://daisyui.com/components/fieldset/ DaisyUI Fieldset Documentation
        class Component < ApplicationComponent
          # @!attribute [r] legend
          #   @return [String, nil] The title/legend of the fieldset.
          option :legend, default: proc { nil }

          # @!attribute [r] bordered
          #   @return [Boolean] Whether to show a border.
          option :bordered, default: proc { false }

          # @!attribute [r] bg
          #   @return [Boolean] Whether to show a background.
          option :bg, default: proc { true }

          # @!attribute [r] rounded
          #   @return [Boolean] Whether to use rounded corners.
          option :rounded, default: proc { true }

          # @!attribute [r] padded
          #   @return [Boolean] Whether to add padding.
          option :padded, default: proc { true }

          # @!attribute [r] width
          #   @return [String, nil] Width class (e.g., "w-xs", "w-sm", "w-full").
          option :width, default: proc { nil }

          # @!attribute [r] disabled
          #   @return [Boolean] Whether the fieldset is disabled.
          option :disabled, default: proc { false }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the fieldset.
          option :css_classes, default: proc { "" }

          # @!attribute [r] legend_classes
          #   @return [String] Additional CSS classes for the legend.
          option :legend_classes, default: proc { "" }

          private

          # Builds the CSS class string for the fieldset container.
          #
          # @return [String] The combined CSS classes
          # @api private
          def fieldset_classes
            classes = ["fieldset"]
            classes << "bg-base-200" if bg
            classes << "border border-base-300" if bordered
            classes << "rounded-box" if rounded
            classes << "p-4" if padded
            classes << width if width.present?
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the CSS class string for the legend.
          #
          # @return [String] The combined CSS classes
          # @api private
          def legend_class_string
            classes = ["fieldset-legend"]
            classes << legend_classes unless legend_classes.empty?
            classes.compact.join(" ")
          end
        end
      end
    end
  end
end

