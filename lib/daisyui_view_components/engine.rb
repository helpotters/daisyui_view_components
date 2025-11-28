module DaisyuiViewComponents
  class Engine < ::Rails::Engine
    isolate_namespace DaisyuiViewComponents

    # Autoload paths must be set at class level, before initializers run
    config.autoload_paths << root.join("app", "components")

    initializer "daisyui_view_components.view_component" do |app|
      # Add preview paths for ViewComponent
      app.config.view_component.preview_paths ||= []
      app.config.view_component.preview_paths << root.join("app", "components")

      # Optionally you could set some defaults or extend behavior
      ActiveSupport.on_load(:view_component) do
        ViewComponent::Preview.extend(ViewComponentContrib::Preview::Sidecarable)
        ViewComponent::Preview.extend(ViewComponentContrib::Preview::Abstract)
      end
    end

    initializer "daisyui_view_components.assets" do |app|
      # make the engine's JS available in host app asset pipeline
      if app.config.respond_to?(:assets) && app.config.assets
        app.config.assets.paths << root.join("app", "javascript").to_s
      end
    end

    # Configure Lookbook (development only)
    initializer "daisyui_view_components.lookbook" do |app|
      if defined?(Lookbook)
        # Add preview paths - ensure array exists before appending
        Lookbook.config.preview_paths ||= []
        Lookbook.config.preview_paths << root.join("app", "components").to_s
      end
    end
  end
end
