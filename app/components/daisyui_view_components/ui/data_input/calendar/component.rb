# frozen_string_literal: true

require "securerandom"

module DaisyuiViewComponents
  module Ui
    module DataInput
      # Calendar component module for date selection.
      #
      # Calendars provide an intuitive interface for users to select dates.
      # This component wraps the Cally web component with DaisyUI styling.
      module Calendar
        # Renders a calendar component for date selection.
        #
        # This component uses the Cally web component library for the calendar
        # functionality and applies DaisyUI's `cally` class for consistent styling.
        # Supports both inline calendar display and date picker dropdown modes.
        #
        # @note Requires the Cally web component to be loaded in your application.
        #   Add via CDN: <script type="module" src="https://unpkg.com/cally"></script>
        #   Or install: npm i cally && import "cally"
        #
        # @example Basic calendar
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Calendar::Component.new %>
        #
        # @example Calendar with initial value
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Calendar::Component.new(
        #     value: "2024-12-25"
        #   ) %>
        #
        # @example Calendar with date constraints
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Calendar::Component.new(
        #     min: "2024-01-01",
        #     max: "2024-12-31"
        #   ) %>
        #
        # @example Date picker dropdown mode
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Calendar::Component.new(
        #     picker: true,
        #     placeholder: "Select a date"
        #   ) %>
        #
        # @example Multi-month calendar
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Calendar::Component.new(
        #     months: 2
        #   ) %>
        #
        # @example Custom locale and first day of week
        #   <%= render DaisyuiViewComponents::Ui::DataInput::Calendar::Component.new(
        #     locale: "de-DE",
        #     first_day_of_week: 1
        #   ) %>
        #
        # @see https://daisyui.com/components/calendar/ DaisyUI Calendar Documentation
        # @see https://github.com/WickyNilaliams/cally Cally Web Component
        class Component < ApplicationComponent
          # @!attribute [r] value
          #   @return [String, nil] The initial selected date in YYYY-MM-DD format.
          option :value, default: proc { nil }

          # @!attribute [r] min
          #   @return [String, nil] The minimum selectable date in YYYY-MM-DD format.
          option :min, default: proc { nil }

          # @!attribute [r] max
          #   @return [String, nil] The maximum selectable date in YYYY-MM-DD format.
          option :max, default: proc { nil }

          # @!attribute [r] locale
          #   @return [String, nil] The locale for date formatting (e.g., "en-US", "de-DE").
          option :locale, default: proc { nil }

          # @!attribute [r] first_day_of_week
          #   @return [Integer, nil] The first day of the week (0 = Sunday, 1 = Monday, etc.).
          option :first_day_of_week, default: proc { nil }

          # @!attribute [r] months
          #   @return [Integer] The number of months to display. Defaults to 1.
          option :months, default: proc { 1 }, type: proc { |v| v.to_i.positive? ? v.to_i : 1 }

          # @!attribute [r] show_outside_days
          #   @return [Boolean] Whether to show days from adjacent months.
          option :show_outside_days, default: proc { false }

          # @!attribute [r] picker
          #   @return [Boolean] Whether to render as a date picker dropdown.
          option :picker, default: proc { false }

          # @!attribute [r] placeholder
          #   @return [String] The placeholder text for the picker button.
          option :placeholder, default: proc { "Pick a date" }

          # @!attribute [r] readonly
          #   @return [Boolean] Whether the calendar is read-only.
          option :readonly, default: proc { false }

          # @!attribute [r] disabled
          #   @return [Boolean] Whether the calendar is disabled.
          option :disabled, default: proc { false }

          # @!attribute [r] name
          #   @return [String, nil] The name attribute for form submission.
          option :name, default: proc { nil }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the calendar container.
          option :css_classes, default: proc { "" }

          # @!attribute [r] html_options
          #   @return [Hash] Additional HTML attributes for the calendar-date element.
          option :html_options, default: proc { {} }

          private

          # Generates a unique ID for the calendar instance.
          #
          # @return [String] A unique identifier for the calendar
          # @api private
          def calendar_id
            @calendar_id ||= "calendar-#{SecureRandom.hex(4)}"
          end

          # Generates a unique ID for the popover element.
          #
          # @return [String] A unique identifier for the popover
          # @api private
          def popover_id
            @popover_id ||= "#{calendar_id}-popover"
          end

          # Builds the CSS class string for the calendar-date element.
          #
          # @return [String] The combined CSS classes
          # @api private
          def calendar_classes
            classes = ["cally"]
            classes << "bg-base-100 border border-base-300 shadow-lg rounded-box" unless picker
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the CSS class string for picker mode calendar.
          #
          # @return [String] The CSS classes for picker calendar
          # @api private
          def picker_calendar_classes
            "cally"
          end

          # Builds HTML attributes for the calendar-date element.
          #
          # @return [Hash] The combined HTML attributes
          # @api private
          def calendar_attributes
            attrs = { class: picker ? picker_calendar_classes : calendar_classes }
            attrs[:value] = value if value
            attrs[:min] = min if min
            attrs[:max] = max if max
            attrs[:locale] = locale if locale
            attrs[:firstDayOfWeek] = first_day_of_week if first_day_of_week
            attrs[:showOutsideDays] = "" if show_outside_days
            attrs[:readonly] = "" if readonly
            attrs[:disabled] = "" if disabled
            attrs.merge(html_options)
          end

          # Builds attribute string for the calendar-date element.
          #
          # @return [String] HTML attribute string
          # @api private
          def calendar_attributes_string
            calendar_attributes.map do |key, val|
              if val == ""
                key.to_s.gsub("_", "-")
              elsif val
                "#{key.to_s.gsub('_', '-')}=\"#{ERB::Util.html_escape(val)}\""
              end
            end.compact.join(" ")
          end

          # Builds HTML attributes for the picker button.
          #
          # @return [Hash] The button HTML attributes
          # @api private
          def picker_button_attributes
            {
              id: calendar_id,
              class: "input input-border",
              popovertarget: popover_id,
              style: "anchor-name: --#{calendar_id}",
              disabled: disabled || nil
            }.compact
          end

          # Builds HTML attributes for the popover container.
          #
          # @return [Hash] The popover HTML attributes
          # @api private
          def popover_attributes
            {
              id: popover_id,
              popover: true,
              class: "dropdown bg-base-100 rounded-box shadow-lg",
              style: "position-anchor: --#{calendar_id}"
            }
          end

          # Generates the onChange handler for the picker mode.
          #
          # @return [String] JavaScript expression for updating button text
          # @api private
          def picker_onchange_handler
            "document.getElementById('#{calendar_id}').innerText = this.value"
          end

          # Generates the SVG for the previous month navigation arrow.
          #
          # @return [String] The SVG markup for the previous arrow
          # @api private
          def previous_arrow_svg
            <<~SVG.html_safe
              <svg aria-label="Previous" class="fill-current size-4" slot="previous" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                <path fill="currentColor" d="M15.75 19.5 8.25 12l7.5-7.5"></path>
              </svg>
            SVG
          end

          # Generates the SVG for the next month navigation arrow.
          #
          # @return [String] The SVG markup for the next arrow
          # @api private
          def next_arrow_svg
            <<~SVG.html_safe
              <svg aria-label="Next" class="fill-current size-4" slot="next" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                <path fill="currentColor" d="m8.25 4.5 7.5 7.5-7.5 7.5"></path>
              </svg>
            SVG
          end

          # Generates the calendar-month elements based on the months option.
          #
          # @return [String] The calendar-month elements markup
          # @api private
          def calendar_months_markup
            if months == 1
              "<calendar-month></calendar-month>"
            else
              (0...months).map { |i| "<calendar-month offset=\"#{i}\"></calendar-month>" }.join("\n")
            end.html_safe
          end

          # Returns the display text for the picker button.
          #
          # @return [String] The button text (value or placeholder)
          # @api private
          def picker_display_text
            value.presence || placeholder
          end
        end
      end
    end
  end
end

