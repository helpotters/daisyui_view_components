require "securerandom"

module DaisyuiViewComponents
  module Ui
    module DataDisplay
      module Accordion
        class Component < ApplicationComponent
          option :items, default: proc { [] }
          option :name, default: proc { "accordion-#{SecureRandom.hex(4)}" }
          option :open_index, default: proc { 0 }, type: proc { |v| (v.to_i >= 0 ? v.to_i : 0) rescue 0 }
          option :icon, default: proc { nil }, type: proc { |v| v.is_a?(Symbol) ? v : nil }
          option :css_classes, default: proc { "" }

          private

          def item_open?(index)
            index == open_index
          end

          def details_classes
            base_classes = "collapse bg-base-100 border border-base-300"
            [base_classes, css_classes].compact.join(" ")
          end

          def item_title(item)
            if item.is_a?(Hash)
              value = hash_value(item, :title, :summary, "title", "summary")
              value.nil? ? item.to_s : value
            elsif item.respond_to?(:title)
              item.title
            elsif item.respond_to?(:summary)
              item.summary
            else
              item.to_s
            end
          end

          def item_content(item)
            if item.is_a?(Hash)
              value = hash_value(item, :content, :body, "content", "body")
              value.nil? ? "" : value
            elsif item.respond_to?(:content)
              item.content
            elsif item.respond_to?(:body)
              item.body
            else
              ""
            end
          end

          def hash_value(hash, *keys)
            keys.each do |key|
              next unless hash.key?(key)
              value = hash[key]
              # Only return the value if it's not nil and not false
              # This prevents rendering "false" when all keys have false values
              return value unless value.nil? || value == false
            end
            nil
          end
        end
      end
    end
  end
end

