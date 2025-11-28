# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Layout
      module Footer
        # Renders a footer component with logo, navigation columns, and copyright.
        #
        # Footer can contain logo, copyright notice, and links to other pages.
        # Supports both vertical (default) and horizontal layouts.
        #
        # @example Basic footer with navigation columns
        #   <%= render DaisyuiViewComponents::Ui::Layout::Footer::Component.new do |footer| %>
        #     <% footer.with_column(title: "Services") do %>
        #       <a class="link link-hover">Branding</a>
        #       <a class="link link-hover">Design</a>
        #     <% end %>
        #     <% footer.with_column(title: "Company") do %>
        #       <a class="link link-hover">About us</a>
        #       <a class="link link-hover">Contact</a>
        #     <% end %>
        #   <% end %>
        #
        # @example Footer with logo section
        #   <%= render DaisyuiViewComponents::Ui::Layout::Footer::Component.new do |footer| %>
        #     <% footer.with_aside do %>
        #       <p>ACME Industries Ltd.</p>
        #       <p>Providing reliable tech since 1992</p>
        #     <% end %>
        #     <% footer.with_column(title: "Services") do %>
        #       ...
        #     <% end %>
        #   <% end %>
        #
        # @example Horizontal footer
        #   <%= render DaisyuiViewComponents::Ui::Layout::Footer::Component.new(
        #     direction: :horizontal
        #   ) do |footer| %>
        #     ...
        #   <% end %>
        #
        # @see https://daisyui.com/components/footer/ DaisyUI Footer Documentation
        class Component < ApplicationComponent
          # Slot for logo/branding section
          renders_one :aside

          # Slot for navigation columns
          renders_many :columns, lambda { |title: nil, **options|
            FooterColumn.new(title: title, **options)
          }

          # @!attribute [r] center
          #   @return [Boolean] Whether to center align footer content.
          option :center, default: proc { false }

          # @!attribute [r] direction
          #   @return [Symbol, nil] Layout direction.
          #     :horizontal or :vertical (default)
          option :direction, default: proc { nil }, type: proc { |v|
            %i[horizontal vertical].include?(v) ? v : nil
          }

          # @!attribute [r] responsive_direction
          #   @return [String, nil] Responsive breakpoint for direction (e.g., "sm:footer-horizontal").
          option :responsive_direction, default: proc { nil }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the footer.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the footer container.
          #
          # @return [String] The combined CSS classes
          # @api private
          def footer_classes
            classes = ["footer"]
            classes << "footer-center" if center
            classes << "footer-#{direction}" if direction
            classes << responsive_direction if responsive_direction.present?
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end
        end

        # Footer column component for navigation sections.
        class FooterColumn < ApplicationComponent
          # @!attribute [r] title
          #   @return [String, nil] The title of the column.
          option :title, default: proc { nil }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the nav element.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the nav element.
          #
          # @return [String] The combined CSS classes
          # @api private
          def nav_classes
            classes = []
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end
        end
      end
    end
  end
end

