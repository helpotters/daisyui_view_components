Rails.application.routes.draw do
  mount DaisyuiViewComponents::Engine => "/daisyui"
  mount Lookbook::Engine, at: "/lookbook" if defined?(Lookbook)
end


