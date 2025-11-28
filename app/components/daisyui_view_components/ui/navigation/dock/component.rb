# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Navigation
      # Dock component module for bottom navigation.
      #
      # Dock (also known as Bottom navigation or Bottom bar) is a UI element
      # that provides navigation options to the user. It sticks to the bottom
      # of the screen on mobile devices.
      module Dock
        # Renders a dock component for bottom navigation.
        #
        # The dock displays navigation items with icons and labels.
        # Items can be marked as active to indicate the current page.
        #
        # @example Basic dock with items
        #   <%= render DaisyuiViewComponents::Ui::Navigation::Dock::Component.new do |dock| %>
        #     <% dock.with_item(label: "Home", active: true) do %>
        #       <svg>...</svg>
        #     <% end %>
        #     <% dock.with_item(label: "Inbox") do %>
        #       <svg>...</svg>
        #     <% end %>
        #     <% dock.with_item(label: "Settings") do %>
        #       <svg>...</svg>
        #     <% end %>
        #   <% end %>
        #
        # @example Large dock
        #   <%= render DaisyuiViewComponents::Ui::Navigation::Dock::Component.new(
        #     size: :lg
        #   ) do |dock| %>
        #     ...
        #   <% end %>
        #
        # @example Dock with custom colors
        #   <%= render DaisyuiViewComponents::Ui::Navigation::Dock::Component.new(
        #     css_classes: "bg-neutral text-neutral-content"
        #   ) do |dock| %>
        #     ...
        #   <% end %>
        #
        # @see https://daisyui.com/components/dock/ DaisyUI Dock Documentation
        class Component < ApplicationComponent
          # Slot for dock items
          renders_many :items, lambda { |label: nil, active: false, href: nil, tag: :button, css_classes: "", **options|
            DockItem.new(label: label, active: active, href: href, tag: tag, css_classes: css_classes, **options)
          }

          # @!attribute [r] size
          #   @return [Symbol, nil] The size of the dock.
          #     Valid values: :xs, :sm, :md, :lg, :xl. When nil, default (md) is used.
          option :size, default: proc { nil }, type: proc { |v|
            %i[xs sm md lg xl].include?(v) ? v : nil
          }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the dock container.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the dock container.
          #
          # @return [String] The combined CSS classes
          # @api private
          def dock_classes
            classes = ["dock"]
            classes << "dock-#{size}" if size
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end
        end

        # Individual dock item component.
        #
        # Represents a single navigation item in the dock with an icon and label.
        class DockItem < ApplicationComponent
          # @!attribute [r] label
          #   @return [String, nil] The text label for the dock item.
          option :label, default: proc { nil }

          # @!attribute [r] active
          #   @return [Boolean] Whether this item is the active/current item.
          option :active, default: proc { false }

          # @!attribute [r] href
          #   @return [String, nil] The URL for the dock item (makes it a link).
          option :href, default: proc { nil }

          # @!attribute [r] tag
          #   @return [Symbol] The HTML tag to use (:button or :a).
          option :tag, default: proc { :button }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the dock item.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the dock item.
          #
          # @return [String] The combined CSS classes
          # @api private
          def item_classes
            classes = []
            classes << "dock-active" if active
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Determines the tag to use for the item.
          #
          # @return [Symbol] The HTML tag (:a if href present, otherwise tag option)
          # @api private
          def computed_tag
            href.present? ? :a : tag
          end

          # Builds the HTML attributes for the dock item.
          #
          # @return [Hash] The HTML attributes
          # @api private
          def item_attributes
            attrs = {}
            attrs[:class] = item_classes if item_classes.present?
            attrs[:href] = href if href.present?
            attrs
          end
        end
      end
    end
  end
end

