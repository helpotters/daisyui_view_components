# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      # Card component module for displaying content in a structured container.
      #
      # Cards are used to group and display content in a way that is easily readable,
      # often containing an image, title, description, and action buttons.
      module Card
        # Renders a card component for grouping related content.
        #
        # Cards support multiple sizes, style variants, and layout modifiers.
        # They can include a figure/image, title, body content, and action buttons.
        # Content can be provided via options or slots for maximum flexibility.
        #
        # @example Basic card with title and body
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Card::Component.new(
        #     title: "Card Title",
        #     body: "This is the card content."
        #   ) %>
        #
        # @example Card with image
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Card::Component.new(
        #     title: "Shoes",
        #     body: "Step into style with our new collection.",
        #     image_src: "https://example.com/shoes.jpg",
        #     image_alt: "Stylish shoes"
        #   ) %>
        #
        # @example Card with side layout
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Card::Component.new(
        #     title: "New Release",
        #     body: "Check out our latest product.",
        #     image_src: "https://example.com/product.jpg",
        #     side: true
        #   ) %>
        #
        # @example Card with actions using block
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Card::Component.new(
        #     title: "Premium Plan"
        #   ) do |card| %>
        #     <% card.with_body do %>
        #       <p>Get access to all features.</p>
        #     <% end %>
        #     <% card.with_actions do %>
        #       <button class="btn btn-primary">Subscribe</button>
        #     <% end %>
        #   <% end %>
        #
        # @example Card with border style
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Card::Component.new(
        #     title: "Bordered Card",
        #     body: "This card has a border.",
        #     style: :border
        #   ) %>
        #
        # @example Card with full background image
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Card::Component.new(
        #     title: "Featured",
        #     body: "Overlay text on image.",
        #     image_src: "https://example.com/bg.jpg",
        #     image_full: true
        #   ) %>
        #
        # @see https://daisyui.com/components/card/ DaisyUI Card Documentation
        class Component < ApplicationComponent
          # Slot for custom figure/image content
          renders_one :figure

          # Slot for custom body content
          renders_one :body

          # Slot for action buttons
          renders_one :actions

          # @!attribute [r] title
          #   @return [String, nil] The title text to display in the card header.
          option :title, default: proc { nil }

          # @!attribute [r] body_text
          #   @return [String, nil] The body text content when not using the body slot.
          option :body_text, default: proc { nil }

          # @!attribute [r] image_src
          #   @return [String, nil] The source URL for the card image.
          option :image_src, default: proc { nil }

          # @!attribute [r] image_alt
          #   @return [String] The alt text for the card image. Defaults to title or empty string.
          option :image_alt, default: proc { nil }

          # @!attribute [r] size
          #   @return [String] The size variant of the card.
          #     Valid values: "xs", "sm", "md", "lg", "xl". Defaults to "md".
          option :size, default: proc { "md" }, type: proc { |v| %w[xs sm md lg xl].include?(v) ? v : "md" }

          # @!attribute [r] style
          #   @return [Symbol, nil] The visual style variant of the card.
          #     Valid values: :border, :dash. When nil, default shadow style is used.
          option :style, default: proc { nil }, type: proc { |v| %i[border dash].include?(v) ? v : nil }

          # @!attribute [r] side
          #   @return [Boolean] Whether to display the image on the side (horizontal layout).
          option :side, default: proc { false }

          # @!attribute [r] image_full
          #   @return [Boolean] Whether to use the image as a full background.
          option :image_full, default: proc { false }

          # @!attribute [r] responsive_side
          #   @return [Boolean] Whether to use responsive side layout (vertical on mobile, horizontal on larger screens).
          option :responsive_side, default: proc { false }

          # @!attribute [r] glass
          #   @return [Boolean] Whether to apply glass morphism effect.
          option :glass, default: proc { false }

          # @!attribute [r] compact
          #   @return [Boolean] Whether to use compact padding.
          option :compact, default: proc { false }

          # @!attribute [r] actions_position
          #   @return [Symbol] Position of actions within card-actions.
          #     Valid values: :start, :center, :end. Defaults to :end.
          option :actions_position, default: proc { :end }, type: proc { |v| %i[start center end].include?(v) ? v : :end }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes to apply to the card element.
          option :css_classes, default: proc { "" }

          # @!attribute [r] body_classes
          #   @return [String] Additional CSS classes to apply to the card-body element.
          option :body_classes, default: proc { "" }

          private

          # Builds the CSS class string for the card element.
          #
          # @return [String] The combined CSS classes for the card
          # @api private
          def card_classes
            classes = ["card", "bg-base-100"]
            classes << "card-#{size}" if size != "md"
            classes << "card-#{style}" if style
            classes << "card-side" if side && !responsive_side
            classes << "lg:card-side" if responsive_side
            classes << "image-full" if image_full
            classes << "glass" if glass
            classes << "card-compact" if compact
            classes << "shadow-sm" unless style
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the CSS class string for the card-body element.
          #
          # @return [String] The combined CSS classes for the card-body
          # @api private
          def card_body_classes
            classes = ["card-body"]
            classes << body_classes unless body_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the CSS class string for the card-actions element.
          #
          # @return [String] The combined CSS classes for the card-actions
          # @api private
          def card_actions_classes
            classes = ["card-actions"]
            classes << "justify-#{actions_position}"
            classes.join(" ")
          end

          # Returns the alt text for the image.
          #
          # @return [String] The alt text, defaulting to title or empty string
          # @api private
          def computed_image_alt
            image_alt || title || ""
          end

          # Determines if the figure should be rendered.
          #
          # @return [Boolean] true if figure slot or image_src is present
          # @api private
          def render_figure?
            figure? || image_src.present?
          end

          # Determines if body content should be rendered.
          #
          # @return [Boolean] true if any body content is available
          # @api private
          def render_body?
            title.present? || body_text.present? || body? || actions?
          end

          # Determines if there's body content (text or slot).
          #
          # @return [Boolean] true if body text or slot is present
          # @api private
          def has_body_content?
            body_text.present? || body?
          end
        end
      end
    end
  end
end




