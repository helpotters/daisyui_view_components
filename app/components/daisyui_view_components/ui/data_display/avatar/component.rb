module DaisyuiViewComponents
  module Ui
    module DataDisplay
      module Avatar
        class Component < ApplicationComponent
          option :src, default: proc { nil }
          option :alt, default: proc { nil }
          option :placeholder, default: proc { nil }
          option :size, default: proc { 24 }, type: proc { |v| [8, 12, 16, 20, 24, 32].include?(v) ? v : 24 }
          option :rounded, default: proc { "rounded" }, type: proc { |v| %w[rounded rounded-xl rounded-full].include?(v) ? v : "rounded" }
          option :status, default: proc { nil }, type: proc { |v| %i[online offline].include?(v) ? v : nil }
          option :css_classes, default: proc { "" }

          private

          def avatar_classes
            classes = ["avatar"]
            classes << "avatar-#{status}" if status
            classes << "avatar-placeholder" if placeholder?
            classes << css_classes unless css_classes.empty?
            classes.compact.join(" ")
          end

          def inner_classes
            classes = ["w-#{size}"]
            if placeholder?
              classes << "bg-neutral text-neutral-content rounded-full"
            else
              classes << rounded
            end
            classes.compact.join(" ")
          end

          def placeholder?
            placeholder.present?
          end

          def placeholder_text
            return placeholder if placeholder.is_a?(String)
            return placeholder.to_s if placeholder.respond_to?(:to_s)
            ""
          end

          def placeholder_text_size
            case size
            when 8
              "text-xs"
            when 12
              "text-sm"
            when 16
              "text-base"
            when 20
              "text-lg"
            when 24
              "text-xl"
            when 32
              "text-2xl"
            else
              "text-base"
            end
          end
        end
      end
    end
  end
end

