# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataInput
      module Fieldset
        class FieldsetComponentPreview < ViewComponent::Preview
          # Basic fieldset with legend and description
          # @label Default
          def default
            render(Component.new(legend: "Page title")) do
              '<input type="text" class="input" placeholder="My awesome page" />
              <p class="label">You can edit page title later on from settings</p>'.html_safe
            end
          end

          # Fieldset with border
          # @label With Border
          def with_border
            render(Component.new(legend: "Page title", bordered: true)) do
              '<input type="text" class="input" placeholder="My awesome page" />
              <p class="label">You can edit page title later on from settings</p>'.html_safe
            end
          end

          # Fieldset without background
          # @label No Background
          def no_background
            render(Component.new(legend: "Page title", bg: false, bordered: true)) do
              '<input type="text" class="input" placeholder="My awesome page" />
              <p class="label">You can edit page title later on from settings</p>'.html_safe
            end
          end

          # Fieldset with multiple inputs
          # @label Multiple Inputs
          def multiple_inputs
            render(Component.new(legend: "Page details", bordered: true, width: "w-xs")) do
              '<label class="label">Title</label>
              <input type="text" class="input" placeholder="My awesome page" />

              <label class="label">Slug</label>
              <input type="text" class="input" placeholder="my-awesome-page" />

              <label class="label">Author</label>
              <input type="text" class="input" placeholder="Name" />'.html_safe
            end
          end

          # Fieldset with join items
          # @label With Join Items
          def with_join
            render(Component.new(legend: "Settings", bordered: true, width: "w-xs")) do
              '<div class="join">
                <input type="text" class="input join-item" placeholder="Product name" />
                <button class="btn join-item">save</button>
              </div>'.html_safe
            end
          end

          # Login form example
          # @label Login Form
          def login_form
            render(Component.new(legend: "Login", bordered: true, width: "w-xs")) do
              '<label class="label">Email</label>
              <input type="email" class="input" placeholder="Email" />

              <label class="label">Password</label>
              <input type="password" class="input" placeholder="Password" />

              <button class="btn btn-neutral mt-4">Login</button>'.html_safe
            end
          end

          # Disabled fieldset
          # @label Disabled
          def disabled
            render(Component.new(legend: "Account Settings", bordered: true, width: "w-xs", disabled: true)) do
              '<label class="label">Username</label>
              <input type="text" class="input" placeholder="Username" value="johndoe" />

              <label class="label">Email</label>
              <input type="email" class="input" placeholder="Email" value="john@example.com" />

              <button class="btn btn-primary mt-4">Save</button>'.html_safe
            end
          end

          # Fieldset without rounded corners
          # @label Not Rounded
          def not_rounded
            render(Component.new(legend: "Square Fieldset", bordered: true, rounded: false, width: "w-xs")) do
              '<input type="text" class="input" placeholder="Enter text..." />'.html_safe
            end
          end

          # Fieldset full width
          # @label Full Width
          def full_width
            render(Component.new(legend: "Full Width Form", bordered: true, width: "w-full")) do
              '<label class="label">Description</label>
              <textarea class="textarea w-full" placeholder="Enter description..."></textarea>

              <button class="btn btn-primary mt-4">Submit</button>'.html_safe
            end
          end
        end
      end
    end
  end
end

