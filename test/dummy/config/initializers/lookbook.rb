# frozen_string_literal: true

if defined?(Lookbook)
  Rails.application.configure do
    # Set preview paths directly for Lookbook
    config.lookbook.preview_paths = [Rails.root.join("../../app/components").to_s]
  end
end

