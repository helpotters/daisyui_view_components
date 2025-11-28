# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Layout
      module Join
        class JoinComponentPreview < ViewComponent::Preview
          # Basic horizontal join with buttons
          # @label Default (Horizontal)
          def default
            render(Component.new) do
              '<button class="btn join-item">Button</button>
               <button class="btn join-item">Button</button>
               <button class="btn join-item">Button</button>'.html_safe
            end
          end

          # Vertical join
          # @label Vertical
          def vertical
            render(Component.new(direction: :vertical)) do
              '<button class="btn join-item">Button</button>
               <button class="btn join-item">Button</button>
               <button class="btn join-item">Button</button>'.html_safe
            end
          end

          # Responsive join (vertical on small, horizontal on large)
          # @label Responsive
          def responsive
            render(Component.new(responsive_direction: "join-vertical lg:join-horizontal")) do
              '<button class="btn join-item">Button</button>
               <button class="btn join-item">Button</button>
               <button class="btn join-item">Button</button>'.html_safe
            end
          end

          # Join with inputs and button
          # @label With Inputs
          def with_inputs
            render(Component.new) do
              '<input class="input join-item" placeholder="Email" />
               <button class="btn join-item">Subscribe</button>'.html_safe
            end
          end

          # Join with nested elements (join-item not direct child)
          # @label With Nested Elements
          def with_nested_elements
            render(Component.new) do
              '<div>
                 <div>
                   <input class="input join-item" placeholder="Search" />
                 </div>
               </div>
               <select class="select join-item">
                 <option disabled selected>Filter</option>
                 <option>Sci-fi</option>
                 <option>Drama</option>
                 <option>Action</option>
               </select>
               <div class="indicator">
                 <span class="indicator-item badge badge-secondary">new</span>
                 <button class="btn join-item">Search</button>
               </div>'.html_safe
            end
          end

          # Join with custom border radius
          # @label Custom Border Radius
          def custom_border_radius
            render(Component.new) do
              '<input class="input join-item" placeholder="Email" />
               <button class="btn join-item rounded-r-full">Subscribe</button>'.html_safe
            end
          end

          # Join with radio inputs styled as buttons
          # @label Radio Buttons
          def radio_buttons
            render(Component.new) do
              '<input class="join-item btn" type="radio" name="options" aria-label="Radio 1" />
               <input class="join-item btn" type="radio" name="options" aria-label="Radio 2" />
               <input class="join-item btn" type="radio" name="options" aria-label="Radio 3" />'.html_safe
            end
          end

          # Join with multiple input types
          # @label Mixed Inputs
          def mixed_inputs
            render(Component.new) do
              '<input class="input join-item" placeholder="Search" />
               <select class="select join-item">
                 <option>All</option>
                 <option>Category 1</option>
                 <option>Category 2</option>
               </select>
               <button class="btn join-item">Go</button>'.html_safe
            end
          end

          # Vertical join with inputs
          # @label Vertical Inputs
          def vertical_inputs
            render(Component.new(direction: :vertical)) do
              '<input class="input join-item" placeholder="Email" />
               <input class="input join-item" placeholder="Password" />
               <button class="btn join-item">Login</button>'.html_safe
            end
          end
        end
      end
    end
  end
end

