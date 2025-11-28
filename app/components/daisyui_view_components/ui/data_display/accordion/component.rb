# frozen_string_literal: true

require "securerandom"

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      # Accordion component module for collapsible content sections.
      #
      # Accordions are useful for organizing content into expandable/collapsible
      # sections, helping reduce visual clutter while keeping content accessible.
      module Accordion
        # Renders an accordion component with expandable content sections.
        #
        # The accordion uses radio buttons to ensure only one section can be open
        # at a time. Each item displays a title/summary that can be clicked to
        # reveal the content.
        #
        # @example Basic usage with hash items
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Accordion::Component.new(
        #     items: [
        #       { title: "Section 1", content: "Content for section 1" },
        #       { title: "Section 2", content: "Content for section 2" },
        #       { title: "Section 3", content: "Content for section 3" }
        #     ]
        #   ) %>
        #
        # @example With a specific section open by default
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Accordion::Component.new(
        #     items: [
        #       { title: "FAQ 1", content: "Answer 1" },
        #       { title: "FAQ 2", content: "Answer 2" }
        #     ],
        #     open_index: 1
        #   ) %>
        #
        # @example With arrow icon indicator
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Accordion::Component.new(
        #     items: faqs,
        #     icon: :arrow
        #   ) %>
        #
        # @example With plus/minus icon indicator
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Accordion::Component.new(
        #     items: faqs,
        #     icon: :plus
        #   ) %>
        #
        # @see https://daisyui.com/components/accordion/ DaisyUI Accordion Documentation
        class Component < ApplicationComponent
          # @!attribute [r] items
          #   @return [Array<Hash, Object>] Array of items to display in the accordion.
          #     Each item can be a Hash with :title/:summary and :content/:body keys,
          #     or an object responding to those methods.
          option :items, default: proc { [] }

          # @!attribute [r] name
          #   @return [String] The name attribute for the radio button group.
          #     Auto-generated with a unique hex suffix if not provided.
          option :name, default: proc { "accordion-#{SecureRandom.hex(4)}" }

          # @!attribute [r] open_index
          #   @return [Integer] The zero-based index of the item to open by default.
          #     Defaults to 0 (first item). Negative values are coerced to 0.
          option :open_index, default: proc { 0 }, type: proc { |v| (v.to_i >= 0 ? v.to_i : 0) rescue 0 }

          # @!attribute [r] icon
          #   @return [Symbol, nil] The icon style to display on accordion headers.
          #     Accepts :arrow or :plus. When nil, no icon modifier class is added.
          option :icon, default: proc { nil }, type: proc { |v| v.is_a?(Symbol) ? v : nil }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes to apply to each accordion item.
          option :css_classes, default: proc { "" }

          private

          # Determines if the accordion item at the given index should be open.
          #
          # @param index [Integer] The index of the item to check
          # @return [Boolean] true if this item should be open, false otherwise
          # @api private
          def item_open?(index)
            index == open_index
          end

          # Builds the CSS class string for the details element.
          #
          # @return [String] The combined CSS classes for the accordion details element
          # @api private
          def details_classes
            base_classes = "collapse bg-base-100 border border-base-300"
            [base_classes, css_classes].compact.join(" ")
          end

          # Extracts the title text from an accordion item.
          #
          # Supports Hash items with :title/:summary keys (symbol or string),
          # and objects responding to #title or #summary methods.
          #
          # @param item [Hash, Object] The item to extract the title from
          # @return [String] The title text for the accordion header
          # @api private
          def item_title(item)
            if item.is_a?(Hash)
              value = hash_value(item, :title, :summary, "title", "summary")
              value.nil? ? item.to_s : value
            elsif item.respond_to?(:title)
              item.title
            elsif item.respond_to?(:summary)
              item.summary
            else
              item.to_s
            end
          end

          # Extracts the content from an accordion item.
          #
          # Supports Hash items with :content/:body keys (symbol or string),
          # and objects responding to #content or #body methods.
          #
          # @param item [Hash, Object] The item to extract the content from
          # @return [String] The content for the accordion body
          # @api private
          def item_content(item)
            if item.is_a?(Hash)
              value = hash_value(item, :content, :body, "content", "body")
              value.nil? ? "" : value
            elsif item.respond_to?(:content)
              item.content
            elsif item.respond_to?(:body)
              item.body
            else
              ""
            end
          end

          # Safely retrieves a value from a hash, trying multiple keys.
          #
          # Returns the first non-nil, non-false value found for the given keys.
          # This allows flexible hash structures with either symbol or string keys.
          #
          # @param hash [Hash] The hash to search
          # @param keys [Array<Symbol, String>] The keys to try, in order
          # @return [Object, nil] The first matching value, or nil if none found
          # @api private
          def hash_value(hash, *keys)
            keys.each do |key|
              next unless hash.key?(key)
              value = hash[key]
              # Only return the value if it's not nil and not false
              # This prevents rendering "false" when all keys have false values
              return value unless value.nil? || value == false
            end
            nil
          end
        end
      end
    end
  end
end
