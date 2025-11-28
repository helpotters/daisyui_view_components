# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataInput
      module Label
        class LabelComponentPreview < ViewComponent::Preview
          # Regular label (span with label class)
          # @label Default (Regular)
          def default
            render(Component.new(text: "Label Text"))
          end

          # Label before input
          # @label Before Input
          def before_input
            '<label class="input">
              '.html_safe +
            render(Component.new(text: "https://")) +
            '<input type="text" placeholder="URL" />
            </label>'.html_safe
          end

          # Label after input
          # @label After Input
          def after_input
            '<label class="input">
              <input type="text" placeholder="domain name" />
              '.html_safe +
            render(Component.new(text: ".com")) +
            '</label>'.html_safe
          end

          # Label for select
          # @label For Select
          def for_select
            '<label class="select">
              '.html_safe +
            render(Component.new(text: "Type")) +
            '<select>
                <option>Personal</option>
                <option>Business</option>
              </select>
            </label>'.html_safe
          end

          # Label for date input
          # @label For Date Input
          def for_date_input
            '<label class="input">
              '.html_safe +
            render(Component.new(text: "Publish date")) +
            '<input type="date" />
            </label>'.html_safe
          end

          # Floating label
          # @label Floating
          def floating
            render(Component.new(text: "Your Email", floating: true)) do
              '<input type="text" placeholder="[email protected]" class="input input-md" />'.html_safe
            end
          end

          # Floating label with different sizes
          # @label Floating Sizes
          def floating_sizes
            render do
              [
                render(Component.new(text: "Extra Small", floating: true)) do
                  '<input type="text" placeholder="Extra Small" class="input input-xs" />'.html_safe
                end,
                render(Component.new(text: "Small", floating: true)) do
                  '<input type="text" placeholder="Small" class="input input-sm" />'.html_safe
                end,
                render(Component.new(text: "Medium", floating: true)) do
                  '<input type="text" placeholder="Medium" class="input input-md" />'.html_safe
                end,
                render(Component.new(text: "Large", floating: true)) do
                  '<input type="text" placeholder="Large" class="input input-lg" />'.html_safe
                end,
                render(Component.new(text: "Extra Large", floating: true)) do
                  '<input type="text" placeholder="Extra Large" class="input input-xl" />'.html_safe
                end
              ].join("\n").html_safe
            end
          end

          # Multiple labels in a form
          # @label Form Example
          def form_example
            '<div class="space-y-4">
              <label class="input">
                '.html_safe +
            render(Component.new(text: "Email")) +
            '<input type="email" placeholder="[email protected]" />
              </label>
              <label class="input">
                '.html_safe +
            render(Component.new(text: "Password")) +
            '<input type="password" placeholder="Password" />
              </label>
              <label class="select">
                '.html_safe +
            render(Component.new(text: "Country")) +
            '<select>
                  <option>United States</option>
                  <option>Canada</option>
                  <option>United Kingdom</option>
                </select>
              </label>
            </div>'.html_safe
          end
        end
      end
    end
  end
end

