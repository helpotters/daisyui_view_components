# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataInput
      module Label
        # Renders a Label component for providing a name or title for an input field.
        #
        # Can be used as a regular label (span with label class) or as a floating label
        # (label wrapper with floating-label class).
        #
        # @example Regular label before input
        #   <label class="input">
        #     <%= render DaisyuiViewComponents::Ui::DataInput::Label::Component.new("https://") %>
        #     <input type="text" placeholder="URL" />
        #   </label>
        #
        # @example Regular label after input
        #   <label class="input">
        #     <input type="text" placeholder="domain name" />
        #     <%= render DaisyuiViewComponents::Ui::DataInput::Label::Component.new(".com") %>
        #   </label>
        #
        # @example Floating label
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Label::Component.new(
        #     "Your Email",
        #     floating: true
        #   ) do %>
        #     <input type="text" placeholder="[email protected]" class="input input-md" />
        #   <% end %>
        #
        # @see https://daisyui.com/components/label/ DaisyUI Label Documentation
        class Component < ApplicationComponent
          # @!attribute [r] text
          #   @return [String] The label text.
          option :text, default: proc { nil }

          # @!attribute [r] floating
          #   @return [Boolean] Whether to use floating label mode.
          option :floating, default: proc { false }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the label element.
          option :css_classes, default: proc { "" }

          # @!attribute [r] span_classes
          #   @return [String] Additional CSS classes for the span element (regular label mode).
          option :span_classes, default: proc { "" }

          private

          # Whether to use floating label mode.
          #
          # @return [Boolean]
          # @api private
          def floating_mode?
            floating
          end

          # Builds the CSS class string for the label wrapper (floating mode).
          #
          # @return [String] The combined CSS classes
          # @api private
          def floating_label_classes
            classes = ["floating-label"]
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the CSS class string for the span (regular label mode).
          #
          # @return [String] The combined CSS classes
          # @api private
          def label_span_classes
            classes = ["label"]
            classes << span_classes unless span_classes.empty?
            classes.compact.join(" ")
          end

          # Gets the label text from options or content.
          #
          # @return [String, nil]
          # @api private
          def label_text
            text.presence || (content.present? && !floating_mode? ? content.to_s : nil)
          end
        end
      end
    end
  end
end

