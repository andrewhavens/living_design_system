module LivingDesignSystem
  module Routing
    def mount_living_design_system(at: "/design-system")
      get at, to: "living_design_system/pages#index", as: :design_system

      scope path: at, module: "living_design_system", as: :design_system do
        get "components/*id/examples/:example", to: "components#example", as: :component_example
        get "components/*id", to: "components#show", as: :component
        get "*id", to: "pages#show", as: :page
      end
    end
  end
end
