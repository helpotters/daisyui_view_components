# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module Navigation
      # Tab component module for displaying tabs in a tabbed format.
      #
      # Tabs can be used to show a list of links in a tabbed format. They support
      # multiple styles (box, border, lift), sizes, placements, and can be used
      # with simple links or with radio inputs for tab content switching.
      module Tab
        # Renders a Tab component for displaying tabbed navigation.
        #
        # Tabs support multiple styles, sizes, and placements. Each tab can be
        # active or disabled, and tabs can be simple links or radio inputs with
        # associated content.
        #
        # @example Basic tabs
        #   <%= render DaisyuiViewComponents::Ui::Navigation::Tab::Component.new do |tabs| %>
        #     <% tabs.with_item { "Tab 1" } %>
        #     <% tabs.with_item(active: true) { "Tab 2" } %>
        #     <% tabs.with_item { "Tab 3" } %>
        #   <% end %>
        #
        # @see https://daisyui.com/components/tab/ DaisyUI Tab Documentation
        class Component < ApplicationComponent
          # Individual tab item component.
          #
          # Represents a single tab button/link/radio input.
          class TabItem < ApplicationComponent
            # @!attribute [r] label
            #   @return [String, nil] The label text for radio input tabs.
            #     Used as aria-label when rendering as radio input.
            option :label, default: proc { nil }

            # @!attribute [r] href
            #   @return [String, nil] The URL for link tabs.
            #     When provided, tab will be rendered as an anchor tag.
            option :href, default: proc { nil }

            # @!attribute [r] active
            #   @return [Boolean] Whether the tab is active.
            option :active, default: proc { false }

            # @!attribute [r] disabled
            #   @return [Boolean] Whether the tab is disabled.
            option :disabled, default: proc { false }

            # @!attribute [r] css_classes
            #   @return [String] Additional CSS classes for the tab item.
            option :css_classes, default: proc { "" }

            # @!attribute [r] custom_color
            #   @return [String, nil] Custom CSS variable for tab background color.
            #     Example: "orange" sets [--tab-bg:orange]
            option :custom_color, default: proc { nil }

            # @!attribute [r] custom_border_color
            #   @return [String, nil] Custom CSS variable for tab border color.
            #     Example: "red" sets [--tab-border-color:red]
            option :custom_border_color, default: proc { nil }

            # Builds the CSS class string for the tab item.
            #
            # @return [String] The combined CSS classes
            def tab_classes
              classes = ["tab"]
              classes << "tab-active" if active
              classes << "tab-disabled" if disabled
              classes << css_classes unless css_classes.empty?
              classes.compact.join(" ")
            end

            # Builds the inline style string for custom colors.
            #
            # @return [String] The inline style string
            def tab_style
              styles = []
              styles << "--tab-bg:#{custom_color}" if custom_color
              styles << "--tab-border-color:#{custom_border_color}" if custom_border_color
              styles.empty? ? nil : styles.join("; ")
            end
          end

          # Slot for tab items
          renders_many :items, lambda { |label: nil, href: nil, active: false, disabled: false, css_classes: "", custom_color: nil, custom_border_color: nil, **options|
            TabItem.new(
              label: label,
              href: href,
              active: active,
              disabled: disabled,
              css_classes: css_classes,
              custom_color: custom_color,
              custom_border_color: custom_border_color,
              **options
            )
          }

          # @!attribute [r] style
          #   @return [Symbol, nil] The visual style of the tabs.
          #     Valid values: :box, :border, :lift.
          #     When nil, uses the default style.
          option :style, default: proc { nil }, type: proc { |v|
            %i[box border lift].include?(v) ? v : nil
          }

          # @!attribute [r] size
          #   @return [Symbol, nil] The size variant of the tabs.
          #     Valid values: :xs, :sm, :md, :lg, :xl.
          #     When nil, uses the default size (md).
          option :size, default: proc { nil }, type: proc { |v|
            %i[xs sm md lg xl].include?(v) ? v : nil
          }

          # @!attribute [r] placement
          #   @return [Symbol, nil] The placement of tabs relative to content.
          #     Valid values: :top, :bottom.
          #     When nil, uses the default placement (top).
          option :placement, default: proc { nil }, type: proc { |v|
            %i[top bottom].include?(v) ? v : nil
          }

          # @!attribute [r] name
          #   @return [String, nil] The name attribute for radio input tabs.
          #     When provided, tabs will be rendered as radio inputs for content switching.
          option :name, default: proc { nil }

          # @!attribute [r] css_classes
          #   @return [String] Additional CSS classes to apply to the tabs container.
          option :css_classes, default: proc { "" }

          private

          # Builds the CSS class string for the tabs container.
          #
          # @return [String] The combined CSS classes for the tabs
          # @api private
          def tabs_classes
            classes = ["tabs"]
            classes << "tabs-#{style}" if style
            classes << "tabs-#{size}" if size
            classes << "tabs-#{placement}" if placement && placement != :top
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          # Whether tabs should use radio inputs for content switching.
          #
          # @return [Boolean] true if name is provided
          # @api private
          def use_radio?
            name.present?
          end
        end
      end
    end
  end
end
