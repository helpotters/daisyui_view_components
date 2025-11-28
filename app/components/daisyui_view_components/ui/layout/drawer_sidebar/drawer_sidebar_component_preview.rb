# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Layout
      module DrawerSidebar
        class DrawerSidebarComponentPreview < ViewComponent::Preview
          # Basic drawer with sidebar
          # @label Default
          def default
            render(Component.new(drawer_id: "preview-drawer-default")) do |drawer|
              drawer.with_main_content do
                content_html("preview-drawer-default", "Open drawer")
              end
              drawer.with_sidebar do
                sidebar_menu_html
              end
            end
          end

          # Drawer with sidebar on the right side
          # @label Right Side (End)
          def right_side
            render(Component.new(drawer_id: "preview-drawer-right", placement: :end)) do |drawer|
              drawer.with_main_content do
                content_html("preview-drawer-right", "Open drawer (right side)")
              end
              drawer.with_sidebar do
                sidebar_menu_html
              end
            end
          end

          # Drawer that's always open on large screens
          # @label Responsive Open
          def responsive_open
            render(Component.new(drawer_id: "preview-drawer-responsive", responsive_open: :lg)) do |drawer|
              drawer.with_main_content do
                '<div class="p-4">
                  <label for="preview-drawer-responsive" class="btn btn-primary drawer-button lg:hidden">Open drawer</label>
                  <p class="mt-4">This drawer is always visible on large screens (lg breakpoint and above).</p>
                </div>'.html_safe
              end
              drawer.with_sidebar do
                sidebar_menu_html
              end
            end
          end

          # Drawer that's forced open
          # @label Always Open
          def always_open
            render(Component.new(drawer_id: "preview-drawer-open", open: true)) do |drawer|
              drawer.with_main_content do
                '<div class="p-4">
                  <p>This drawer is forced to always be open using <code>open: true</code>.</p>
                </div>'.html_safe
              end
              drawer.with_sidebar do
                sidebar_menu_html
              end
            end
          end

          # Drawer with navbar (desktop menu + mobile drawer)
          # @label With Navbar
          def with_navbar
            render(Component.new(drawer_id: "preview-drawer-navbar", responsive_open: :lg)) do |drawer|
              drawer.with_main_content do
                '<div class="flex flex-col">
                  <div class="navbar bg-base-300 w-full">
                    <div class="flex-none lg:hidden">
                      <label for="preview-drawer-navbar" aria-label="open sidebar" class="btn btn-square btn-ghost">
                        <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" class="inline-block h-6 w-6 stroke-current">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16"></path>
                        </svg>
                      </label>
                    </div>
                    <div class="mx-2 flex-1 px-2">Navbar Title</div>
                    <div class="hidden flex-none lg:block">
                      <ul class="menu menu-horizontal">
                        <li><a>Navbar Item 1</a></li>
                        <li><a>Navbar Item 2</a></li>
                      </ul>
                    </div>
                  </div>
                  <div class="p-4">
                    <p>Change screen size to show/hide menu</p>
                  </div>
                </div>'.html_safe
              end
              drawer.with_sidebar do
                sidebar_menu_html
              end
            end
          end

          private

          def content_html(drawer_id, button_text)
            "<div class=\"p-4\">
              <label for=\"#{drawer_id}\" class=\"btn btn-primary drawer-button\">#{button_text}</label>
              <p class=\"mt-4\">Click the button above to open the sidebar drawer.</p>
            </div>".html_safe
          end

          def sidebar_menu_html
            '<ul class="menu bg-base-200 min-h-full w-80 p-4">
              <li><a>Sidebar Item 1</a></li>
              <li><a>Sidebar Item 2</a></li>
              <li><a>Sidebar Item 3</a></li>
            </ul>'.html_safe
          end
        end
      end
    end
  end
end
