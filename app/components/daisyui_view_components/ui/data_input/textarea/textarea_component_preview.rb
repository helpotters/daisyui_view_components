# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataInput
      module Textarea
        class TextareaComponentPreview < ViewComponent::Preview
          # Basic textarea
          # @label Default
          def default
            render(Component.new(placeholder: "Bio"))
          end

          # Ghost style (no background)
          # @label Ghost
          def ghost
            render(Component.new(placeholder: "Bio", ghost: true))
          end

          # With form control and labels using fieldset
          # @label With Fieldset
          def with_fieldset
            render(DaisyuiViewComponents::Ui::DataInput::Fieldset::Component.new) do |fieldset|
              fieldset.with_legend { "Your bio" }
              render(Component.new(placeholder: "Bio", css_classes: "h-24"))
              '<div class="label">Optional</div>'.html_safe
            end
          end

          # Textarea colors
          # @label Colors
          def colors
            render do
              [
                render(Component.new(placeholder: "Primary", color: :primary)),
                render(Component.new(placeholder: "Secondary", color: :secondary)),
                render(Component.new(placeholder: "Accent", color: :accent)),
                render(Component.new(placeholder: "Neutral", color: :neutral)),
                render(Component.new(placeholder: "Info", color: :info)),
                render(Component.new(placeholder: "Success", color: :success)),
                render(Component.new(placeholder: "Warning", color: :warning)),
                render(Component.new(placeholder: "Error", color: :error))
              ].join("\n").html_safe
            end
          end

          # Textarea sizes
          # @label Sizes
          def sizes
            render do
              [
                render(Component.new(placeholder: "Bio", size: :xs)),
                render(Component.new(placeholder: "Bio", size: :sm)),
                render(Component.new(placeholder: "Bio", size: :md)),
                render(Component.new(placeholder: "Bio", size: :lg)),
                render(Component.new(placeholder: "Bio", size: :xl))
              ].join("\n").html_safe
            end
          end

          # Disabled textarea
          # @label Disabled
          def disabled
            render(Component.new(placeholder: "Bio", disabled: true))
          end

          # Textarea with value
          # @label With Value
          def with_value
            render(Component.new(
              value: "This is some pre-filled text in the textarea.",
              rows: 4
            ))
          end

          # Textarea with custom rows
          # @label Custom Rows
          def custom_rows
            render(Component.new(placeholder: "Bio", rows: 6))
          end

          # Required textarea
          # @label Required
          def required
            render(Component.new(placeholder: "Bio", required: true))
          end

          # Readonly textarea
          # @label Readonly
          def readonly
            render(Component.new(
              value: "This textarea is readonly and cannot be edited.",
              readonly: true
            ))
          end
        end
      end
    end
  end
end

