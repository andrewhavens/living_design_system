# A component directory under a namespace, the way Phlex sets up app/components.
module Widgets
end

Rails.autoloaders.main.push_dir(Rails.root.join("app/widgets"), namespace: Widgets)
