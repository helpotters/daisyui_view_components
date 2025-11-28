# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      # ChatBubble component module for displaying chat messages.
      #
      # Chat bubbles are used to show one line of conversation and all its data,
      # including the author image, author name, time, and the message content.
      module ChatBubble
        # Renders a chat bubble component for displaying conversation messages.
        #
        # Chat bubbles support placement (start/end), color variants, and can include
        # an author image, header text (name/time), and footer text (status).
        # Content can be provided via options or slots for maximum flexibility.
        #
        # @example Basic chat bubble
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::ChatBubble::Component.new(
        #     message: "Hello, how are you?"
        #   ) %>
        #
        # @example Chat bubble aligned to end (current user)
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::ChatBubble::Component.new(
        #     message: "I'm doing great, thanks!",
        #     placement: :end
        #   ) %>
        #
        # @example Chat bubble with avatar and header
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::ChatBubble::Component.new(
        #     message: "You underestimate my power!",
        #     placement: :end,
        #     image_src: "https://example.com/avatar.jpg",
        #     header: "Anakin",
        #     footer: "Seen at 12:46"
        #   ) %>
        #
        # @example Chat bubble with color
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::ChatBubble::Component.new(
        #     message: "This is a primary colored message",
        #     color: :primary
        #   ) %>
        #
        # @example Chat bubble with custom content using block
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::ChatBubble::Component.new(
        #     placement: :start,
        #     header: "Obi-Wan Kenobi"
        #   ) do |chat| %>
        #     <% chat.with_bubble do %>
        #       <p>It's over Anakin,</p>
        #       <p>I have the high ground.</p>
        #     <% end %>
        #   <% end %>
        #
        # @see https://daisyui.com/components/chat/ DaisyUI Chat Documentation
        class Component < ApplicationComponent
          # Slot for custom image content (avatar)
          renders_one :image

          # Slot for custom header content
          renders_one :header_content

          # Slot for custom bubble content
          renders_one :bubble

          # Slot for custom footer content
          renders_one :footer_content

          # @!attribute [r] message
          #   @return [String, nil] The message text to display in the chat bubble.
          option :message, default: proc { nil }

          # @!attribute [r] placement
          #   @return [Symbol] The horizontal alignment of the chat bubble.
          #     Valid values: :start (left), :end (right). Defaults to :start.
          option :placement, default: proc { :start }, type: proc { |v| %i[start end].include?(v) ? v : :start }

          # @!attribute [r] color
          #   @return [Symbol, nil] The color variant of the chat bubble.
          #     Valid values: :neutral, :primary, :secondary, :accent,
          #     :info, :success, :warning, :error. When nil, default styling is used.
          option :color, default: proc { nil }, type: proc { |v|
            %i[neutral primary secondary accent info success warning error].include?(v) ? v : nil
          }

          # @!attribute [r] image_src
          #   @return [String, nil] The source URL for the author's avatar image.
          option :image_src, default: proc { nil }

          # @!attribute [r] image_alt
          #   @return [String, nil] The alt text for the author's avatar image.
          option :image_alt, default: proc { nil }

          # @!attribute [r] header
          #   @return [String, nil] The header text (e.g., author name, timestamp).
          option :header, default: proc { nil }

          # @!attribute [r] footer
          #   @return [String, nil] The footer text (e.g., delivery status).
          option :footer, default: proc { nil }

          # @!attribute [r] time
          #   @return [String, nil] The timestamp to display in the header.
          #     Will be wrapped in a <time> tag when provided.
          option :time, default: proc { nil }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes to apply to the chat container.
          option :css_classes, default: proc { "" }

          # @!attribute [r] bubble_classes
          #   @return [String] Additional CSS classes to apply to the chat bubble.
          option :bubble_classes, default: proc { "" }

          private

          # Builds the CSS class string for the chat container.
          #
          # @return [String] The combined CSS classes for the chat container
          # @api private
          def chat_classes
            classes = ["chat", "chat-#{placement}"]
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the CSS class string for the chat bubble element.
          #
          # @return [String] The combined CSS classes for the chat bubble
          # @api private
          def chat_bubble_classes
            classes = ["chat-bubble"]
            classes << "chat-bubble-#{color}" if color
            classes << bubble_classes unless bubble_classes.empty?
            classes.compact.join(" ")
          end

          # Determines if the image/avatar should be rendered.
          #
          # @return [Boolean] true if image slot or image_src is present
          # @api private
          def render_image?
            image? || image_src.present?
          end

          # Determines if header content should be rendered.
          #
          # @return [Boolean] true if header slot, header text, or time is present
          # @api private
          def render_header?
            header_content? || header.present? || time.present?
          end

          # Determines if the bubble should be rendered.
          #
          # @return [Boolean] true if bubble slot, message, or block content is present
          # @api private
          def render_bubble?
            bubble? || message.present? || content.present?
          end

          # Determines if footer content should be rendered.
          #
          # @return [Boolean] true if footer slot or footer text is present
          # @api private
          def render_footer?
            footer_content? || footer.present?
          end

          # Returns the computed alt text for the avatar image.
          #
          # @return [String] The alt text, defaulting to header or a generic label
          # @api private
          def computed_image_alt
            image_alt || header || "Chat avatar"
          end
        end
      end
    end
  end
end

