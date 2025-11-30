# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Feedback
      module Toast
        class ToastComponentPreview < ViewComponent::Preview
          # Toast with alert inside (default position: bottom-right)
          # @label Default (With Alert)
          def default
            render(Component.new) do
              '<div role="alert" class="alert alert-info">
                <span>New message arrived.</span>
              </div>'.html_safe
            end
          end

          # Toast positioned top-left
          # @label Top Start
          def top_start
            render(Component.new(
              horizontal_placement: :start,
              vertical_placement: :top
            )) do
              '<div role="alert" class="alert alert-info">
                <span>New mail arrived.</span>
              </div>
              <div role="alert" class="alert alert-success">
                <span>Message sent successfully.</span>
              </div>'.html_safe
            end
          end

          # Toast positioned top-center
          # @label Top Center
          def top_center
            render(Component.new(
              horizontal_placement: :center,
              vertical_placement: :top
            )) do
              '<div role="alert" class="alert alert-info">
                <span>New mail arrived.</span>
              </div>
              <div role="alert" class="alert alert-success">
                <span>Message sent successfully.</span>
              </div>'.html_safe
            end
          end

          # Toast positioned top-right
          # @label Top End
          def top_end
            render(Component.new(
              horizontal_placement: :end,
              vertical_placement: :top
            )) do
              '<div role="alert" class="alert alert-info">
                <span>New mail arrived.</span>
              </div>
              <div role="alert" class="alert alert-success">
                <span>Message sent successfully.</span>
              </div>'.html_safe
            end
          end

          # Toast positioned middle-left
          # @label Middle Start
          def middle_start
            render(Component.new(
              horizontal_placement: :start,
              vertical_placement: :middle
            )) do
              '<div role="alert" class="alert alert-info">
                <span>New mail arrived.</span>
              </div>
              <div role="alert" class="alert alert-success">
                <span>Message sent successfully.</span>
              </div>'.html_safe
            end
          end

          # Toast positioned middle-center
          # @label Middle Center
          def middle_center
            render(Component.new(
              horizontal_placement: :center,
              vertical_placement: :middle
            )) do
              '<div role="alert" class="alert alert-info">
                <span>New mail arrived.</span>
              </div>
              <div role="alert" class="alert alert-success">
                <span>Message sent successfully.</span>
              </div>'.html_safe
            end
          end

          # Toast positioned middle-right
          # @label Middle End
          def middle_end
            render(Component.new(
              horizontal_placement: :end,
              vertical_placement: :middle
            )) do
              '<div role="alert" class="alert alert-info">
                <span>New mail arrived.</span>
              </div>
              <div role="alert" class="alert alert-success">
                <span>Message sent successfully.</span>
              </div>'.html_safe
            end
          end

          # Toast positioned bottom-left (default vertical)
          # @label Bottom Start
          def bottom_start
            render(Component.new(
              horizontal_placement: :start
            )) do
              '<div role="alert" class="alert alert-info">
                <span>New mail arrived.</span>
              </div>
              <div role="alert" class="alert alert-success">
                <span>Message sent successfully.</span>
              </div>'.html_safe
            end
          end

          # Toast positioned bottom-center (default vertical)
          # @label Bottom Center
          def bottom_center
            render(Component.new(
              horizontal_placement: :center
            )) do
              '<div role="alert" class="alert alert-info">
                <span>New mail arrived.</span>
              </div>
              <div role="alert" class="alert alert-success">
                <span>Message sent successfully.</span>
              </div>'.html_safe
            end
          end

          # Toast positioned bottom-right (default position)
          # @label Bottom End (Default)
          def bottom_end
            render(Component.new) do
              render(DaisyuiViewComponents::Ui::Feedback::Alert::Component.new(
                message: "New mail arrived.",
                color: :info
              ))
              render(DaisyuiViewComponents::Ui::Feedback::Alert::Component.new(
                message: "Message sent successfully.",
                color: :success
              ))
            end
          end
        end
      end
    end
  end
end

