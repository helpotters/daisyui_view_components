# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Actions
      module Modal
        class ModalComponentPreview < ViewComponent::Preview
          # Basic dialog modal with open button
          # @label Default
          def default
            render(Modal::Component.new(id: "my_modal_1", show_open_button: true)) do |modal|
              modal.with_box do
                '<h3 class="text-lg font-bold">Hello!</h3>
                <p class="py-4">Press ESC key or click the button below to close</p>'.html_safe
              end
              modal.with_action do
                '<form method="dialog">
                  <button class="btn">Close</button>
                </form>'.html_safe
              end
            end
          end

          # Dialog modal that closes when clicked outside
          # @label With Backdrop
          def with_backdrop
            render(Modal::Component.new(id: "my_modal_2", show_open_button: true)) do |modal|
              modal.with_box do
                '<h3 class="text-lg font-bold">Hello!</h3>
                <p class="py-4">Press ESC key or click outside to close</p>'.html_safe
              end
              modal.with_backdrop do
                '<form method="dialog">
                  <button>close</button>
                </form>'.html_safe
              end
            end
          end

          # Modal with top placement
          # @label Top Placement
          def top_placement
            render(Modal::Component.new(id: "my_modal_3", placement: :top, show_open_button: true)) do |modal|
              modal.with_box do
                '<h3 class="text-lg font-bold">Top Modal</h3>
                <p class="py-4">This modal is positioned at the top</p>'.html_safe
              end
              modal.with_action do
                '<form method="dialog">
                  <button class="btn">Close</button>
                </form>'.html_safe
              end
            end
          end

          # Modal with bottom placement
          # @label Bottom Placement
          def bottom_placement
            render(Modal::Component.new(id: "my_modal_4", placement: :bottom, show_open_button: true)) do |modal|
              modal.with_box do
                '<h3 class="text-lg font-bold">Bottom Modal</h3>
                <p class="py-4">This modal is positioned at the bottom</p>'.html_safe
              end
              modal.with_action do
                '<form method="dialog">
                  <button class="btn">Close</button>
                </form>'.html_safe
              end
            end
          end

          # Modal with start placement
          # @label Start Placement
          def start_placement
            render(Modal::Component.new(id: "my_modal_5", placement: :start, show_open_button: true)) do |modal|
              modal.with_box do
                '<h3 class="text-lg font-bold">Start Modal</h3>
                <p class="py-4">This modal is positioned at the start (left)</p>'.html_safe
              end
              modal.with_action do
                '<form method="dialog">
                  <button class="btn">Close</button>
                </form>'.html_safe
              end
            end
          end

          # Modal with end placement
          # @label End Placement
          def end_placement
            render(Modal::Component.new(id: "my_modal_6", placement: :end, show_open_button: true)) do |modal|
              modal.with_box do
                '<h3 class="text-lg font-bold">End Modal</h3>
                <p class="py-4">This modal is positioned at the end (right)</p>'.html_safe
              end
              modal.with_action do
                '<form method="dialog">
                  <button class="btn">Close</button>
                </form>'.html_safe
              end
            end
          end

          # Complex modal with custom content
          # @label Complex Example
          def complex_example
            render(Modal::Component.new(id: "my_modal_7", css_classes: "w-11/12 max-w-5xl", show_open_button: true)) do |modal|
              modal.with_box do
                '<h3 class="text-lg font-bold">Congratulations random Internet user!</h3>
                <p class="py-4">You\'ve been selected for a chance to get one year of subscription to use Wikipedia for free!</p>
                <div class="flex gap-2">
                  <button class="btn btn-primary">Claim</button>
                  <button class="btn btn-ghost">Cancel</button>
                </div>'.html_safe
              end
              modal.with_action do
                '<form method="dialog">
                  <button class="btn">Close</button>
                </form>'.html_safe
              end
              modal.with_backdrop do
                '<form method="dialog">
                  <button>close</button>
                </form>'.html_safe
              end
            end
          end

          # Modal that is always open (for preview purposes)
          # @label Always Open
          def always_open
            render(Modal::Component.new(id: "my_modal_8", open: true)) do |modal|
              modal.with_box do
                '<h3 class="text-lg font-bold">Always Open Modal</h3>
                <p class="py-4">This modal is forced open for preview purposes.</p>'.html_safe
              end
              modal.with_action do
                '<form method="dialog">
                  <button class="btn">Close</button>
                </form>'.html_safe
              end
            end
          end
        end
      end
    end
  end
end

