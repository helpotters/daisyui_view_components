# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataInput
      module Calendar
        class CalendarComponentPreview < ViewComponent::Preview
          # @label Default
          # @notes Basic calendar with default settings
          def default
            render(DaisyuiViewComponents::Ui::DataInput::Calendar::Component.new)
          end

          # @label With Initial Value
          # @notes Calendar with a pre-selected date
          def with_value
            render(DaisyuiViewComponents::Ui::DataInput::Calendar::Component.new(
              value: "2024-12-25"
            ))
          end

          # @label Date Range Constraints
          # @notes Calendar with min and max date limits
          def with_constraints
            render(DaisyuiViewComponents::Ui::DataInput::Calendar::Component.new(
              min: "2024-01-01",
              max: "2024-12-31",
              value: "2024-06-15"
            ))
          end

          # @label Date Picker Dropdown
          # @notes Calendar as a dropdown date picker
          def picker
            render(DaisyuiViewComponents::Ui::DataInput::Calendar::Component.new(
              picker: true,
              placeholder: "Pick a date"
            ))
          end

          # @label Date Picker with Value
          # @notes Date picker with a pre-selected date
          def picker_with_value
            render(DaisyuiViewComponents::Ui::DataInput::Calendar::Component.new(
              picker: true,
              value: "2024-11-28",
              placeholder: "Select date"
            ))
          end

          # @label Two Months
          # @notes Calendar showing two months side by side
          def two_months
            render(DaisyuiViewComponents::Ui::DataInput::Calendar::Component.new(
              months: 2
            ))
          end

          # @label Three Months
          # @notes Calendar showing three months
          def three_months
            render(DaisyuiViewComponents::Ui::DataInput::Calendar::Component.new(
              months: 3
            ))
          end

          # @label Show Outside Days
          # @notes Calendar showing days from adjacent months
          def with_outside_days
            render(DaisyuiViewComponents::Ui::DataInput::Calendar::Component.new(
              show_outside_days: true
            ))
          end

          # @label Monday First
          # @notes Calendar with Monday as the first day of the week
          def monday_first
            render(DaisyuiViewComponents::Ui::DataInput::Calendar::Component.new(
              first_day_of_week: 1
            ))
          end

          # @label German Locale
          # @notes Calendar with German locale formatting
          def german_locale
            render(DaisyuiViewComponents::Ui::DataInput::Calendar::Component.new(
              locale: "de-DE",
              first_day_of_week: 1
            ))
          end

          # @label Japanese Locale
          # @notes Calendar with Japanese locale formatting
          def japanese_locale
            render(DaisyuiViewComponents::Ui::DataInput::Calendar::Component.new(
              locale: "ja-JP"
            ))
          end

          # @label Readonly
          # @notes Calendar in read-only mode
          def readonly
            render(DaisyuiViewComponents::Ui::DataInput::Calendar::Component.new(
              value: "2024-11-28",
              readonly: true
            ))
          end

          # @label Disabled
          # @notes Calendar in disabled state
          def disabled
            render(DaisyuiViewComponents::Ui::DataInput::Calendar::Component.new(
              value: "2024-11-28",
              disabled: true
            ))
          end

          # @label Disabled Picker
          # @notes Date picker in disabled state
          def disabled_picker
            render(DaisyuiViewComponents::Ui::DataInput::Calendar::Component.new(
              picker: true,
              placeholder: "Unavailable",
              disabled: true
            ))
          end

          # @label Custom Styling
          # @notes Calendar with custom CSS classes
          def custom_styling
            render(DaisyuiViewComponents::Ui::DataInput::Calendar::Component.new(
              css_classes: "shadow-xl border-primary"
            ))
          end

          # @label Full Featured Picker
          # @notes Date picker with all common options
          def full_featured_picker
            render(DaisyuiViewComponents::Ui::DataInput::Calendar::Component.new(
              picker: true,
              placeholder: "Choose a date",
              min: "2024-01-01",
              max: "2025-12-31",
              locale: "en-US",
              first_day_of_week: 0,
              show_outside_days: true
            ))
          end
        end
      end
    end
  end
end

