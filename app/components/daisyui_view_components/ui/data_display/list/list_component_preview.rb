# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      module List
        class ListComponentPreview < ViewComponent::Preview
          # Basic list with rows
          # @label Default
          def default
            render(Component.new(css_classes: "bg-base-100 rounded-box shadow-md")) do |list|
              list.with_row do
                '<div><img class="size-10 rounded-box" src="https://img.daisyui.com/images/profile/demo/[email protected]"/></div>
                 <div>
                   <div>Dio Lupa</div>
                   <div class="text-xs uppercase font-semibold opacity-60">Remaining Reason</div>
                 </div>
                 <button class="btn btn-square btn-ghost">
                   <svg class="size-[1.2em]" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><g stroke-linejoin="round" stroke-linecap="round" stroke-width="2" fill="none" stroke="currentColor"><path d="M6 3L20 12 6 21 6 3z"></path></g></svg>
                 </button>
                 <button class="btn btn-square btn-ghost">
                   <svg class="size-[1.2em]" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><g stroke-linejoin="round" stroke-linecap="round" stroke-width="2" fill="none" stroke="currentColor"><path d="M19 14c1.49-1.46 3-3.21 3-5.5A5.5 5.5 0 0 0 16.5 3c-1.76 0-3 .5-4.5 2-1.5-1.5-2.74-2-4.5-2A5.5 5.5 0 0 0 2 8.5c0 2.3 1.5 4.05 3 5.5l7 7Z"></path></g></svg>
                 </button>'.html_safe
              end
              list.with_row do
                '<div><img class="size-10 rounded-box" src="https://img.daisyui.com/images/profile/demo/[email protected]"/></div>
                 <div>
                   <div>Ellie Beilish</div>
                   <div class="text-xs uppercase font-semibold opacity-60">Bears of a fever</div>
                 </div>
                 <button class="btn btn-square btn-ghost">
                   <svg class="size-[1.2em]" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><g stroke-linejoin="round" stroke-linecap="round" stroke-width="2" fill="none" stroke="currentColor"><path d="M6 3L20 12 6 21 6 3z"></path></g></svg>
                 </button>
                 <button class="btn btn-square btn-ghost">
                   <svg class="size-[1.2em]" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><g stroke-linejoin="round" stroke-linecap="round" stroke-width="2" fill="none" stroke="currentColor"><path d="M19 14c1.49-1.46 3-3.21 3-5.5A5.5 5.5 0 0 0 16.5 3c-1.76 0-3 .5-4.5 2-1.5-1.5-2.74-2-4.5-2A5.5 5.5 0 0 0 2 8.5c0 2.3 1.5 4.05 3 5.5l7 7Z"></path></g></svg>
                 </button>'.html_safe
              end
              list.with_row do
                '<div><img class="size-10 rounded-box" src="https://img.daisyui.com/images/profile/demo/[email protected]"/></div>
                 <div>
                   <div>Sabrino Gardener</div>
                   <div class="text-xs uppercase font-semibold opacity-60">Cappuccino</div>
                 </div>
                 <button class="btn btn-square btn-ghost">
                   <svg class="size-[1.2em]" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><g stroke-linejoin="round" stroke-linecap="round" stroke-width="2" fill="none" stroke="currentColor"><path d="M6 3L20 12 6 21 6 3z"></path></g></svg>
                 </button>
                 <button class="btn btn-square btn-ghost">
                   <svg class="size-[1.2em]" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><g stroke-linejoin="round" stroke-linecap="round" stroke-width="2" fill="none" stroke="currentColor"><path d="M19 14c1.49-1.46 3-3.21 3-5.5A5.5 5.5 0 0 0 16.5 3c-1.76 0-3 .5-4.5 2-1.5-1.5-2.74-2-4.5-2A5.5 5.5 0 0 0 2 8.5c0 2.3 1.5 4.05 3 5.5l7 7Z"></path></g></svg>
                 </button>'.html_safe
              end
              '<li class="p-4 pb-2 text-xs opacity-60 tracking-wide">Most played songs this week</li>'.html_safe
            end
          end

          # List with wrap modifier (list-col-wrap)
          # @label With Wrap
          def with_wrap
            render(Component.new(css_classes: "bg-base-100 rounded-box shadow-md")) do |list|
              list.with_row do
                '<div><img class="size-10 rounded-box" src="https://img.daisyui.com/images/profile/demo/[email protected]"/></div>
                 <div>
                   <div>Ellie Beilish</div>
                   <div class="text-xs uppercase font-semibold opacity-60">Bears of a fever</div>
                 </div>
                 <p class="list-col-wrap text-xs">
                   "Bears of a Fever" captivated audiences with its intense energy and mysterious lyrics. Its popularity skyrocketed after fans shared it widely online, earning Ellie critical acclaim.
                 </p>
                 <button class="btn btn-square btn-ghost">
                   <svg class="size-[1.2em]" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><g stroke-linejoin="round" stroke-linecap="round" stroke-width="2" fill="none" stroke="currentColor"><path d="M6 3L20 12 6 21 6 3z"></path></g></svg>
                 </button>
                 <button class="btn btn-square btn-ghost">
                   <svg class="size-[1.2em]" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><g stroke-linejoin="round" stroke-linecap="round" stroke-width="2" fill="none" stroke="currentColor"><path d="M19 14c1.49-1.46 3-3.21 3-5.5A5.5 5.5 0 0 0 16.5 3c-1.76 0-3 .5-4.5 2-1.5-1.5-2.74-2-4.5-2A5.5 5.5 0 0 0 2 8.5c0 2.3 1.5 4.05 3 5.5l7 7Z"></path></g></svg>
                 </button>'.html_safe
              end
            end
          end

          # Simple list with text items
          # @label Simple List
          def simple_list
            render(Component.new(css_classes: "bg-base-100 rounded-box shadow-md")) do |list|
              list.with_row do
                '<div>Item 1</div>
                 <div class="list-col-grow">Description for item 1</div>'.html_safe
              end
              list.with_row do
                '<div>Item 2</div>
                 <div class="list-col-grow">Description for item 2</div>'.html_safe
              end
              list.with_row do
                '<div>Item 3</div>
                 <div class="list-col-grow">Description for item 3</div>'.html_safe
              end
            end
          end

          # List with grow modifier (list-col-grow)
          # @label With Grow
          def with_grow
            render(Component.new(css_classes: "bg-base-100 rounded-box shadow-md")) do |list|
              list.with_row do
                '<div>Label</div>
                 <div class="list-col-grow">This column grows to fill remaining space</div>
                 <div>Action</div>'.html_safe
              end
              list.with_row do
                '<div>Another Label</div>
                 <div class="list-col-grow">This also grows</div>
                 <div>Action</div>'.html_safe
              end
            end
          end

          # List with mixed content
          # @label Mixed Content
          def mixed_content
            render(Component.new(css_classes: "bg-base-100 rounded-box shadow-md")) do |list|
              list.with_row do
                '<div class="flex items-center gap-2">
                   <input type="checkbox" class="checkbox" />
                   <span>Task 1</span>
                 </div>
                 <div class="list-col-grow">Complete the project documentation</div>
                 <button class="btn btn-sm">Edit</button>'.html_safe
              end
              list.with_row do
                '<div class="flex items-center gap-2">
                   <input type="checkbox" class="checkbox" checked />
                   <span>Task 2</span>
                 </div>
                 <div class="list-col-grow">Review code changes</div>
                 <button class="btn btn-sm">Edit</button>'.html_safe
              end
              '<li class="p-4 pb-2 text-xs opacity-60 tracking-wide">Task List</li>'.html_safe
            end
          end
        end
      end
    end
  end
end

