# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataInput
      # Rating component module for allowing users to rate something.
      #
      # Rating is a set of radio buttons (or divs for read-only) that allow
      # the user to rate something, typically using star shapes.
      module Rating
        # Renders a Rating component for displaying and selecting ratings.
        #
        # The rating supports multiple sizes, mask shapes (star, star-2, heart),
        # half-star ratings, read-only mode, and can be configured with a maximum
        # number of rating items.
        #
        # @example Basic 5-star rating
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Rating::Component.new(
        #     name: "rating-1",
        #     value: 2
        #   ) %>
        #
        # @example Read-only rating
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Rating::Component.new(
        #     value: 3,
        #     read_only: true
        #   ) %>
        #
        # @example Half-star rating
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Rating::Component.new(
        #     name: "rating-2",
        #     value: 2.5,
        #     half: true
        #   ) %>
        #
        # @example Rating with custom mask shape
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Rating::Component.new(
        #     name: "rating-3",
        #     mask_shape: :heart
        #   ) %>
        #
        # @example Rating with clear option
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Rating::Component.new(
        #     name: "rating-4",
        #     show_clear: true
        #   ) %>
        #
        # @see https://daisyui.com/components/rating/ DaisyUI Rating Documentation
        class Component < ApplicationComponent
          # Slot for custom rating items
          renders_many :items, lambda { |checked: false, aria_label: nil, css_classes: "", **options|
            RatingItem.new(
              checked: checked,
              aria_label: aria_label,
              css_classes: css_classes,
              **options
            )
          }

          # @!attribute [r] name
          #   @return [String, nil] The name attribute for the rating inputs.
          #     Items in each rating should have unique names to avoid conflicts.
          option :name, default: proc { nil }

          # @!attribute [r] max
          #   @return [Integer] The maximum number of rating items.
          #     Defaults to 5.
          option :max, default: proc { 5 }, type: proc { |v| v.is_a?(Integer) && v > 0 ? v : 5 }

          # @!attribute [r] value
          #   @return [Integer, Float, nil] The current rating value (1-based).
          #     For half-star ratings, can be a float (e.g., 2.5).
          #     When nil, no item is checked/active.
          option :value, default: proc { nil }

          # @!attribute [r] read_only
          #   @return [Boolean] Whether the rating is read-only (uses divs instead of inputs).
          option :read_only, default: proc { false }

          # @!attribute [r] half
          #   @return [Boolean] Whether to enable half-star ratings.
          option :half, default: proc { false }

          # @!attribute [r] show_clear
          #   @return [Boolean] Whether to show a hidden first radio to allow clearing the rating.
          option :show_clear, default: proc { false }

          # @!attribute [r] mask_shape
          #   @return [Symbol, String] The mask shape for the rating items.
          #     Valid values: :star, :"star-2", :heart, or a custom string.
          #     Defaults to :star.
          option :mask_shape, default: proc { :star }, type: proc { |v|
            case v
            when Symbol, String
              v
            else
              :star
            end
          }

          # @!attribute [r] size
          #   @return [Symbol, nil] The size of the rating items.
          #     Valid values: :xs, :sm, :md, :lg, :xl. When nil, default (md) is used.
          option :size, default: proc { nil }, type: proc { |v|
            %i[xs sm md lg xl].include?(v) ? v : nil
          }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the rating container.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the rating container.
          #
          # @return [String] The combined CSS classes
          # @api private
          def rating_classes
            classes = ["rating"]
            classes << "rating-#{size}" if size
            classes << "rating-half" if half
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the mask class string for rating items.
          #
          # @return [String] The mask class string
          # @api private
          def mask_class
            shape = mask_shape.to_s
            "mask mask-#{shape}"
          end

          # Whether to use auto-generated items or slots.
          #
          # @return [Boolean]
          # @api private
          def use_auto_items?
            items.empty?
          end

          # Generates auto rating items based on max value.
          #
          # @return [Array<RatingItem>] Array of rating items
          # @api private
          def auto_items
            items_array = []

            # Add hidden clear radio if show_clear is true
            if show_clear && !read_only
              items_array << RatingItem.new(
                checked: false,
                aria_label: nil,
                css_classes: "rating-hidden",
                name: name,
                read_only: false,
                mask_class: mask_class
              )
            end

            # Generate rating items
            if half
              # For half-star ratings, generate 2 items per star (half and full)
              (1..max).each do |star|
                half_value = star - 0.5
                full_value = star
                checked_half = value && value >= half_value && value < full_value
                checked_full = value && value >= full_value && value < star + 0.5
                
                items_array << RatingItem.new(
                  checked: checked_half,
                  aria_label: "#{half_value} star",
                  css_classes: "#{mask_class} mask-half-1",
                  name: name,
                  read_only: read_only,
                  mask_class: mask_class
                )

                items_array << RatingItem.new(
                  checked: checked_full,
                  aria_label: "#{full_value} star",
                  css_classes: "#{mask_class} mask-half-2",
                  name: name,
                  read_only: read_only,
                  mask_class: mask_class
                )
              end
            else
              # For full-star ratings
              (1..max).each do |star|
                checked = value && value >= star
                items_array << RatingItem.new(
                  checked: checked,
                  aria_label: "#{star} star",
                  css_classes: mask_class,
                  name: name,
                  read_only: read_only,
                  mask_class: mask_class
                )
              end
            end

            items_array
          end
        end

        # Individual rating item component.
        #
        # Represents a single rating item (radio input or div).
        class RatingItem < ApplicationComponent
          # @!attribute [r] checked
          #   @return [Boolean] Whether this item is checked/active.
          option :checked, default: proc { false }

          # @!attribute [r] aria_label
          #   @return [String, nil] The aria-label for accessibility.
          option :aria_label, default: proc { nil }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the rating item.
          option :css_classes, default: proc { "" }

          # @!attribute [r] name
          #   @return [String, nil] The name attribute for radio inputs.
          option :name, default: proc { nil }

          # @!attribute [r] read_only
          #   @return [Boolean] Whether this item is read-only (div instead of input).
          option :read_only, default: proc { false }

          # @!attribute [r] mask_class
          #   @return [String] The mask class string (e.g., "mask mask-star").
          option :mask_class, default: proc { "mask mask-star" }

          private

          # Builds the CSS class string for the rating item.
          #
          # @return [String] The combined CSS classes
          # @api private
          def item_classes
            # If css_classes already includes mask classes, use it as-is
            # Otherwise, add the mask_class
            if css_classes.include?("mask")
              css_classes
            else
              [css_classes, mask_class].compact.reject(&:empty?).join(" ")
            end
          end
        end
      end
    end
  end
end

