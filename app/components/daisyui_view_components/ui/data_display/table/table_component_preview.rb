# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      module Table
        class TableComponentPreview < ViewComponent::Preview
          # Basic table
          # @label Default
          def default
            render(Component.new) do |table|
              table.with_thead do
                '<tr>
                  <th></th>
                  <th>Name</th>
                  <th>Job</th>
                  <th>Favorite Color</th>
                </tr>'.html_safe
              end
              table.with_tbody do
                '<tr>
                  <th>1</th>
                  <td>Cy Ganderton</td>
                  <td>Quality Control Specialist</td>
                  <td>Blue</td>
                </tr>
                <tr>
                  <th>2</th>
                  <td>Hart Hagerty</td>
                  <td>Desktop Support Technician</td>
                  <td>Purple</td>
                </tr>
                <tr>
                  <th>3</th>
                  <td>Brice Swyre</td>
                  <td>Tax Accountant</td>
                  <td>Red</td>
                </tr>'.html_safe
              end
            end
          end

          # Table with zebra stripes
          # @label Zebra Stripes
          def zebra_stripes
            render(Component.new(zebra: true)) do |table|
              table.with_thead do
                '<tr>
                  <th></th>
                  <th>Name</th>
                  <th>Job</th>
                  <th>Favorite Color</th>
                </tr>'.html_safe
              end
              table.with_tbody do
                '<tr>
                  <th>1</th>
                  <td>Cy Ganderton</td>
                  <td>Quality Control Specialist</td>
                  <td>Blue</td>
                </tr>
                <tr>
                  <th>2</th>
                  <td>Hart Hagerty</td>
                  <td>Desktop Support Technician</td>
                  <td>Purple</td>
                </tr>
                <tr>
                  <th>3</th>
                  <td>Brice Swyre</td>
                  <td>Tax Accountant</td>
                  <td>Red</td>
                </tr>'.html_safe
              end
            end
          end

          # Table with border and background
          # @label With Border
          def with_border
            render(Component.new(wrapper_classes: "rounded-box border border-base-content/5 bg-base-100")) do |table|
              table.with_thead do
                '<tr>
                  <th></th>
                  <th>Name</th>
                  <th>Job</th>
                  <th>Favorite Color</th>
                </tr>'.html_safe
              end
              table.with_tbody do
                '<tr>
                  <th>1</th>
                  <td>Cy Ganderton</td>
                  <td>Quality Control Specialist</td>
                  <td>Blue</td>
                </tr>
                <tr>
                  <th>2</th>
                  <td>Hart Hagerty</td>
                  <td>Desktop Support Technician</td>
                  <td>Purple</td>
                </tr>
                <tr>
                  <th>3</th>
                  <td>Brice Swyre</td>
                  <td>Tax Accountant</td>
                  <td>Red</td>
                </tr>'.html_safe
              end
            end
          end

          # Table sizes
          # @label Sizes
          def sizes
            render(Component.new(size: :xs, css_classes: "mb-4")) do |table|
              table.with_thead do
                '<tr><th>XS Size</th><th>Name</th><th>Job</th></tr>'.html_safe
              end
              table.with_tbody do
                '<tr><th>1</th><td>Cy Ganderton</td><td>Quality Control Specialist</td></tr>'.html_safe
              end
            end
          end

          # Table with pinned rows
          # @label Pinned Rows
          def pinned_rows
            render(Component.new(pin_rows: true, wrapper_classes: "max-h-96")) do |table|
              table.with_thead do
                '<tr>
                  <th></th>
                  <th>Name</th>
                  <th>Job</th>
                  <th>Favorite Color</th>
                </tr>'.html_safe
              end
              table.with_tbody do
                (1..20).map do |i|
                  "<tr>
                    <th>#{i}</th>
                    <td>Person #{i}</td>
                    <td>Job #{i}</td>
                    <td>Color #{i}</td>
                  </tr>".html_safe
                end.join.html_safe
              end
            end
          end

          # Table with pinned columns
          # @label Pinned Columns
          def pinned_columns
            render(Component.new(pin_cols: true, wrapper_classes: "max-w-md")) do |table|
              table.with_thead do
                '<tr>
                  <th></th>
                  <th>Name</th>
                  <th>Job</th>
                  <th>Company</th>
                  <th>Location</th>
                  <th>Last Login</th>
                  <th>Favorite Color</th>
                </tr>'.html_safe
              end
              table.with_tbody do
                '<tr>
                  <th>1</th>
                  <td>Cy Ganderton</td>
                  <td>Quality Control Specialist</td>
                  <td>Littel, Schaden and Vandervort</td>
                  <td>Canada</td>
                  <td>12/16/2020</td>
                  <td>Blue</td>
                </tr>
                <tr>
                  <th>2</th>
                  <td>Hart Hagerty</td>
                  <td>Desktop Support Technician</td>
                  <td>Zemlak, Daniel and Leannon</td>
                  <td>United States</td>
                  <td>12/5/2020</td>
                  <td>Purple</td>
                </tr>
                <tr>
                  <th>3</th>
                  <td>Brice Swyre</td>
                  <td>Tax Accountant</td>
                  <td>Carroll Group</td>
                  <td>China</td>
                  <td>8/15/2020</td>
                  <td>Red</td>
                </tr>'.html_safe
              end
            end
          end

          # Table with footer
          # @label With Footer
          def with_footer
            render(Component.new) do |table|
              table.with_thead do
                '<tr>
                  <th></th>
                  <th>Name</th>
                  <th>Job</th>
                  <th>Favorite Color</th>
                </tr>'.html_safe
              end
              table.with_tbody do
                '<tr>
                  <th>1</th>
                  <td>Cy Ganderton</td>
                  <td>Quality Control Specialist</td>
                  <td>Blue</td>
                </tr>
                <tr>
                  <th>2</th>
                  <td>Hart Hagerty</td>
                  <td>Desktop Support Technician</td>
                  <td>Purple</td>
                </tr>
                <tr>
                  <th>3</th>
                  <td>Brice Swyre</td>
                  <td>Tax Accountant</td>
                  <td>Red</td>
                </tr>'.html_safe
              end
              table.with_tfoot do
                '<tr>
                  <th></th>
                  <td>Name</td>
                  <td>Job</td>
                  <td>Favorite Color</td>
                </tr>'.html_safe
              end
            end
          end

          # Table with all features
          # @label Full Featured
          def full_featured
            render(Component.new(
              zebra: true,
              pin_rows: true,
              wrapper_classes: "max-h-96 rounded-box border border-base-content/5 bg-base-100"
            )) do |table|
              table.with_thead do
                '<tr>
                  <th></th>
                  <th>Name</th>
                  <th>Job</th>
                  <th>Company</th>
                  <th>Location</th>
                  <th>Last Login</th>
                  <th>Favorite Color</th>
                </tr>'.html_safe
              end
              table.with_tbody do
                (1..15).map do |i|
                  "<tr>
                    <th>#{i}</th>
                    <td>Person #{i}</td>
                    <td>Job #{i}</td>
                    <td>Company #{i}</td>
                    <td>Location #{i}</td>
                    <td>#{i}/#{i}/2020</td>
                    <td>Color #{i}</td>
                  </tr>".html_safe
                end.join.html_safe
              end
              table.with_tfoot do
                '<tr>
                  <th></th>
                  <td>Name</td>
                  <td>Job</td>
                  <td>company</td>
                  <td>location</td>
                  <td>Last Login</td>
                  <td>Favorite Color</td>
                </tr>'.html_safe
              end
            end
          end
        end
      end
    end
  end
end

