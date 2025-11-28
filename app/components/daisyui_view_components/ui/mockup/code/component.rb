# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Mockup
      module Code
        # Renders a Code mockup component that shows a block of code in a box that looks like a code editor.
        #
        # The code mockup displays code lines with optional prefixes (like `$`, `>`, line numbers, etc.)
        # and supports multiple lines, highlighted lines, and custom styling.
        #
        # @example Basic code mockup with prefix
        #   <%= render DaisyuiViewComponents::Ui::Mockup::Code::Component.new do |code| %>
        #     <% code.with_line(prefix: "$") do %>npm i daisyui<% end %>
        #   <% end %>
        #
        # @example Multi-line code mockup
        #   <%= render DaisyuiViewComponents::Ui::Mockup::Code::Component.new do |code| %>
        #     <% code.with_line(prefix: "$") do %>npm i daisyui<% end %>
        #     <% code.with_line(prefix: ">", css_classes: "text-warning") do %>installing...<% end %>
        #     <% code.with_line(prefix: ">", css_classes: "text-success") do %>Done!<% end %>
        #   <% end %>
        #
        # @example Highlighted line
        #   <%= render DaisyuiViewComponents::Ui::Mockup::Code::Component.new do |code| %>
        #     <% code.with_line(prefix: "1") do %>npm i daisyui<% end %>
        #     <% code.with_line(prefix: "2") do %>installing...<% end %>
        #     <% code.with_line(prefix: "3", css_classes: "bg-warning text-warning-content") do %>Error!<% end %>
        #   <% end %>
        #
        # @see https://daisyui.com/components/mockup-code/ DaisyUI Code Mockup Documentation
        class Component < ApplicationComponent
          renders_many :lines, lambda { |content: "", prefix: nil, css_classes: "", **options|
            CodeLine.new(content: content, prefix: prefix, css_classes: css_classes, **options)
          }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the code mockup container.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the code mockup container.
          #
          # @return [String] The combined CSS classes
          # @api private
          def code_classes
            classes = ["mockup-code"]
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end
        end

        # Individual code line component.
        class CodeLine < ApplicationComponent
          # @!attribute [r] content
          #   @return [String] The code content for this line.
          option :content, default: proc { "" }

          # @!attribute [r] prefix
          #   @return [String, nil] The prefix to display before the code (e.g., "$", ">", "1", "2", "~").
          #     When nil, no prefix is shown.
          option :prefix, default: proc { nil }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for this code line.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the code line.
          #
          # @return [String] The combined CSS classes
          # @api private
          def line_classes
            classes = []
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the HTML attributes for the pre tag.
          #
          # @return [Hash] The HTML attributes
          # @api private
          def pre_attributes
            attrs = {}
            attrs["data-prefix"] = prefix if prefix.present?
            attrs[:class] = line_classes if line_classes.present?
            attrs
          end
        end
      end
    end
  end
end

