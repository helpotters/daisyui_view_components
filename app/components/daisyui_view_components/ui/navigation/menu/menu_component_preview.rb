# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Navigation
      module Menu
        class MenuComponentPreview < ViewComponent::Preview
          # Basic menu
          # @label Default
          def default
            render(Component.new(css_classes: "bg-base-200 rounded-box w-56")) do |menu|
              menu.with_item(href: "#") do
                "Item 1"
              end
              menu.with_item(href: "#") do
                "Item 2"
              end
              menu.with_item(href: "#") do
                "Item 3"
              end
            end
          end

          # Horizontal menu
          # @label Horizontal
          def horizontal
            render(Component.new(direction: :horizontal, css_classes: "bg-base-200 rounded-box")) do |menu|
              menu.with_item(href: "#") do
                "Item 1"
              end
              menu.with_item(href: "#") do
                "Item 2"
              end
              menu.with_item(href: "#") do
                "Item 3"
              end
            end
          end

          # Responsive menu (vertical on small, horizontal on large)
          # @label Responsive
          def responsive
            render(Component.new(responsive_direction: "menu-vertical lg:menu-horizontal", css_classes: "bg-base-200 rounded-box")) do |menu|
              menu.with_item(href: "#") do
                "Item 1"
              end
              menu.with_item(href: "#") do
                "Item 2"
              end
              menu.with_item(href: "#") do
                "Item 3"
              end
            end
          end

          # Menu with title
          # @label With Title
          def with_title
            render(Component.new(css_classes: "bg-base-200 rounded-box w-56")) do |menu|
              menu.with_title do
                "Menu Title"
              end
              menu.with_item(href: "#") do
                "Item 1"
              end
              menu.with_item(href: "#") do
                "Item 2"
              end
              menu.with_item(href: "#") do
                "Item 3"
              end
            end
          end

          # Menu with active and disabled items
          # @label States
          def states
            render(Component.new(css_classes: "bg-base-200 rounded-box w-56")) do |menu|
              menu.with_item(href: "#", active: true) do
                "Active Item"
              end
              menu.with_item(href: "#") do
                "Normal Item"
              end
              menu.with_item(href: "#", disabled: true) do
                "Disabled Item"
              end
            end
          end

          # Menu sizes
          # @label Sizes
          def sizes
            render(Component.new(size: :lg, css_classes: "bg-base-200 rounded-box w-56")) do |menu|
              menu.with_item(href: "#") do
                "Large Item 1"
              end
              menu.with_item(href: "#") do
                "Large Item 2"
              end
            end
          end

          # Menu with collapsible submenu (using details)
          # @label With Submenu
          def with_submenu
            render(Component.new(css_classes: "bg-base-200 rounded-box w-56")) do |menu|
              menu.with_item(href: "#") do
                "Item 1"
              end
              menu.with_item(use_details: true, details_open: true) do |item|
                item.with_summary do
                  "Parent item"
                end
                item.with_submenu do |submenu|
                  submenu.with_item(href: "#") do
                    "Submenu 1"
                  end
                  submenu.with_item(href: "#") do
                    "Submenu 2"
                  end
                end
              end
              menu.with_item(href: "#") do
                "Item 3"
              end
            end
          end

          # Menu with nested submenus
          # @label Nested Submenus
          def nested_submenus
            render(Component.new(css_classes: "bg-base-200 rounded-box w-56")) do |menu|
              menu.with_item(href: "#") do
                "Item 1"
              end
              menu.with_item(use_details: true, details_open: true) do |item|
                item.with_summary do
                  "Parent item"
                end
                item.with_submenu do |submenu|
                  submenu.with_item(href: "#") do
                    "Submenu 1"
                  end
                  submenu.with_item(href: "#") do
                    "Submenu 2"
                  end
                  submenu.with_item(use_details: true, details_open: true) do |nested_item|
                    nested_item.with_summary do
                      "Parent"
                    end
                    nested_item.with_submenu do |nested_submenu|
                      nested_submenu.with_item(href: "#") do
                        "item 1"
                      end
                      nested_submenu.with_item(href: "#") do
                        "item 2"
                      end
                    end
                  end
                end
              end
              menu.with_item(href: "#") do
                "Item 3"
              end
            end
          end

          # Menu with icon only items
          # @label Icon Only
          def icon_only
            render(Component.new(css_classes: "bg-base-200 rounded-box")) do |menu|
              menu.with_item(href: "#") do
                '<svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 12l2-2m0 0l7-7 7 7M5 10v10a1 1 0 001 1h3m10-11l2 2m-2-2v10a1 1 0 01-1 1h-3m-6 0a1 1 0 001-1v-4a1 1 0 011-1h2a1 1 0 011 1v4a1 1 0 001 1m-6 0h6" /></svg>'.html_safe
              end
              menu.with_item(href: "#") do
                '<svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" /></svg>'.html_safe
              end
              menu.with_item(href: "#") do
                '<svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z" /></svg>'.html_safe
              end
            end
          end
        end
      end
    end
  end
end

