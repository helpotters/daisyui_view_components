# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      # Collapse component module for showing and hiding content.
      #
      # Collapse is used for showing and hiding content with an expandable/collapsible
      # section. It supports different interaction types: focus-based, checkbox-based,
      # and details/summary HTML elements.
      module Collapse
        # Renders a collapse component for expandable content.
        #
        # The collapse supports different interaction types, icon styles (arrow/plus),
        # and can be forced open or closed. Content is provided via title and content
        # options or slots.
        #
        # @example Basic collapse with focus
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Collapse::Component.new(
        #     title: "How do I create an account?",
        #     content: "Click the Sign Up button and follow the registration process."
        #   ) %>
        #
        # @example Collapse with checkbox (toggle behavior)
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Collapse::Component.new(
        #     title: "Click to expand",
        #     content: "This stays open until clicked again.",
        #     interaction: :checkbox
        #   ) %>
        #
        # @example Collapse with details/summary (SEO-friendly)
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Collapse::Component.new(
        #     title: "FAQ Question",
        #     content: "The answer to the question.",
        #     interaction: :details
        #   ) %>
        #
        # @example Collapse with arrow icon
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Collapse::Component.new(
        #     title: "Expand for more",
        #     content: "Hidden content here.",
        #     icon: :arrow
        #   ) %>
        #
        # @example Collapse with plus/minus icon
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Collapse::Component.new(
        #     title: "Show details",
        #     content: "Detailed information.",
        #     icon: :plus
        #   ) %>
        #
        # @example Force open collapse
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Collapse::Component.new(
        #     title: "Always visible",
        #     content: "This content is always shown.",
        #     state: :open
        #   ) %>
        #
        # @example Collapse with custom content using block
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Collapse::Component.new(
        #     title: "Custom Content"
        #   ) do |collapse| %>
        #     <% collapse.with_content do %>
        #       <p>Rich HTML content here.</p>
        #       <button class="btn btn-primary">Action</button>
        #     <% end %>
        #   <% end %>
        #
        # @see https://daisyui.com/components/collapse/ DaisyUI Collapse Documentation
        class Component < ApplicationComponent
          # Slot for custom title content
          renders_one :title_content

          # Slot for custom collapse content
          renders_one :collapse_content

          # @!attribute [r] title
          #   @return [String, nil] The title text displayed in the collapse header.
          option :title, default: proc { nil }

          # @!attribute [r] content
          #   @return [String, nil] The content text displayed when expanded.
          option :content, default: proc { nil }

          # @!attribute [r] interaction
          #   @return [Symbol] The interaction type for the collapse.
          #     Valid values: :focus (default), :checkbox, :details.
          option :interaction, default: proc { :focus }, type: proc { |v|
            %i[focus checkbox details].include?(v) ? v : :focus
          }

          # @!attribute [r] icon
          #   @return [Symbol, nil] The icon style for the collapse indicator.
          #     Valid values: :arrow, :plus. When nil, no icon is shown.
          option :icon, default: proc { nil }, type: proc { |v|
            %i[arrow plus].include?(v) ? v : nil
          }

          # @!attribute [r] state
          #   @return [Symbol, nil] Force the collapse state.
          #     Valid values: :open, :close. When nil, default behavior is used.
          option :state, default: proc { nil }, type: proc { |v|
            %i[open close].include?(v) ? v : nil
          }

          # @!attribute [r] bordered
          #   @return [Boolean] Whether to show border styling.
          option :bordered, default: proc { true }

          # @!attribute [r] bg
          #   @return [Boolean] Whether to show background color.
          option :bg, default: proc { true }

          # @!attribute [r] name
          #   @return [String, nil] Radio group name for accordion behavior.
          #     Only used with :checkbox interaction.
          option :name, default: proc { nil }

          # @!attribute [r] checked
          #   @return [Boolean] Whether the checkbox/details is initially checked/open.
          option :checked, default: proc { false }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes to apply to the collapse container.
          option :css_classes, default: proc { "" }

          # @!attribute [r] title_classes
          #   @return [String] Additional CSS classes to apply to the title.
          option :title_classes, default: proc { "" }

          # @!attribute [r] content_classes
          #   @return [String] Additional CSS classes to apply to the content.
          option :content_classes, default: proc { "" }

          private

          # Builds the CSS class string for the collapse container.
          #
          # @return [String] The combined CSS classes for the collapse
          # @api private
          def collapse_classes
            classes = ["collapse"]
            classes << "collapse-#{icon}" if icon
            classes << "collapse-#{state}" if state && interaction != :details
            classes << "bg-base-100" if bg
            classes << "border-base-300 border" if bordered
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the CSS class string for the title element.
          #
          # @return [String] The combined CSS classes for the title
          # @api private
          def title_element_classes
            classes = ["collapse-title", "font-semibold"]
            classes << title_classes unless title_classes.empty?
            classes.compact.join(" ")
          end

          # Builds the CSS class string for the content element.
          #
          # @return [String] The combined CSS classes for the content
          # @api private
          def content_element_classes
            classes = ["collapse-content", "text-sm"]
            classes << content_classes unless content_classes.empty?
            classes.compact.join(" ")
          end

          # Determines if we're using focus-based interaction.
          #
          # @return [Boolean] true if focus interaction
          # @api private
          def focus?
            interaction == :focus
          end

          # Determines if we're using checkbox-based interaction.
          #
          # @return [Boolean] true if checkbox interaction
          # @api private
          def checkbox?
            interaction == :checkbox
          end

          # Determines if we're using details/summary interaction.
          #
          # @return [Boolean] true if details interaction
          # @api private
          def details?
            interaction == :details
          end

          # Determines if title content should be rendered.
          #
          # @return [Boolean] true if title slot or text is present
          # @api private
          def render_title?
            title_content? || title.present?
          end

          # Determines if content should be rendered.
          #
          # @return [Boolean] true if content slot or text is present
          # @api private
          def render_content?
            collapse_content? || content.present?
          end
        end
      end
    end
  end
end

