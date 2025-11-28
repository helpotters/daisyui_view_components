# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      module Badge
        class BadgeComponentPreview < ViewComponent::Preview
          def default
            render(DaisyuiViewComponents::Ui::DataDisplay::Badge::Component.new(
              text: "Badge"
            ))
          end

          def sizes
            render_with_template
          end

          def colors
            render_with_template
          end

          def styles
            render_with_template
          end

          def with_style_and_color
            render(DaisyuiViewComponents::Ui::DataDisplay::Badge::Component.new(
              text: "Success",
              color: :success,
              style: :soft
            ))
          end

          def as_div
            render(DaisyuiViewComponents::Ui::DataDisplay::Badge::Component.new(
              text: "+99",
              size: "sm",
              color: :secondary,
              tag: :div
            ))
          end
        end
      end
    end
  end
end
