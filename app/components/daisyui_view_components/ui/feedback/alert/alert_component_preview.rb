# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Feedback
      module Alert
        class AlertComponentPreview < ViewComponent::Preview
          def default
            render(DaisyuiViewComponents::Ui::Feedback::Alert::Component.new(
              message: "12 unread messages. Tap to see.",
              color: :info
            ))
          end

          def info
            render(DaisyuiViewComponents::Ui::Feedback::Alert::Component.new(
              message: "New software update available.",
              color: :info
            ))
          end

          def success
            render(DaisyuiViewComponents::Ui::Feedback::Alert::Component.new(
              message: "Your purchase has been confirmed!",
              color: :success
            ))
          end

          def warning
            render(DaisyuiViewComponents::Ui::Feedback::Alert::Component.new(
              message: "Warning: This action cannot be undone.",
              color: :warning
            ))
          end

          def error
            render(DaisyuiViewComponents::Ui::Feedback::Alert::Component.new(
              message: "Error: Something went wrong.",
              color: :error
            ))
          end

          def with_title_and_description
            render(DaisyuiViewComponents::Ui::Feedback::Alert::Component.new(
              title: "New message!",
              description: "You have 1 unread message",
              color: :info
            ))
          end

          def with_style_outline
            render(DaisyuiViewComponents::Ui::Feedback::Alert::Component.new(
              message: "This is an outline alert",
              color: :info,
              style: :outline
            ))
          end

          def with_style_soft
            render(DaisyuiViewComponents::Ui::Feedback::Alert::Component.new(
              message: "This is a soft style alert",
              color: :success,
              style: :soft
            ))
          end

          def with_actions
            render(DaisyuiViewComponents::Ui::Feedback::Alert::Component.new(
              message: "we use cookies for no reason.",
              color: :info,
              direction: :vertical,
              actions: '<button class="btn btn-sm">Deny</button> <button class="btn btn-sm btn-primary">Accept</button>'.html_safe
            ))
          end
        end
      end
    end
  end
end
