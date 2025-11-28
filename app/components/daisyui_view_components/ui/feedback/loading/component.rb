# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Feedback
      module Loading
        # Renders a Loading component that shows an animation to indicate that something is loading.
        #
        # Supports multiple animation styles (spinner, dots, ring, ball, bars, infinity)
        # and various sizes (xs, sm, md, lg, xl).
        #
        # @example Basic spinner
        #   <%= render DaisyuiViewComponents::Ui::Feedback::Loading::Component.new %>
        #
        # @example Large dots animation
        #   <%= render DaisyuiViewComponents::Ui::Feedback::Loading::Component.new(
        #     style: :dots,
        #     size: :lg
        #   ) %>
        #
        # @example Colored spinner
        #   <%= render DaisyuiViewComponents::Ui::Feedback::Loading::Component.new(
        #     style: :spinner,
        #     color: :primary
        #   ) %>
        #
        # @see https://daisyui.com/components/loading/ DaisyUI Loading Documentation
        class Component < ApplicationComponent
          # @!attribute [r] style
          #   @return [Symbol] The animation style.
          #     Valid values: :spinner, :dots, :ring, :ball, :bars, :infinity
          #     Defaults to :spinner
          option :style, default: proc { :spinner }, type: proc { |v|
            %i[spinner dots ring ball bars infinity].include?(v) ? v : :spinner
          }

          # @!attribute [r] size
          #   @return [Symbol, nil] The size of the loading animation.
          #     Valid values: :xs, :sm, :md, :lg, :xl
          #     Defaults to :md when nil
          option :size, default: proc { :md }, type: proc { |v|
            %i[xs sm md lg xl].include?(v) ? v : :md
          }

          # @!attribute [r] color
          #   @return [Symbol, nil] The color variant.
          #     Valid values: :neutral, :primary, :secondary, :accent, :info, :success, :warning, :error
          option :color, default: proc { nil }, type: proc { |v|
            %i[neutral primary secondary accent info success warning error].include?(v) ? v : nil
          }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the loading element.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the loading element.
          #
          # @return [String] The combined CSS classes
          # @api private
          def loading_classes
            classes = ["loading", "loading-#{style}"]
            classes << "loading-#{size}" if size
            classes << "text-#{color}" if color
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end
        end
      end
    end
  end
end

