# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Navigation
      module Pagination
        # Renders a Pagination component for displaying a group of buttons that allow
        # the user to navigate between a set of related content.
        #
        # Pagination uses the join component internally to group multiple items together.
        # Items can be buttons, links, or inputs, and can be marked as active or disabled.
        #
        # @example Basic pagination with active button
        #   <%= render DaisyuiViewComponents::Ui::Navigation::Pagination::Component.new do |pagination| %>
        #     <% pagination.with_item do %>1<% end %>
        #     <% pagination.with_item(active: true) do %>2<% end %>
        #     <% pagination.with_item do %>3<% end %>
        #     <% pagination.with_item do %>4<% end %>
        #   <% end %>
        #
        # @example Pagination with sizes
        #   <%= render DaisyuiViewComponents::Ui::Navigation::Pagination::Component.new(size: :sm) do |pagination| %>
        #     <% pagination.with_item do %>1<% end %>
        #     <% pagination.with_item(active: true) do %>2<% end %>
        #   <% end %>
        #
        # @example Pagination with previous/next buttons
        #   <%= render DaisyuiViewComponents::Ui::Navigation::Pagination::Component.new do |pagination| %>
        #     <% pagination.with_item do %>«<% end %>
        #     <% pagination.with_item do %>Page 22<% end %>
        #     <% pagination.with_item do %>»<% end %>
        #   <% end %>
        #
        # @see https://daisyui.com/components/pagination/ DaisyUI Pagination Documentation
        class Component < ApplicationComponent
          renders_many :items, lambda { |active: false, disabled: false, size: nil, button_style: nil, css_classes: "", href: nil, tag: :button, options: {}, **extra_options|
            PaginationItem.new(
              active: active,
              disabled: disabled,
              size: size,
              button_style: button_style,
              css_classes: css_classes,
              href: href,
              tag: tag,
              options: options.merge(extra_options),
              parent_size: nil # Will be set by the component
            )
          }

          # @!attribute [r] size
          #   @return [Symbol, nil] The size of the pagination buttons.
          #     Valid values: :xs, :sm, :md, :lg, :xl. When nil, default (md) is used.
          #     This applies to all items unless overridden on individual items.
          option :size, default: proc { nil }, type: proc { |v|
            %i[xs sm md lg xl].include?(v) ? v : nil
          }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the pagination container (join element).
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the pagination container.
          #
          # @return [String] The combined CSS classes
          # @api private
          def pagination_classes
            classes = ["join"]
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end
        end

        # Individual pagination item component.
        #
        # Represents a single pagination item (button, link, or input) with join-item styling.
        class PaginationItem < ApplicationComponent
          # @!attribute [r] active
          #   @return [Boolean] Whether this item is active (current page).
          option :active, default: proc { false }

          # @!attribute [r] disabled
          #   @return [Boolean] Whether this item is disabled.
          option :disabled, default: proc { false }

          # @!attribute [r] size
          #   @return [Symbol, nil] The size of the button.
          #     Valid values: :xs, :sm, :md, :lg, :xl. When nil, uses parent pagination size.
          option :size, default: proc { nil }, type: proc { |v|
            %i[xs sm md lg xl].include?(v) ? v : nil
          }

          # @!attribute [r] button_style
          #   @return [Symbol, String, nil] The button style (e.g., :outline, :square).
          #     Valid values: :outline, :square, or a string for custom classes.
          option :button_style, default: proc { nil }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the pagination item.
          option :css_classes, default: proc { "" }

          # @!attribute [r] href
          #   @return [String, nil] The href for link items. When provided, tag defaults to :a.
          option :href, default: proc { nil }

          # @!attribute [r] tag
          #   @return [Symbol] The HTML tag to use (:button, :a, :input).
          option :tag, default: proc { :button }, type: proc { |v| %i[button a input].include?(v) ? v : :button }

          # @!attribute [r] options
          #   @return [Hash] Additional HTML attributes for the item (e.g., name, aria-label for inputs).
          option :options, default: proc { {} }

          # @!attribute [r] parent_size
          #   @return [Symbol, nil] The size from the parent pagination component.
          #     Used internally to apply parent size when item size is not specified.
          option :parent_size, default: proc { nil }, type: proc { |v|
            %i[xs sm md lg xl].include?(v) ? v : nil
          }

          private

          # Builds the CSS class string for the pagination item.
          #
          # @return [String] The combined CSS classes
          # @api private
          def item_classes
            classes = ["join-item", "btn"]
            item_size = size || parent_size
            classes << "btn-#{item_size}" if item_size
            classes << "btn-active" if active
            classes << "btn-disabled" if disabled

            case button_style
            when :outline
              classes << "btn-outline"
            when :square
              classes << "btn-square"
            when String
              classes << button_style
            end

            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Determines the actual tag to use based on href and tag option.
          #
          # @return [Symbol] The tag to use
          # @api private
          def actual_tag
            href.present? ? :a : tag
          end
        end
      end
    end
  end
end

