# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      module Hover3dCard
        class Hover3dCardComponentPreview < ViewComponent::Preview
          # Basic 3D image hover effect
          # @label Default (Image)
          def default
            render(Component.new) do
              '<figure class="max-w-100 rounded-2xl">
                <img src="https://img.daisyui.com/images/stock/creditcard.webp" alt="3D card" />
              </figure>'.html_safe
            end
          end

          # 3D card hover effect
          # @label Card
          def card
            render(Component.new) do
              '<div class="card w-96 bg-black text-white bg-[radial-gradient(circle_at_bottom_left,#ffffff04_35%,transparent_36%),radial-gradient(circle_at_top_right,#ffffff04_35%,transparent_36%)] bg-size-[4.95em_4.95em]">
                <div class="card-body">
                  <div class="flex justify-between mb-10">
                    <div class="font-bold">BANK OF LATVERIA</div>
                    <div class="text-5xl opacity-10">❁</div>
                  </div>
                  <div class="text-lg mb-4 opacity-40">0210 8820 1150 0222</div>
                  <div class="flex justify-between">
                    <div>
                      <div class="text-xs opacity-20">CARD HOLDER</div>
                      <div>VICTOR VON D.</div>
                    </div>
                    <div>
                      <div class="text-xs opacity-20">EXPIRES</div>
                      <div>29/08</div>
                    </div>
                  </div>
                </div>
              </div>'.html_safe
            end
          end

          # 3D card as a clickable link
          # @label As Link
          def as_link
            render(Component.new(href: "#", css_classes: "my-12 mx-2 cursor-pointer")) do
              '<div class="card w-96 bg-black text-white bg-[radial-gradient(circle_at_bottom_left,#ffffff04_35%,transparent_36%),radial-gradient(circle_at_top_right,#ffffff04_35%,transparent_36%)] bg-size-[4.95em_4.95em]">
                <div class="card-body">
                  <div class="flex justify-between mb-10">
                    <div class="font-bold">BANK OF LATVERIA</div>
                    <div class="text-5xl opacity-10">❁</div>
                  </div>
                  <div class="text-lg mb-4 opacity-40">0210 8820 1150 0222</div>
                  <div class="flex justify-between">
                    <div>
                      <div class="text-xs opacity-20">CARD HOLDER</div>
                      <div>VICTOR VON D.</div>
                    </div>
                    <div>
                      <div class="text-xs opacity-20">EXPIRES</div>
                      <div>29/08</div>
                    </div>
                  </div>
                </div>
              </div>'.html_safe
            end
          end

          # Single card example (hover to see 3D effect)
          # @label Single Card
          def single_card
            render(Component.new) do
              '<figure class="w-60 rounded-2xl">
                <img src="https://img.daisyui.com/images/stock/card-1.webp" alt="Tailwind CSS 3D card" />
              </figure>'.html_safe
            end
          end

          # 3D card with custom styling
          # @label Custom Styling
          def custom_styling
            render(Component.new(css_classes: "w-60")) do
              '<figure class="w-60 rounded-2xl">
                <img src="https://img.daisyui.com/images/stock/card-1.webp" alt="Tailwind CSS 3D card" />
              </figure>'.html_safe
            end
          end
        end
      end
    end
  end
end

