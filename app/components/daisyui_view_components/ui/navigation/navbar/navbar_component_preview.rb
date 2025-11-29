# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Navigation
      module Navbar
        class NavbarComponentPreview < ViewComponent::Preview
          # Navbar with title only
          # @label Default
          def default
            render(Navbar::Component.new(css_classes: "bg-base-100 shadow-sm")) do |navbar|
              navbar.with_start do
                '<a class="btn btn-ghost text-xl">daisyUI</a>'.html_safe
              end
            end
          end

          # Navbar with title and icon
          # @label With Icon
          def with_icon
            render(Navbar::Component.new(css_classes: "bg-base-100 shadow-sm")) do |navbar|
              navbar.with_start do
                '<div class="flex-1">
                  <a class="btn btn-ghost text-xl">daisyUI</a>
                </div>'.html_safe
              end
              navbar.with_end_section do
                '<div class="flex-none">
                  <button class="btn btn-square btn-ghost">
                    <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" class="inline-block h-5 w-5 stroke-current">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 12h.01M12 12h.01M19 12h.01M6 12a1 1 0 11-2 0 1 1 0 012 0zm7 0a1 1 0 11-2 0 1 1 0 012 0zm7 0a1 1 0 11-2 0 1 1 0 012 0z"></path>
                    </svg>
                  </button>
                </div>'.html_safe
              end
            end
          end

          # Navbar with icon at start and end
          # @label With Icons
          def with_icons
            render(Navbar::Component.new(css_classes: "bg-base-100 shadow-sm")) do |navbar|
              navbar.with_start do
                '<div class="flex-none">
                  <button class="btn btn-square btn-ghost">
                    <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" class="inline-block h-5 w-5 stroke-current">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16"></path>
                    </svg>
                  </button>
                </div>'.html_safe
              end
              navbar.with_center do
                '<div class="flex-1">
                  <a class="btn btn-ghost text-xl">daisyUI</a>
                </div>'.html_safe
              end
              navbar.with_end_section do
                '<div class="flex-none">
                  <button class="btn btn-square btn-ghost">
                    <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" class="inline-block h-5 w-5 stroke-current">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 12h.01M12 12h.01M19 12h.01M6 12a1 1 0 11-2 0 1 1 0 012 0zm7 0a1 1 0 11-2 0 1 1 0 012 0zm7 0a1 1 0 11-2 0 1 1 0 012 0z"></path>
                    </svg>
                  </button>
                </div>'.html_safe
              end
            end
          end

          # Navbar with menu in center
          # @label With Menu
          def with_menu
            render(Navbar::Component.new(css_classes: "bg-base-100 shadow-sm")) do |navbar|
              navbar.with_start do
                '<a class="btn btn-ghost text-xl">daisyUI</a>'.html_safe
              end
              navbar.with_center do
                '<ul class="menu menu-horizontal px-1">
                  <li><a>Item 1</a></li>
                  <li><a>Item 2</a></li>
                  <li><a>Item 3</a></li>
                </ul>'.html_safe
              end
              navbar.with_end_section do
                '<a class="btn">Button</a>'.html_safe
              end
            end
          end

          # Navbar with colors
          # @label With Colors
          def with_colors
            render(Navbar::Component.new(css_classes: "bg-neutral text-neutral-content mb-2")) do |navbar|
              navbar.with_start do
                '<button class="btn btn-ghost text-xl">daisyUI</button>'.html_safe
              end
            end
          end
        end
      end
    end
  end
end

