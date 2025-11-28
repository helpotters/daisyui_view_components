# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Layout
      module Hero
        # Renders a hero component for displaying a large box or image with title and description.
        #
        # Hero is typically used for landing pages, banners, or prominent call-to-action sections.
        #
        # @example Centered hero
        #   <%= render DaisyuiViewComponents::Ui::Layout::Hero::Component.new do |hero| %>
        #     <% hero.with_hero_content do %>
        #       <h1 class="text-5xl font-bold">Hello there</h1>
        #       <p class="py-6">Provident cupiditate voluptatem et in.</p>
        #       <button class="btn btn-primary">Get Started</button>
        #     <% end %>
        #   <% end %>
        #
        # @example Hero with figure/image
        #   <%= render DaisyuiViewComponents::Ui::Layout::Hero::Component.new do |hero| %>
        #     <% hero.with_figure do %>
        #       <img src="image.jpg" class="max-w-sm rounded-lg shadow-2xl" />
        #     <% end %>
        #     <% hero.with_hero_content do %>
        #       <h1 class="text-5xl font-bold">Box Office News!</h1>
        #       <p class="py-6">Provident cupiditate voluptatem et in.</p>
        #     <% end %>
        #   <% end %>
        #
        # @example Hero with background image and overlay
        #   <%= render DaisyuiViewComponents::Ui::Layout::Hero::Component.new(
        #     background_image: "https://example.com/image.jpg"
        #   ) do |hero| %>
        #     <% hero.with_hero_content do %>
        #       <h1 class="text-5xl font-bold">Hello there</h1>
        #     <% end %>
        #   <% end %>
        #
        # @see https://daisyui.com/components/hero/ DaisyUI Hero Documentation
        class Component < ApplicationComponent
          # Slot for the main content
          renders_one :hero_content

          # Slot for figure/image
          renders_one :figure

          # Slot for custom overlay
          renders_one :overlay

          # @!attribute [r] min_height
          #   @return [String] Minimum height class (e.g., "min-h-screen", "min-h-96").
          option :min_height, default: proc { "min-h-screen" }

          # @!attribute [r] background_image
          #   @return [String, nil] URL for background image.
          option :background_image, default: proc { nil }

          # @!attribute [r] show_overlay
          #   @return [Boolean] Whether to show overlay (auto-shown if background_image is set).
          option :show_overlay, default: proc { nil }

          # @!attribute [r] center
          #   @return [Boolean] Whether to center the content.
          option :center, default: proc { false }

          # @!attribute [r] reverse
          #   @return [Boolean] Whether to reverse order of figure and content.
          option :reverse, default: proc { false }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the hero container.
          option :css_classes, default: proc { "" }

          # @!attribute [r] content_classes
          #   @return [String] Additional CSS classes for the hero-content.
          option :content_classes, default: proc { "" }

          private

          # Builds the CSS class string for the hero container.
          #
          # @return [String] The combined CSS classes
          # @api private
          def hero_classes
            classes = ["hero", min_height]
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the CSS class string for the hero-content.
          #
          # @return [String] The combined CSS classes
          # @api private
          def hero_content_classes
            classes = ["hero-content"]
            classes << "text-center" if center
            classes << "flex-col lg:flex-row" if figure?
            classes << "flex-col lg:flex-row-reverse" if figure? && reverse
            classes << content_classes unless content_classes.empty?
            classes.compact.join(" ")
          end

          # Builds inline styles for background image.
          #
          # @return [String, nil] Inline style string or nil
          # @api private
          def hero_style
            return nil unless background_image.present?
            "background-image: url(#{background_image});"
          end

          # Whether to show the overlay.
          #
          # @return [Boolean]
          # @api private
          def should_show_overlay?
            show_overlay.nil? ? background_image.present? : show_overlay
          end
        end
      end
    end
  end
end

