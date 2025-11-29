# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      # Stat component module for showing numbers and data in a block.
      #
      # Stat is used to show numbers and data in a block. It supports multiple
      # stat items with titles, values, descriptions, figures, and actions.
      module Stat
        # Renders a Stat component for displaying statistics and data.
        #
        # The stat component supports multiple stat items, each with optional
        # title, value, description, figure (icon/image), and actions (buttons).
        # Stats can be displayed horizontally (default) or vertically.
        #
        # @example Basic stat
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Stat::Component.new do |stats| %>
        #     <% stats.with_item do |stat| %>
        #       <% stat.with_title { "Total Page Views" } %>
        #       <% stat.with_value { "89,400" } %>
        #       <% stat.with_desc { "21% more than last month" } %>
        #     <% end %>
        #   <% end %>
        #
        # @example Stat with options
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Stat::Component.new do |stats| %>
        #     <% stats.with_item(
        #       title: "Total Page Views",
        #       value: "89,400",
        #       desc: "21% more than last month"
        #     ) %>
        #   <% end %>
        #
        # @example Stat with figure and actions
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Stat::Component.new do |stats| %>
        #     <% stats.with_item(title: "Account balance", value: "$89,400") do |stat| %>
        #       <% stat.with_figure do %>
        #         <svg>...</svg>
        #       <% end %>
        #       <% stat.with_actions do %>
        #         <button class="btn btn-xs btn-success">Add funds</button>
        #       <% end %>
        #     <% end %>
        #   <% end %>
        #
        # @example Vertical stats
        #   <%= render DaisyuiViewComponents::Ui::DataDisplay::Stat::Component.new(direction: :vertical) do |stats| %>
        #     <% stats.with_item(title: "Downloads", value: "31K") %>
        #     <% stats.with_item(title: "New Users", value: "4,200") %>
        #   <% end %>
        #
        # @see https://daisyui.com/components/stat/ DaisyUI Stat Documentation
        class Component < ApplicationComponent
          # Slot for stat items
          renders_many :items, lambda { |title: nil, value: nil, desc: nil, css_classes: "", **options|
            StatItem.new(
              title: title,
              value: value,
              desc: desc,
              css_classes: css_classes,
              **options
            )
          }

          # @!attribute [r] direction
          #   @return [Symbol, nil] Direction of the stats layout.
          #     Valid values: :horizontal, :vertical.
          #     :horizontal is the default when nil.
          option :direction, default: proc { nil }, type: proc { |v|
            %i[horizontal vertical].include?(v) ? v : nil
          }

          # @!attribute [r] responsive_direction
          #   @return [String, nil] Responsive direction classes (e.g., "stats-vertical lg:stats-horizontal").
          #     When provided, overrides the direction option.
          option :responsive_direction, default: proc { nil }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the stats container.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the stats container.
          #
          # @return [String] The combined CSS classes
          # @api private
          def stats_classes
            classes = ["stats"]

            if responsive_direction.present?
              # Use responsive direction classes directly
              classes << responsive_direction.split(" ")
            elsif direction
              classes << "stats-#{direction}"
            end
            # If neither is set, default is horizontal (no class needed)

            classes << css_classes unless css_classes.empty?
            classes.flatten.compact.join(" ")
          end
        end

        # Individual stat item component.
        #
        # Represents a single stat block with title, value, description, figure, and actions.
        class StatItem < ApplicationComponent
          # Slot for stat title
          renders_one :title

          # Slot for stat value
          renders_one :value

          # Slot for stat description
          renders_one :desc

          # Slot for stat figure (icon, image, etc.)
          renders_one :figure

          # Slot for stat actions (buttons, etc.)
          renders_one :actions

          # @!attribute [r] title_text
          #   @return [String, nil] The title text when not using the title slot.
          option :title, default: proc { nil }

          # @!attribute [r] value_text
          #   @return [String, nil] The value text when not using the value slot.
          option :value, default: proc { nil }

          # @!attribute [r] desc_text
          #   @return [String, nil] The description text when not using the desc slot.
          option :desc, default: proc { nil }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes for the stat item.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the stat item.
          #
          # @return [String] The combined CSS classes
          # @api private
          def stat_classes
            classes = ["stat"]
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end
        end
      end
    end
  end
end

