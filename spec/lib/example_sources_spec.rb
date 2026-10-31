RSpec.describe LivingDesignSystem::ExampleSources do
  let(:path) { Pathname(Dir.mktmpdir).join("nested/examples.html") }

  it "writes every example's source and @param text" do
    described_class.write(path)

    expect(path.read).to include(
      '<%= render SampleButtonComponent.new(label: "Save") %>',
      '<p id="working-example">Still here</p>',
      "<%= one_of(SampleButtonComponent::STYLE_OPTIONS) %>"
    )
  end

  it "leaves the file alone when nothing changed" do
    described_class.write(path)
    path.utime(Time.at(0), Time.at(0))

    described_class.write(path)

    expect(path.mtime).to eq(Time.at(0))
  end

  it "does nothing without a path" do
    expect(described_class.write(nil)).to be_nil
  end
end
