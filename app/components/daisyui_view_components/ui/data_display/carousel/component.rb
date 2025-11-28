# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      # Carousel component module for displaying scrollable content.
      #
      # Carousels display images or content in a horizontally or vertically
      # scrollable container with optional snap behavior.
      module Carousel
        # Renders a carousel component for displaying scrollable content.
        #
        # The carousel supports horizontal/vertical layouts, different snap
        # alignments, and can include navigation buttons and indicators.
        # Items can be passed via the items slot or as a block.
        #
        # @example Basic carousel with images
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Carousel::Component.new do |carousel| %>
        #     <% carousel.with_item do %>
        #       <img src="image1.jpg" alt="Slide 1" />
        #     <% end %>
        #     <% carousel.with_item do %>
        #       <img src="image2.jpg" alt="Slide 2" />
        #     <% end %>
        #   <% end %>
        #
        # @example Carousel with center snap
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Carousel::Component.new(
        #     snap: :center
        #   ) do |carousel| %>
        #     <% carousel.with_item do %>
        #       <img src="image1.jpg" alt="Slide 1" />
        #     <% end %>
        #   <% end %>
        #
        # @example Full-width carousel with navigation
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Carousel::Component.new(
        #     full_width: true,
        #     with_navigation: true
        #   ) do |carousel| %>
        #     <% carousel.with_item do %>
        #       <img src="image1.jpg" class="w-full" />
        #     <% end %>
        #   <% end %>
        #
        # @example Vertical carousel
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Carousel::Component.new(
        #     direction: :vertical
        #   ) do |carousel| %>
        #     <% carousel.with_item do %>
        #       <img src="image1.jpg" alt="Slide 1" />
        #     <% end %>
        #   <% end %>
        #
        # @example Carousel with indicators
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Carousel::Component.new(
        #     full_width: true,
        #     with_indicators: true
        #   ) do |carousel| %>
        #     <% carousel.with_item do %>
        #       <img src="image1.jpg" class="w-full" />
        #     <% end %>
        #   <% end %>
        #
        # @see https://daisyui.com/components/carousel/ DaisyUI Carousel Documentation
        class Component < ApplicationComponent
          # Slot for carousel items
          renders_many :items, "CarouselItem"

          # @!attribute [r] snap
          #   @return [Symbol] The snap alignment for carousel items.
          #     Valid values: :start (default), :center, :end.
          option :snap, default: proc { :start }, type: proc { |v| %i[start center end].include?(v) ? v : :start }

          # @!attribute [r] direction
          #   @return [Symbol] The scroll direction of the carousel.
          #     Valid values: :horizontal (default), :vertical.
          option :direction, default: proc { :horizontal }, type: proc { |v| %i[horizontal vertical].include?(v) ? v : :horizontal }

          # @!attribute [r] full_width
          #   @return [Boolean] Whether carousel items should take full width.
          option :full_width, default: proc { false }

          # @!attribute [r] with_navigation
          #   @return [Boolean] Whether to show prev/next navigation buttons.
          #     Only works with full_width: true.
          option :with_navigation, default: proc { false }

          # @!attribute [r] with_indicators
          #   @return [Boolean] Whether to show slide indicators.
          #     Only works with full_width: true.
          option :with_indicators, default: proc { false }

          # @!attribute [r] rounded
          #   @return [Boolean] Whether to apply rounded corners to the carousel.
          option :rounded, default: proc { true }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes to apply to the carousel container.
          option :css_classes, default: proc { "" }

          # @!attribute [r] item_css_classes
          #   @return [String] Default CSS classes to apply to all carousel items.
          option :item_css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the carousel container.
          #
          # @return [String] The combined CSS classes for the carousel
          # @api private
          def carousel_classes
            classes = ["carousel"]
            classes << "carousel-#{snap}" if snap != :start
            classes << "carousel-vertical" if direction == :vertical
            classes << "w-full" if full_width
            classes << "rounded-box" if rounded
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Generates a unique slide ID for navigation.
          #
          # @param index [Integer] The slide index
          # @return [String] The slide ID
          # @api private
          def slide_id(index)
            "slide#{index + 1}"
          end

          # Returns the total number of items for navigation.
          #
          # @return [Integer] The number of carousel items
          # @api private
          def items_count
            items.size
          end

          # Calculates the previous slide index (wraps around).
          #
          # @param current_index [Integer] The current slide index
          # @return [Integer] The previous slide index
          # @api private
          def prev_index(current_index)
            current_index.zero? ? items_count - 1 : current_index - 1
          end

          # Calculates the next slide index (wraps around).
          #
          # @param current_index [Integer] The current slide index
          # @return [Integer] The next slide index
          # @api private
          def next_index(current_index)
            current_index == items_count - 1 ? 0 : current_index + 1
          end

          # CarouselItem subcomponent for individual carousel slides.
          #
          # @api private
          class CarouselItem < ViewComponent::Base
            # @!attribute [r] css_classes
            #   @return [String] Additional CSS classes for this item.
            attr_reader :css_classes

            # @!attribute [r] id
            #   @return [String, nil] Optional ID for anchor navigation.
            attr_reader :id

            def initialize(css_classes: "", id: nil)
              @css_classes = css_classes
              @id = id
            end

            def call
              content
            end
          end
        end
      end
    end
  end
end

