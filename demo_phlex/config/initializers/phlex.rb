# As `rails generate phlex:install` sets it up: components live in app/components, under
# the Components namespace.
module Components
  extend Phlex::Kit
end

Rails.autoloaders.main.push_dir(
  Rails.root.join("app/components"), namespace: Components
)
