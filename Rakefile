require "bundler/setup"

APP_RAKEFILE = File.expand_path("test/dummy/Rakefile", __dir__)
load "rails/tasks/engine.rake"

load "rails/tasks/statistics.rake"

require "bundler/gem_tasks"

desc "Require from Sprockets"

task :create_manifest do
  sh "mkdir -p app/assets/config/"
  sh "echo \"// app/assets/config/manifest.js\" > app/assets/config/manifest.js"
  sh "echo \"//= link tailwind.css\" >> app/assets/config/manifest.js"
end
