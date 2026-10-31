require "bundler/gem_tasks"
require "rspec/core/rake_task"
require "standard/rake"

RSpec::Core::RakeTask.new(:spec)

task default: %i[spec standard]

desc "Run the ViewComponent demo app (demo_vc/) at http://localhost:3000, or at PORT"
task :demo_vc do
  sh "bundle exec puma demo_vc/config.ru -p #{ENV.fetch("PORT", 3000)}"
end

desc "Run the Phlex and Tailwind demo app (demo_phlex/) at http://localhost:3001, or at PORT"
task :demo_phlex do
  tailwind = %w[bundle exec tailwindcss -i demo_phlex/app/assets/tailwind/application.css -o demo_phlex/public/tailwind.css]
  # Booting the app writes the examples file Tailwind scans. It has to exist before the
  # watcher starts, or the watcher never notices it.
  sh "bundle exec ruby -r ./demo_phlex/config/environment -e \"\""
  sh(*tailwind)
  watcher = spawn(*tailwind, "--watch=always", out: File::NULL, err: File::NULL)
  sh "bundle exec puma demo_phlex/config.ru -p #{ENV.fetch("PORT", 3001)}"
ensure
  Process.kill("TERM", watcher) if watcher
end
