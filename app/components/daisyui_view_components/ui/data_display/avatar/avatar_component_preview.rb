# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      module Avatar
        class AvatarComponentPreview < ViewComponent::Preview
          def default
            render(DaisyuiViewComponents::Ui::DataDisplay::Avatar::Component.new(
              src: "https://img.daisyui.com/images/profile/demo/[email protected]",
              alt: "User avatar",
              size: 24
            ))
          end

          def sizes
            render_with_template
          end

          def with_online_status
            render(DaisyuiViewComponents::Ui::DataDisplay::Avatar::Component.new(
              src: "https://img.daisyui.com/images/profile/demo/[email protected]",
              size: 24,
              rounded: "rounded-full",
              status: :online
            ))
          end

          def with_offline_status
            render(DaisyuiViewComponents::Ui::DataDisplay::Avatar::Component.new(
              src: "https://img.daisyui.com/images/profile/demo/[email protected]",
              size: 24,
              rounded: "rounded-full",
              status: :offline
            ))
          end

          def placeholder
            render(DaisyuiViewComponents::Ui::DataDisplay::Avatar::Component.new(
              placeholder: "D",
              size: 24
            ))
          end

          def rounded_variants
            render_with_template
          end

          def placeholder_sizes
            render_with_template
          end
        end
      end
    end
  end
end
