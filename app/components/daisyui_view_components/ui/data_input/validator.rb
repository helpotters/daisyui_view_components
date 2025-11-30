# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataInput
      # Validator module for form input validation.
      #
      # This module can be included in InputField, Select, and Textarea components
      # to add validator functionality. The validator class changes the color of
      # form elements to error or success based on input's validation rules.
      #
      # @example Including in a component
      #   class Component < ApplicationComponent
      #     include Validator
      #   end
      #
      # @example Using validator with hint
      #   <%= render Component.new(validator: true, required: true) do |comp| %>
      #     <%= comp.with_validator_hint { "Required" } %>
      #   <% end %>
      #
      # @see https://daisyui.com/components/validator/ DaisyUI Validator Documentation
      module Validator
        extend ActiveSupport::Concern

        included do
          # @!attribute [r] validator
          #   @return [Boolean] Whether to use validator styling.
          #     When true, adds the `validator` class which changes colors
          #     based on validation state (error/success).
          option :validator, default: proc { false }

          renders_one :validator_hint
        end

        private

        # Adds the validator class to the given CSS classes array if validator is enabled.
        #
        # @param classes [Array<String>] The array of CSS classes to modify
        # @return [Array<String>] The modified classes array
        # @api private
        def add_validator_class(classes)
          classes << "validator" if validator
          classes
        end

        # Renders the validator hint if present.
        #
        # @param tag_name [Symbol] The HTML tag to use for the hint (default: :p)
        # @param css_classes [String] Additional CSS classes for the hint
        # @return [String, nil] The rendered hint HTML or nil if no hint
        # @api private
        def render_validator_hint(tag_name: :p, css_classes: "")
          return unless validator_hint

          classes = ["validator-hint"]
          classes << css_classes unless css_classes.empty?
          tag.send(tag_name, validator_hint, class: classes.compact.join(" "))
        end
      end
    end
  end
end

