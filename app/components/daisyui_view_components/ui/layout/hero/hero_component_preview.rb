# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Layout
      module Hero
        class HeroComponentPreview < ViewComponent::Preview
          # Centered hero with title and description
          # @label Default (Centered)
          def default
            render(Component.new(css_classes: "bg-base-200")) do |hero|
              hero.with_hero_content do
                '<div class="max-w-md">
                  <h1 class="text-5xl font-bold">Hello there</h1>
                  <p class="py-6">
                    Provident cupiditate voluptatem et in. Quaerat fugiat ut assumenda excepturi exercitationem
                    quasi. In deleniti eaque aut repudiandae et a id nisi.
                  </p>
                  <button class="btn btn-primary">Get Started</button>
                </div>'.html_safe
              end
            end
          end

          # Hero with figure/image
          # @label With Figure
          def with_figure
            render(Component.new(css_classes: "bg-base-200")) do |hero|
              hero.with_figure do
                '<img
                  src="https://img.daisyui.com/images/stock/photo-1635805737707-575885ab0820.webp"
                  class="max-w-sm rounded-lg shadow-2xl"
                  alt="Hero image"
                />'.html_safe
              end
              hero.with_hero_content do
                '<div>
                  <h1 class="text-5xl font-bold">Box Office News!</h1>
                  <p class="py-6">
                    Provident cupiditate voluptatem et in. Quaerat fugiat ut assumenda excepturi exercitationem
                    quasi. In deleniti eaque aut repudiandae et a id nisi.
                  </p>
                  <button class="btn btn-primary">Get Started</button>
                </div>'.html_safe
              end
            end
          end

          # Hero with reversed figure order
          # @label Reversed Figure
          def reversed_figure
            render(Component.new(css_classes: "bg-base-200", reverse: true)) do |hero|
              hero.with_figure do
                '<img
                  src="https://img.daisyui.com/images/stock/photo-1635805737707-575885ab0820.webp"
                  class="max-w-sm rounded-lg shadow-2xl"
                  alt="Hero image"
                />'.html_safe
              end
              hero.with_hero_content do
                '<div class="text-center lg:text-left">
                  <h1 class="text-5xl font-bold">Box Office News!</h1>
                  <p class="py-6">
                    Provident cupiditate voluptatem et in. Quaerat fugiat ut assumenda excepturi exercitationem
                    quasi. In deleniti eaque aut repudiandae et a id nisi.
                  </p>
                  <button class="btn btn-primary">Get Started</button>
                </div>'.html_safe
              end
            end
          end

          # Hero with background image and overlay
          # @label With Background Image
          def with_background_image
            render(Component.new(
              background_image: "https://img.daisyui.com/images/stock/photo-1507358522600-9f71e620c44e.webp"
            )) do |hero|
              hero.with_hero_content do
                '<div class="max-w-md text-center">
                  <h1 class="mb-5 text-5xl font-bold text-neutral-content">Hello there</h1>
                  <p class="mb-5 text-neutral-content">
                    Provident cupiditate voluptatem et in. Quaerat fugiat ut assumenda excepturi exercitationem
                    quasi. In deleniti eaque aut repudiandae et a id nisi.
                  </p>
                  <button class="btn btn-primary">Get Started</button>
                </div>'.html_safe
              end
            end
          end

          # Hero with custom overlay
          # @label Custom Overlay
          def custom_overlay
            render(Component.new(
              background_image: "https://img.daisyui.com/images/stock/photo-1507358522600-9f71e620c44e.webp",
              show_overlay: true
            )) do |hero|
              hero.with_overlay do
                '<div class="hero-overlay bg-opacity-60"></div>'.html_safe
              end
              hero.with_hero_content do
                '<div class="max-w-md text-center">
                  <h1 class="mb-5 text-5xl font-bold text-neutral-content">Hello there</h1>
                  <p class="mb-5 text-neutral-content">
                    Provident cupiditate voluptatem et in.
                  </p>
                </div>'.html_safe
              end
            end
          end

          # Hero with smaller height
          # @label Small Height
          def small_height
            render(Component.new(
              min_height: "min-h-96",
              css_classes: "bg-base-200"
            )) do |hero|
              hero.with_hero_content do
                '<div class="max-w-md text-center">
                  <h1 class="text-4xl font-bold">Compact Hero</h1>
                  <p class="py-4">A smaller hero section for banners.</p>
                  <button class="btn btn-primary">Learn More</button>
                </div>'.html_safe
              end
            end
          end

          # Hero with login form
          # @label With Login Form
          def with_login_form
            render(Component.new(css_classes: "bg-base-200")) do |hero|
              hero.with_hero_content do
                '<div class="flex-col lg:flex-row-reverse">
                  <div class="text-center lg:text-left">
                    <h1 class="text-5xl font-bold">Login now!</h1>
                    <p class="py-6">
                      Provident cupiditate voluptatem et in. Quaerat fugiat ut assumenda excepturi exercitationem
                      quasi. In deleniti eaque aut repudiandae et a id nisi.
                    </p>
                  </div>
                  <div class="card bg-base-100 w-full max-w-sm shrink-0 shadow-2xl">
                    <div class="card-body">
                      <fieldset class="fieldset">
                        <label class="label">Email</label>
                        <input type="email" class="input" placeholder="Email" />
                        <label class="label">Password</label>
                        <input type="password" class="input" placeholder="Password" />
                        <div><a class="link link-hover">Forgot password?</a></div>
                        <button class="btn btn-neutral mt-4">Login</button>
                      </fieldset>
                    </div>
                  </div>
                </div>'.html_safe
              end
            end
          end
        end
      end
    end
  end
end

