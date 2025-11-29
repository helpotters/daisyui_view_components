# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Actions
      module Modal
        # Renders a Modal component that shows a dialog or a box when triggered.
        #
        # This component uses the HTML `<dialog>` element method (recommended).
        # The modal can be opened using JavaScript: `document.getElementById('ID').showModal()`
        # and closed using `document.getElementById('ID').close()`.
        #
        # The modal supports closing via ESC key, clicking outside (with backdrop),
        # or using a form with `method="dialog"`.
        #
        # @example Basic modal
        #   <%= render DaisyuiViewComponents::Ui::Actions::Modal::Component.new(id: "my_modal") do |modal| %>
        #     <% modal.with_box do %>
        #       <h3 class="text-lg font-bold">Hello!</h3>
        #       <p class="py-4">Press ESC key or click the button below to close</p>
        #       <% modal.with_action do %>
        #         <form method="dialog">
        #           <button class="btn">Close</button>
        #         </form>
        #       <% end %>
        #     <% end %>
        #   <% end %>
        #
        # @example Modal with backdrop (closes when clicked outside)
        #   <%= render DaisyuiViewComponents::Ui::Actions::Modal::Component.new(id: "my_modal") do |modal| %>
        #     <% modal.with_box do %>
        #       <h3 class="text-lg font-bold">Hello!</h3>
        #       <p class="py-4">Press ESC key or click outside to close</p>
        #     <% end %>
        #     <% modal.with_backdrop %>
        #   <% end %>
        #
        # @example Modal with placement
        #   <%= render DaisyuiViewComponents::Ui::Actions::Modal::Component.new(
        #     id: "my_modal",
        #     placement: :top
        #   ) do |modal| %>
        #     <% modal.with_box do %>
        #       <h3 class="text-lg font-bold">Top Modal</h3>
        #     <% end %>
        #   <% end %>
        #
        # @see https://daisyui.com/components/modal/ DaisyUI Modal Documentation
        class Component < ApplicationComponent
          renders_one :box
          renders_one :action
          renders_one :backdrop

          # @!attribute [r] id
          #   @return [String] The unique ID for the modal (required for showModal/close methods).
          option :id

          # @!attribute [r] placement
          #   @return [Symbol, nil] The placement of the modal.
          #     Valid values: :top, :middle, :bottom, :start, :end.
          #     Defaults to :middle if not set.
          option :placement, default: proc { nil }, type: proc { |v|
            %i[top middle bottom start end].include?(v) ? v : nil
          }

          # @!attribute [r] open
          #   @return [Boolean] Whether to add the `modal-open` class to keep the modal open.
          #     Note: This is different from actually opening the modal, which requires JavaScript.
          option :open, default: proc { false }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the modal dialog element.
          option :css_classes, default: proc { "" }

          # @!attribute [r] box_classes
          #   @return [String] Additional CSS classes for the modal box.
          option :box_classes, default: proc { "" }

          # @!attribute [r] action_classes
          #   @return [String] Additional CSS classes for the modal action area.
          option :action_classes, default: proc { "" }

            # @!attribute [r] backdrop_classes
            #   @return [String] Additional CSS classes for the modal backdrop.
            option :backdrop_classes, default: proc { "" }

            # @!attribute [r] show_open_button
            #   @return [Boolean] Whether to show an "Open Modal" button (useful for previews).
            option :show_open_button, default: proc { false }

          private

          # Builds the CSS class string for the modal dialog element.
          #
          # @return [String] The combined CSS classes
          # @api private
          def modal_classes
            classes = ["modal"]
            classes << "modal-#{placement}" if placement
            classes << "modal-open" if open
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the CSS class string for the modal box.
          #
          # @return [String] The combined CSS classes
          # @api private
          def box_classes_string
            classes = ["modal-box"]
            classes << box_classes unless box_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the CSS class string for the modal action area.
          #
          # @return [String] The combined CSS classes
          # @api private
          def action_classes_string
            classes = ["modal-action"]
            classes << action_classes unless action_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the CSS class string for the modal backdrop.
          #
          # @return [String] The combined CSS classes
          # @api private
          def backdrop_classes_string
            classes = ["modal-backdrop"]
            classes << backdrop_classes unless backdrop_classes.empty?
            classes.compact.join(" ")
          end
        end
      end
    end
  end
end


