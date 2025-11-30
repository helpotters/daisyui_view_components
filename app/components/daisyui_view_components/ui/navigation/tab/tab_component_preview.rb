# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Navigation
      module Tab
        class TabComponentPreview < ViewComponent::Preview
          # Basic tabs
          # @label Default
          def default
            render(DaisyuiViewComponents::Ui::Navigation::Tab::Component.new) do |tabs|
              tabs.with_item(href: "#") { "Tab 1" }
              tabs.with_item(href: "#", active: true) { "Tab 2" }
              tabs.with_item(href: "#") { "Tab 3" }
            end
          end

          # Tabs with border style
          # @label Border Style
          def border_style
            render(DaisyuiViewComponents::Ui::Navigation::Tab::Component.new(style: :border)) do |tabs|
              tabs.with_item(href: "#") do
                "Tab 1"
              end
              tabs.with_item(href: "#", active: true) do
                "Tab 2"
              end
              tabs.with_item(href: "#") do
                "Tab 3"
              end
            end
          end

          # Tabs with lift style
          # @label Lift Style
          def lift_style
            render(DaisyuiViewComponents::Ui::Navigation::Tab::Component.new(style: :lift)) do |tabs|
              tabs.with_item(href: "#") do
                "Tab 1"
              end
              tabs.with_item(href: "#", active: true) do
                "Tab 2"
              end
              tabs.with_item(href: "#") do
                "Tab 3"
              end
            end
          end

          # Tabs with box style
          # @label Box Style
          def box_style
            render(DaisyuiViewComponents::Ui::Navigation::Tab::Component.new(style: :box)) do |tabs|
              tabs.with_item(href: "#") do
                "Tab 1"
              end
              tabs.with_item(href: "#", active: true) do
                "Tab 2"
              end
              tabs.with_item(href: "#") do
                "Tab 3"
              end
            end
          end

          # Tabs with bottom placement
          # @label Bottom Placement
          def bottom_placement
            render(DaisyuiViewComponents::Ui::Navigation::Tab::Component.new(placement: :bottom)) do |tabs|
              tabs.with_item(href: "#") do
                "Tab 1"
              end
              tabs.with_item(href: "#", active: true) do
                "Tab 2"
              end
              tabs.with_item(href: "#") do
                "Tab 3"
              end
            end
          end

          # Tabs with different sizes
          # @label Sizes
          def sizes
            render_with_template
          end

          # Tabs with active and disabled states
          # @label States
          def states
            render(DaisyuiViewComponents::Ui::Navigation::Tab::Component.new) do |tabs|
              tabs.with_item(href: "#") do
                "Normal Tab"
              end
              tabs.with_item(href: "#", active: true) do
                "Active Tab"
              end
              tabs.with_item(href: "#", disabled: true) do
                "Disabled Tab"
              end
            end
          end

          # Tabs with buttons instead of links
          # @label Buttons
          def buttons
            render(DaisyuiViewComponents::Ui::Navigation::Tab::Component.new(style: :lift)) do |tabs|
              tabs.with_item(active: true) do
                "Button Tab 1"
              end
              tabs.with_item do
                "Button Tab 2"
              end
              tabs.with_item do
                "Button Tab 3"
              end
            end
          end

          # Tabs with custom content
          # @label Custom Content
          def custom_content
            render(DaisyuiViewComponents::Ui::Navigation::Tab::Component.new(style: :box)) do |tabs|
              tabs.with_item(href: "#") do
                '<svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 12l2-2m0 0l7-7 7 7M5 10v10a1 1 0 001 1h3m10-11l2 2m-2-2v10a1 1 0 01-1 1h-3m-6 0a1 1 0 001-1v-4a1 1 0 011-1h2a1 1 0 011 1v4a1 1 0 001 1m-6 0h6" /></svg>'.html_safe
              end
              tabs.with_item(href: "#", active: true) do
                '<svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" /></svg>'.html_safe
              end
              tabs.with_item(href: "#") do
                '<svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z" /></svg>'.html_safe
              end
            end
          end
        end
      end
    end
  end
end
