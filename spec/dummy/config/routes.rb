Rails.application.routes.draw do
  get "home", to: "home#show", as: :home
  mount_living_design_system at: "/design-system"
end
