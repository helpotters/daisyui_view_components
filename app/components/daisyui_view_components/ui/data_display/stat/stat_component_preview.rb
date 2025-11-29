# frozen_string_literal: true

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      module Stat
        class StatComponentPreview < ViewComponent::Preview
          # Basic stat
          # @label Default
          def default
            render(Component.new(css_classes: "shadow")) do |stats|
              stats.with_item do |stat|
                stat.with_title { "Total Page Views" }
                stat.with_value { "89,400" }
                stat.with_desc { "21% more than last month" }
              end
            end
          end

          # Stat with options
          # @label With Options
          def with_options
            render(Component.new(css_classes: "shadow")) do |stats|
              stats.with_item(
                title: "Total Page Views",
                value: "89,400",
                desc: "21% more than last month"
              )
            end
          end

          # Multiple stats
          # @label Multiple Stats
          def multiple_stats
            render(Component.new(css_classes: "shadow")) do |stats|
              stats.with_item(
                title: "Downloads",
                value: "31K",
                desc: "Jan 1st - Feb 1st"
              )
              stats.with_item(
                title: "New Users",
                value: "4,200",
                desc: "↗︎ 400 (22%)"
              )
              stats.with_item(
                title: "New Registers",
                value: "1,200",
                desc: "↘︎ 90 (14%)"
              )
            end
          end

          # Stat with icon
          # @label With Icon
          def with_icon
            render(Component.new(css_classes: "shadow")) do |stats|
              stats.with_item do |stat|
                stat.with_figure do
                  '<svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" class="inline-block h-8 w-8 stroke-current text-primary">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4.318 6.318a4.5 4.5 0 000 6.364L12 20.364l7.682-7.682a4.5 4.5 0 00-6.364-6.364L12 7.636l-1.318-1.318a4.5 4.5 0 00-6.364 0z"></path>
                  </svg>'.html_safe
                end
                stat.with_title { "Total Likes" }
                stat.with_value { '<span class="text-primary">25.6K</span>'.html_safe }
                stat.with_desc { "21% more than last month" }
              end
            end
          end

          # Stat with multiple icons
          # @label Multiple Icons
          def multiple_icons
            render(Component.new(css_classes: "shadow")) do |stats|
              stats.with_item do |stat|
                stat.with_figure do
                  '<svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" class="inline-block h-8 w-8 stroke-current text-primary">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4.318 6.318a4.5 4.5 0 000 6.364L12 20.364l7.682-7.682a4.5 4.5 0 00-6.364-6.364L12 7.636l-1.318-1.318a4.5 4.5 0 00-6.364 0z"></path>
                  </svg>'.html_safe
                end
                stat.with_title { "Total Likes" }
                stat.with_value { '<span class="text-primary">25.6K</span>'.html_safe }
                stat.with_desc { "21% more than last month" }
              end
              stats.with_item do |stat|
                stat.with_figure do
                  '<svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" class="inline-block h-8 w-8 stroke-current text-secondary">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 10V3L4 14h7v7l9-11h-7z"></path>
                  </svg>'.html_safe
                end
                stat.with_title { "Page Views" }
                stat.with_value { '<span class="text-secondary">2.6M</span>'.html_safe }
                stat.with_desc { "21% more than last month" }
              end
            end
          end

          # Stat with actions
          # @label With Actions
          def with_actions
            render(Component.new(css_classes: "bg-base-100 border-base-300 border")) do |stats|
              stats.with_item(
                title: "Account balance",
                value: "$89,400"
              ) do |stat|
                stat.with_actions do
                  '<button class="btn btn-xs btn-success">Add funds</button>'.html_safe
                end
              end
              stats.with_item(
                title: "Current balance",
                value: "$89,400"
              ) do |stat|
                stat.with_actions do
                  '<button class="btn btn-xs">Withdrawal</button>
                  <button class="btn btn-xs">Deposit</button>'.html_safe
                end
              end
            end
          end

          # Vertical stats
          # @label Vertical
          def vertical
            render(Component.new(direction: :vertical, css_classes: "shadow")) do |stats|
              stats.with_item(
                title: "Downloads",
                value: "31K",
                desc: "Jan 1st - Feb 1st"
              )
              stats.with_item(
                title: "New Users",
                value: "4,200",
                desc: "↗︎ 400 (22%)"
              )
              stats.with_item(
                title: "New Registers",
                value: "1,200",
                desc: "↘︎ 90 (14%)"
              )
            end
          end

          # Responsive stats (vertical on mobile, horizontal on large)
          # @label Responsive
          def responsive
            render(Component.new(
              responsive_direction: "stats-vertical lg:stats-horizontal",
              css_classes: "shadow"
            )) do |stats|
              stats.with_item(
                title: "Downloads",
                value: "31K",
                desc: "Jan 1st - Feb 1st"
              )
              stats.with_item(
                title: "New Users",
                value: "4,200",
                desc: "↗︎ 400 (22%)"
              )
              stats.with_item(
                title: "New Registers",
                value: "1,200",
                desc: "↘︎ 90 (14%)"
              )
            end
          end

          # Stat with custom styling
          # @label Custom Styling
          def custom_styling
            render(Component.new(css_classes: "shadow bg-primary text-primary-content")) do |stats|
              stats.with_item(
                title: "Total Revenue",
                value: "$89,400",
                desc: "This month"
              )
            end
          end
        end
      end
    end
  end
end

