require_relative "boot"

require "rails/all"

Bundler.require(*Rails.groups)
require "daisyui_view_components"

module Dummy
  class Application < Rails::Application
    config.load_defaults Rails::VERSION::STRING.to_f

    # For the purposes of this dummy app, we don't need:
    # - Active Storage
    # - Action Cable
    # - Action Mailbox
    # - Action Text
    config.active_storage.variant_processor = :mini_magick
    config.action_cable.mount_path = nil
    config.action_mailbox.ingress = nil
    config.action_text.attachment_tag_name = nil

    # ViewComponent configuration
    config.view_component.preview_paths = [Rails.root.join("../../app/components")]
    config.view_component.show_previews = true
  end
end


