# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataInput
      module Filter
        class FilterComponentPreview < ViewComponent::Preview
          # Basic filter with radio buttons and reset
          # @label Default (Form with Radios)
          def default
            render(Component.new(
              name: "frameworks",
              items: ["Svelte", "Vue", "React"]
            ))
          end

          # Filter without form (using div)
          # @label Without Form
          def without_form
            render(Component.new(
              name: "metaframeworks",
              items: ["All", "Sveltekit", "Nuxt", "Next.js"],
              use_form: false,
              reset_as_filter_reset: true
            ))
          end

          # Filter with checkboxes (multiple selection)
          # @label With Checkboxes
          def with_checkboxes
            render(Component.new(
              name: "frameworks",
              items: ["Svelte", "Vue", "React"],
              use_checkboxes: true
            ))
          end

          # Filter without reset button
          # @label No Reset
          def no_reset
            render(Component.new(
              name: "options",
              items: ["Option 1", "Option 2", "Option 3"],
              show_reset: false
            ))
          end

          # Filter with custom reset label
          # @label Custom Reset Label
          def custom_reset_label
            render(Component.new(
              name: "categories",
              items: ["All", "Tech", "Design", "Business"],
              reset_label: "Clear",
              use_form: false,
              reset_as_filter_reset: true
            ))
          end

          # Filter with many items
          # @label Many Items
          def many_items
            render(Component.new(
              name: "tags",
              items: ["JavaScript", "TypeScript", "Ruby", "Python", "Go", "Rust"]
            ))
          end
        end
      end
    end
  end
end

