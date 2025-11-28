# frozen_string_literal: true

module DaisyuiViewComponents
  # Base component class for all DaisyUI View Components.
  #
  # All components in this library inherit from this class, which provides:
  # - ViewComponent foundation via ViewComponentContrib::Base
  # - Dry::Initializer for declarative option definitions
  #
  # @abstract Subclass and implement your own component
  #
  # @example Creating a custom component
  #   module DaisyuiViewComponents
  #     module Ui
  #       module Custom
  #         class Component < ApplicationComponent
  #           option :title, default: proc { "Default Title" }
  #           option :variant, default: proc { :primary }
  #         end
  #       end
  #     end
  #   end
  #
  # @see https://github.com/palkan/view_component-contrib ViewComponentContrib
  # @see https://dry-rb.org/gems/dry-initializer/ Dry::Initializer
  #
  # @author DaisyUI View Components
  # @since 0.1.0
  class ApplicationComponent < ViewComponentContrib::Base
    extend Dry::Initializer
  end
end
