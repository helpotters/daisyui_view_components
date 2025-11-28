# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      module Accordion
        class AccordionComponentPreview < ViewComponent::Preview
          # @param items text
          # @param name text
          # @param open_index number
          def default(items: nil, name: "my-accordion", open_index: 0)
            default_items = [
              {
                title: "How do I create an account?",
                content: 'Click the "Sign Up" button in the top right corner and follow the registration process.'
              },
              {
                title: "I forgot my password. What should I do?",
                content: 'Click on "Forgot Password" on the login page and follow the instructions sent to your email.'
              },
              {
                title: "How do I update my profile information?",
                content: 'Go to "My Account" settings and select "Edit Profile" to make changes.'
              }
            ]

            items_data = items ? JSON.parse(items) : default_items

            render(DaisyuiViewComponents::Ui::DataDisplay::Accordion::Component.new(
              items: items_data,
              name: name,
              open_index: open_index
            ))
          end

          def with_custom_name
            render(DaisyuiViewComponents::Ui::DataDisplay::Accordion::Component.new(
              items: [
                { title: "First item", content: "First content" },
                { title: "Second item", content: "Second content" }
              ],
              name: "custom-accordion-123"
            ))
          end

          def with_second_item_open
            render(DaisyuiViewComponents::Ui::DataDisplay::Accordion::Component.new(
              items: [
                { title: "First item", content: "First content" },
                { title: "Second item", content: "Second content (open by default)" },
                { title: "Third item", content: "Third content" }
              ],
              open_index: 1
            ))
          end
        end
      end
    end
  end
end
