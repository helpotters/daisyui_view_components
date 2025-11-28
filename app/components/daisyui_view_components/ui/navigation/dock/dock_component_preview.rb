# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Navigation
      module Dock
        class DockComponentPreview < ViewComponent::Preview
          # Basic dock with icons and labels
          # @label Default
          def default
            render(Component.new) do |dock|
              dock.with_item(label: "Home") do
                home_icon
              end
              dock.with_item(label: "Inbox", active: true) do
                inbox_icon
              end
              dock.with_item(label: "Settings") do
                settings_icon
              end
            end
          end

          # Extra small dock
          # @label Size XS
          def size_xs
            render(Component.new(size: :xs)) do |dock|
              dock.with_item(label: "Home") do
                home_icon
              end
              dock.with_item(label: "Inbox", active: true) do
                inbox_icon
              end
              dock.with_item(label: "Settings") do
                settings_icon
              end
            end
          end

          # Small dock
          # @label Size SM
          def size_sm
            render(Component.new(size: :sm)) do |dock|
              dock.with_item(label: "Home") do
                home_icon
              end
              dock.with_item(label: "Inbox", active: true) do
                inbox_icon
              end
              dock.with_item(label: "Settings") do
                settings_icon
              end
            end
          end

          # Large dock
          # @label Size LG
          def size_lg
            render(Component.new(size: :lg)) do |dock|
              dock.with_item(label: "Home") do
                home_icon
              end
              dock.with_item(label: "Inbox", active: true) do
                inbox_icon
              end
              dock.with_item(label: "Settings") do
                settings_icon
              end
            end
          end

          # Extra large dock
          # @label Size XL
          def size_xl
            render(Component.new(size: :xl)) do |dock|
              dock.with_item(label: "Home") do
                home_icon
              end
              dock.with_item(label: "Inbox", active: true) do
                inbox_icon
              end
              dock.with_item(label: "Settings") do
                settings_icon
              end
            end
          end

          # Dock with neutral background
          # @label Neutral Style
          def neutral_style
            render(Component.new(css_classes: "bg-neutral text-neutral-content")) do |dock|
              dock.with_item(label: "Home") do
                home_icon
              end
              dock.with_item(label: "Inbox", active: true) do
                inbox_icon
              end
              dock.with_item(label: "Settings") do
                settings_icon
              end
            end
          end

          # Dock with links instead of buttons
          # @label With Links
          def with_links
            render(Component.new) do |dock|
              dock.with_item(label: "Home", href: "#home") do
                home_icon
              end
              dock.with_item(label: "Inbox", href: "#inbox", active: true) do
                inbox_icon
              end
              dock.with_item(label: "Settings", href: "#settings") do
                settings_icon
              end
            end
          end

          # Dock without labels (icons only)
          # @label Icons Only
          def icons_only
            render(Component.new) do |dock|
              dock.with_item do
                home_icon
              end
              dock.with_item(active: true) do
                inbox_icon
              end
              dock.with_item do
                settings_icon
              end
            end
          end

          private

          def home_icon
            '<svg class="size-[1.2em]" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><g fill="currentColor" stroke-linejoin="miter" stroke-linecap="butt"><polyline points="1 11 12 2 23 11" fill="none" stroke="currentColor" stroke-miterlimit="10" stroke-width="2"></polyline><path d="m5,13v7c0,1.105.895,2,2,2h10c1.105,0,2-.895,2-2v-7" fill="none" stroke="currentColor" stroke-linecap="square" stroke-miterlimit="10" stroke-width="2"></path><line x1="12" y1="22" x2="12" y2="18" fill="none" stroke="currentColor" stroke-linecap="square" stroke-miterlimit="10" stroke-width="2"></line></g></svg>'.html_safe
          end

          def inbox_icon
            '<svg class="size-[1.2em]" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><g fill="currentColor" stroke-linejoin="miter" stroke-linecap="butt"><polyline points="3 14 9 14 9 17 15 17 15 14 21 14" fill="none" stroke="currentColor" stroke-miterlimit="10" stroke-width="2"></polyline><rect x="3" y="3" width="18" height="18" rx="2" ry="2" fill="none" stroke="currentColor" stroke-linecap="square" stroke-miterlimit="10" stroke-width="2"></rect></g></svg>'.html_safe
          end

          def settings_icon
            '<svg class="size-[1.2em]" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><g fill="currentColor" stroke-linejoin="miter" stroke-linecap="butt"><circle cx="12" cy="12" r="3" fill="none" stroke="currentColor" stroke-linecap="square" stroke-miterlimit="10" stroke-width="2"></circle><path d="m22,13.25v-2.5l-2.318-.966c-.167-.581-.395-1.135-.682-1.654l.954-2.318-1.768-1.768-2.318.954c-.518-.287-1.073-.515-1.654-.682l-.966-2.318h-2.5l-.966,2.318c-.581.167-1.135.395-1.654.682l-2.318-.954-1.768,1.768.954,2.318c-.287.518-.515,1.073-.682,1.654l-2.318.966v2.5l2.318.966c.167.581.395,1.135.682,1.654l-.954,2.318,1.768,1.768,2.318-.954c.518.287,1.073.515,1.654.682l.966,2.318h2.5l.966-2.318c.581-.167,1.135-.395,1.654-.682l2.318.954,1.768-1.768-.954-2.318c.287-.518.515-1.073.682-1.654l2.318-.966Z" fill="none" stroke="currentColor" stroke-linecap="square" stroke-miterlimit="10" stroke-width="2"></path></g></svg>'.html_safe
          end
        end
      end
    end
  end
end

