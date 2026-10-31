Rails.application.routes.draw do
  root to: redirect("/design-system")
  mount_living_design_system at: "/design-system"
end
