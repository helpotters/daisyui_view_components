# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Layout
      # Stack component module for visually putting elements on top of each other.
      #
      # Stack visually puts elements on top of each other. It supports alignment
      # modifiers for positioning children elements.
      module Stack
        # Renders a Stack component for stacking elements on top of each other.
        #
        # The stack supports alignment modifiers (top, bottom, start, end) and
        # can be styled with custom CSS classes for sizing (w-*, h-*).
        #
        # @example Basic stack with 3 divs
        #   <%= render DaisyuiViewComponents::Ui::Layout::Stack::Component.new(
        #     css_classes: "h-20 w-32"
        #   ) do %>
        #     <div class="bg-primary text-primary-content grid place-content-center rounded-box">1</div>
        #     <div class="bg-accent text-accent-content grid place-content-center rounded-box">2</div>
        #     <div class="bg-secondary text-secondary-content grid place-content-center rounded-box">3</div>
        #   <% end %>
        #
        # @example Stack with top alignment
        #   <%= render DaisyuiViewComponents::Ui::Layout::Stack::Component.new(
        #     align: :top,
        #     css_classes: "h-20 w-32"
        #   ) do %>
        #     <div class="bg-primary">1</div>
        #     <div class="bg-accent">2</div>
        #   <% end %>
        #
        # @example Stack with start alignment (horizontal)
        #   <%= render DaisyuiViewComponents::Ui::Layout::Stack::Component.new(
        #     align: :start,
        #     css_classes: "h-20 w-32"
        #   ) do %>
        #     <div class="bg-primary">1</div>
        #     <div class="bg-accent">2</div>
        #   <% end %>
        #
        # @example Stacked images
        #   <%= render DaisyuiViewComponents::Ui::Layout::Stack::Component.new(
        #     css_classes: "w-48"
        #   ) do %>
        #     <img src="image1.jpg" class="rounded-box" />
        #     <img src="image2.jpg" class="rounded-box" />
        #   <% end %>
        #
        # @see https://daisyui.com/components/stack/ DaisyUI Stack Documentation
        class Component < ApplicationComponent
          # @!attribute [r] align
          #   @return [Symbol, nil] Alignment of children elements.
          #     Valid values: :top, :bottom, :start, :end.
          #     :bottom is the default when nil.
          option :align, default: proc { nil }, type: proc { |v|
            %i[top bottom start end].include?(v) ? v : nil
          }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the stack container.
          #     Commonly used for sizing (h-20 w-32, size-28, etc.).
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the stack container.
          #
          # @return [String] The combined CSS classes
          # @api private
          def stack_classes
            classes = ["stack"]
            classes << "stack-#{align}" if align
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end
        end
      end
    end
  end
end

