# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      # Table component module for displaying data in a table format.
      #
      # Tables can be used to show a list of data in a table format. They support
      # zebra stripes, pinned rows/columns, and various sizes.
      module Table
        # Renders a Table component for displaying data in a table format.
        #
        # Tables support zebra stripes, pinned rows/columns, and various sizes.
        # Use slots for thead, tbody, and tfoot sections.
        #
        # @example Basic table
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Table::Component.new do |table| %>
        #     <% table.with_thead do %>
        #       <tr>
        #         <th>Name</th>
        #         <th>Job</th>
        #         <th>Favorite Color</th>
        #       </tr>
        #     <% end %>
        #     <% table.with_tbody do %>
        #       <tr>
        #         <td>Cy Ganderton</td>
        #         <td>Quality Control Specialist</td>
        #         <td>Blue</td>
        #       </tr>
        #     <% end %>
        #   <% end %>
        #
        # @example Table with zebra stripes
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Table::Component.new(zebra: true) do |table| %>
        #     <% table.with_thead do %>
        #       <tr><th>Name</th><th>Job</th></tr>
        #     <% end %>
        #     <% table.with_tbody do %>
        #       <tr><td>John</td><td>Developer</td></tr>
        #     <% end %>
        #   <% end %>
        #
        # @see https://daisyui.com/components/table/ DaisyUI Table Documentation
        class Component < ApplicationComponent
          # Slot for table header
          renders_one :thead

          # Slot for table body
          renders_one :tbody

          # Slot for table footer
          renders_one :tfoot

          # @!attribute [r] zebra
          #   @return [Boolean] Whether to show zebra stripe rows.
          option :zebra, default: proc { false }

          # @!attribute [r] pin_rows
          #   @return [Boolean] Whether to make thead and tfoot rows sticky.
          option :pin_rows, default: proc { false }

          # @!attribute [r] pin_cols
          #   @return [Boolean] Whether to make th columns sticky.
          option :pin_cols, default: proc { false }

          # @!attribute [r] size
          #   @return [Symbol, nil] The size variant of the table.
          #     Valid values: :xs, :sm, :md, :lg, :xl.
          #     When nil, uses the default size (md).
          option :size, default: proc { nil }, type: proc { |v|
            %i[xs sm md lg xl].include?(v) ? v : nil
          }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes to apply to the table.
          option :css_classes, default: proc { "" }

          # @!attribute [r] wrapper_classes
          #   @return [String] Additional CSS classes to apply to the table wrapper (overflow-x-auto container).
          option :wrapper_classes, default: proc { "" }

          private

          # Builds the CSS class string for the table.
          #
          # @return [String] The combined CSS classes for the table
          # @api private
          def table_classes
            classes = ["table"]
            classes << "table-zebra" if zebra
            classes << "table-pin-rows" if pin_rows
            classes << "table-pin-cols" if pin_cols
            classes << "table-#{size}" if size
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the CSS class string for the table wrapper.
          #
          # @return [String] The combined CSS classes for the wrapper
          # @api private
          def wrapper_classes_string
            classes = ["overflow-x-auto"]
            classes << wrapper_classes unless wrapper_classes.empty?
            classes.compact.join(" ")
          end
        end
      end
    end
  end
end

