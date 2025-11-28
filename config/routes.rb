DaisyuiViewComponents::Engine.routes.draw do
  mount Lookbook::Engine => "/lookbook" if defined?(Lookbook)
end
