module DaisyuiViewComponents
  class Engine < ::Rails::Engine
    isolate_namespace DaisyuiViewComponents
    initializer "daisyui_view_components.view_component" do |app|
      # autoload component directory
      component_root = root.join("app", "components")
      config.view_component.preview_paths << component_root
      config.autoload_paths << component_root

      # Optionally you could set some defaults or extend behavior
      ActiveSupport.on_load(:view_component) do
        ViewComponent::Preview.extend(ViewComponentContrib::Preview::Sidecarable)
        ViewComponent::Preview.extend(ViewComponentContrib::Preview::Abstract)
      end
    end

    initializer "daisyui_view_components.assets" do |app|
      # make the engine's JS available in host app asset pipeline
      app.config.assets.paths << root.join("app", "javascript").to_s
    end

    # Configure Lookbook
    initializer "daisyui_view_components.lookbook" do |app|
      if defined?(Lookbook)
        # Add preview paths
        Lookbook.config.preview_paths << root.join("app", "components")
      end
    end
  end
end
