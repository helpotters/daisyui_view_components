# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Layout
      module DrawerSidebar
        # Renders a drawer sidebar component with toggleable sidebar.
        #
        # Drawer is a grid layout that can show/hide a sidebar on the left or right
        # side of the page, based on screen size or a toggle checkbox.
        #
        # @example Basic drawer with sidebar
        #   <%= render DaisyuiViewComponents::Ui::Layout::DrawerSidebar::Component.new do |drawer| %>
        #     <% drawer.with_main_content do %>
        #       <label for="my-drawer" class="btn drawer-button">Open drawer</label>
        #       <p>Page content here</p>
        #     <% end %>
        #     <% drawer.with_sidebar do %>
        #       <ul class="menu bg-base-200 min-h-full w-80 p-4">
        #         <li><a>Sidebar Item 1</a></li>
        #         <li><a>Sidebar Item 2</a></li>
        #       </ul>
        #     <% end %>
        #   <% end %>
        #
        # @example Drawer open on large screens
        #   <%= render DaisyuiViewComponents::Ui::Layout::DrawerSidebar::Component.new(
        #     responsive_open: :lg
        #   ) do |drawer| %>
        #     ...
        #   <% end %>
        #
        # @example Drawer on right side
        #   <%= render DaisyuiViewComponents::Ui::Layout::DrawerSidebar::Component.new(
        #     placement: :end
        #   ) do |drawer| %>
        #     ...
        #   <% end %>
        #
        # @see https://daisyui.com/components/drawer/ DaisyUI Drawer Documentation
        class Component < ApplicationComponent
          # Slot for the main page content
          renders_one :main_content

          # Slot for the sidebar content
          renders_one :sidebar

          # @!attribute [r] drawer_id
          #   @return [String] Unique ID for the drawer toggle checkbox.
          #     Auto-generated if not provided.
          option :drawer_id, default: proc { "drawer-#{SecureRandom.hex(4)}" }

          # @!attribute [r] placement
          #   @return [Symbol, nil] The placement of the sidebar.
          #     :end places it on the right side. Default is left.
          option :placement, default: proc { nil }, type: proc { |v|
            v == :end ? :end : nil
          }

          # @!attribute [r] responsive_open
          #   @return [Symbol, nil] Breakpoint at which drawer is always open.
          #     Valid values: :sm, :md, :lg, :xl, :2xl
          option :responsive_open, default: proc { nil }, type: proc { |v|
            %i[sm md lg xl].include?(v) ? v : (v.to_s == "2xl" ? :"2xl" : nil)
          }

          # @!attribute [r] open
          #   @return [Boolean] Whether the drawer is forced open.
          option :open, default: proc { false }

          # @!attribute [r] sidebar_width
          #   @return [String] CSS class for sidebar width. Default is "w-80".
          option :sidebar_width, default: proc { "w-80" }

          # @!attribute [r] sidebar_bg
          #   @return [String] CSS class for sidebar background. Default is "bg-base-200".
          option :sidebar_bg, default: proc { "bg-base-200" }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the drawer container.
          option :css_classes, default: proc { "" }

          # @!attribute [r] content_classes
          #   @return [String] Additional CSS classes for the content area.
          option :content_classes, default: proc { "" }

          # @!attribute [r] sidebar_classes
          #   @return [String] Additional CSS classes for the sidebar wrapper.
          option :sidebar_classes, default: proc { "" }

          private

          # Builds the CSS class string for the drawer container.
          #
          # @return [String] The combined CSS classes
          # @api private
          def drawer_classes
            classes = ["drawer"]
            classes << "drawer-end" if placement == :end
            classes << "drawer-open" if open
            classes << "#{responsive_open}:drawer-open" if responsive_open
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the CSS class string for the content area.
          #
          # @return [String] The combined CSS classes
          # @api private
          def drawer_content_classes
            classes = ["drawer-content"]
            classes << content_classes unless content_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the CSS class string for the sidebar wrapper.
          #
          # @return [String] The combined CSS classes
          # @api private
          def drawer_side_classes
            classes = ["drawer-side"]
            classes << sidebar_classes unless sidebar_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the CSS class string for the sidebar content container.
          #
          # @return [String] The combined CSS classes
          # @api private
          def sidebar_container_classes
            classes = ["min-h-full", "p-4"]
            classes << sidebar_width
            classes << sidebar_bg
            classes.compact.join(" ")
          end
        end
      end
    end
  end
end

