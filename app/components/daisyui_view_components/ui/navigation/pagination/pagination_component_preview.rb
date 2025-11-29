# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Navigation
      module Pagination
        class PaginationComponentPreview < ViewComponent::Preview
          # Pagination with active button
          # @label Default
          def default
            render(Pagination::Component.new) do |pagination|
              pagination.with_item do
                "1"
              end
              pagination.with_item(active: true) do
                "2"
              end
              pagination.with_item do
                "3"
              end
              pagination.with_item do
                "4"
              end
            end
          end

          # All sizes
          # @label Sizes
          def sizes
            render(Pagination::Component.new) do |p|
              p.with_item(size: :xs) { "1" }
              p.with_item(size: :xs, active: true) { "2" }
              p.with_item(size: :xs) { "3" }
              p.with_item(size: :xs) { "4" }
            end
          end

          # Pagination with many pages
          # @label Many Pages
          def many_pages
            render(Pagination::Component.new) do |pagination|
              pagination.with_item do
                "1"
              end
              pagination.with_item do
                "2"
              end
              pagination.with_item(disabled: true) do
                "..."
              end
              pagination.with_item do
                "99"
              end
              pagination.with_item do
                "100"
              end
            end
          end

          # Extra small buttons with page info
          # @label Extra Small
          def extra_small
            render(Pagination::Component.new) do |pagination|
              pagination.with_item(size: :xs) do
                "«"
              end
              pagination.with_item(size: :xs) do
                "Page 22"
              end
              pagination.with_item(size: :xs) do
                "»"
              end
            end
          end

          # Previous/Next outline buttons with equal width
          # @label Previous Next
          def previous_next
            render(Pagination::Component.new(css_classes: "grid grid-cols-2")) do |pagination|
              pagination.with_item(button_style: :outline) do
                "Previous page"
              end
              pagination.with_item(button_style: :outline) do
                "Next"
              end
            end
          end

          # Using radio inputs
          # @label Radio Inputs
          def radio_inputs
            render(Pagination::Component.new) do |pagination|
              pagination.with_item(tag: :input, button_style: :square, css_classes: "checked", options: { name: "options", "aria-label": "1" }) do
              end
              pagination.with_item(tag: :input, button_style: :square, options: { name: "options", "aria-label": "2" }) do
              end
              pagination.with_item(tag: :input, button_style: :square, options: { name: "options", "aria-label": "3" }) do
              end
              pagination.with_item(tag: :input, button_style: :square, options: { name: "options", "aria-label": "4" }) do
              end
            end
          end
        end
      end
    end
  end
end

