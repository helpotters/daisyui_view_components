# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Navigation
      module Menu
        # Renders a Menu component for displaying a list of links vertically or horizontally.
        #
        # Menu supports nested submenus, titles, active/disabled states, and various sizes.
        # Submenus can be implemented using either `<details>`/`<summary>` (collapsible) or
        # JavaScript-based dropdowns.
        #
        # @example Basic menu
        #   <%= render DaisyuiViewComponents::Ui::Navigation::Menu::Component.new do |menu| %>
        #     <% menu.with_item(href: "#") do %>Item 1<% end %>
        #     <% menu.with_item(href: "#") do %>Item 2<% end %>
        #     <% menu.with_item(href: "#") do %>Item 3<% end %>
        #   <% end %>
        #
        # @example Menu with title and submenu
        #   <%= render DaisyuiViewComponents::Ui::Navigation::Menu::Component.new do |menu| %>
        #     <% menu.with_title do %>Menu Title<% end %>
        #     <% menu.with_item(href: "#") do %>Item 1<% end %>
        #     <% menu.with_item do |item| %>
        #       <% item.with_summary do %>Parent<% end %>
        #       <% item.with_submenu do |submenu| %>
        #         <% submenu.with_item(href: "#") do %>Submenu 1<% end %>
        #         <% submenu.with_item(href: "#") do %>Submenu 2<% end %>
        #       <% end %>
        #     <% end %>
        #   <% end %>
        #
        # @see https://daisyui.com/components/menu/ DaisyUI Menu Documentation
        class Component < ApplicationComponent
          renders_many :items, "MenuItem"
          renders_many :titles, "MenuTitle"

          # @!attribute [r] direction
          #   @return [Symbol, nil] The direction of the menu (:vertical or :horizontal).
          #     Defaults to vertical if not set.
          option :direction, default: proc { nil }, type: proc { |v| %i[vertical horizontal].include?(v) ? v : nil }

          # @!attribute [r] responsive_direction
          #   @return [String, nil] Responsive direction classes (e.g., "menu-vertical lg:menu-horizontal").
          #     Overrides `direction` when provided.
          option :responsive_direction, default: proc { nil }

          # @!attribute [r] size
          #   @return [Symbol, nil] The size of the menu.
          #     Valid values: :xs, :sm, :md, :lg, :xl. When nil, default (md) is used.
          option :size, default: proc { nil }, type: proc { |v|
            %i[xs sm md lg xl].include?(v) ? v : nil
          }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the menu container.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the menu container.
          #
          # @return [String] The combined CSS classes
          # @api private
          def menu_classes
            classes = ["menu"]
            classes << "menu-#{direction}" if direction && !responsive_direction
            classes << responsive_direction if responsive_direction
            classes << "menu-#{size}" if size
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Individual menu item component.
          class MenuItem < ApplicationComponent
            renders_one :summary
            renders_one :submenu, "Component::Submenu"

            # @!attribute [r] href
            #   @return [String, nil] The URL for the menu item link.
            option :href, default: proc { nil }

            # @!attribute [r] active
            #   @return [Boolean] Whether the menu item is active.
            option :active, default: proc { false }

            # @!attribute [r] disabled
            #   @return [Boolean] Whether the menu item is disabled.
            option :disabled, default: proc { false }

            # @!attribute [r] focus
            #   @return [Boolean] Whether the menu item is focused.
            option :focus, default: proc { false }

            # @!attribute [r] use_details
            #   @return [Boolean] Whether to use `<details>`/`<summary>` for submenu (collapsible).
            #     When false, uses JavaScript-based dropdown.
            option :use_details, default: proc { true }

            # @!attribute [r] details_open
            #   @return [Boolean] Whether the details element should be open by default.
            option :details_open, default: proc { false }

            # @!attribute [r] css_classes
            #   @return [String] Additional CSS classes for the menu item.
            option :css_classes, default: proc { "" }

            private

            # Builds the CSS class string for the menu item link/anchor.
            #
            # @return [String] The combined CSS classes
            # @api private
            def item_classes
              classes = []
              classes << "menu-active" if active
              classes << "menu-disabled" if disabled
              classes << "menu-focus" if focus
              classes << css_classes unless css_classes.empty?
              classes.compact.join(" ")
            end

            # Whether this item has a submenu.
            #
            # @return [Boolean]
            # @api private
            def has_submenu?
              submenu.present?
            end

            # Whether this item uses details for submenu.
            #
            # @return [Boolean]
            # @api private
            def uses_details?
              has_submenu? && use_details
            end
          end

          # Menu title component.
          class MenuTitle < ApplicationComponent
            # @!attribute [r] css_classes
            #   @return [String] Additional CSS classes for the menu title.
            option :css_classes, default: proc { "" }

            private

            # Builds the CSS class string for the menu title.
            #
            # @return [String] The combined CSS classes
            # @api private
            def title_classes
              classes = ["menu-title"]
              classes << css_classes unless css_classes.empty?
              classes.compact.join(" ")
            end
          end

          # Submenu component (nested menu).
          class Submenu < ApplicationComponent
            renders_many :items, "MenuItem"

            # @!attribute [r] css_classes
            #   @return [String] Additional CSS classes for the submenu.
            option :css_classes, default: proc { "" }

            private

            # Builds the CSS class string for the submenu.
            #
            # @return [String] The combined CSS classes
            # @api private
            def submenu_classes
              classes = []
              classes << css_classes unless css_classes.empty?
              classes.compact.join(" ")
            end
          end
        end
      end
    end
  end
end

