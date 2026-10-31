require "generators/living_design_system/install/install_generator"

RSpec.describe LivingDesignSystem::Generators::InstallGenerator do
  let(:destination) { Pathname.new(Dir.mktmpdir) }

  before do
    destination.join("config").mkpath
    destination.join("config/routes.rb").write("Rails.application.routes.draw do\nend\n")
  end

  after { FileUtils.rm_rf(destination) }

  it "adds an initializer, routes, and the pages folder" do
    described_class.start(["--quiet"], destination_root: destination.to_s)

    expect(destination.join("config/initializers/living_design_system.rb")).to exist
    expect(destination.join("config/routes.rb").read).to include('mount_living_design_system at: "/design-system" if Rails.env.local?')
    expect(destination.join("app/views/design_system/pages/getting_started.html.erb")).to exist
  end

  it "serves the design system at a custom path" do
    described_class.start(["--path=/design", "--quiet"], destination_root: destination.to_s)

    expect(destination.join("config/routes.rb").read).to include('mount_living_design_system at: "/design" if Rails.env.local?')
  end
end
