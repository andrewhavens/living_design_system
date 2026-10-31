RSpec.describe LivingDesignSystem::Catalog do
  subject(:catalog) { described_class.new }

  it "lists components by path without the suffix, skipping files without it" do
    expect(catalog.component_names).to eq(["forms/sample_field", "sample_broken", "sample_button", "sample_dialog", "sample_icon_button", "sample_sort_link"])
  end

  it "finds a component's source file and file name" do
    expect(catalog.component_path("forms/sample_field")).to eq(Rails.root.join("app/components/forms/sample_field_component.rb").to_s)
    expect(catalog.component_file_name("forms/sample_field")).to eq("forms/sample_field_component")
    expect(catalog.component_path("forms/sample_field_component")).to be_nil
    expect(catalog.component_path("../config/routes")).to be_nil
  end

  it "names a component's class from its path" do
    expect(catalog.component_class_name("forms/sample_field")).to eq("Forms::SampleFieldComponent")
  end

  it "names the class as the autoloader does, for a directory under a namespace" do
    config = LivingDesignSystem::Configuration.new
    config.component_paths = ["app/widgets"]
    config.component_suffix = ""
    catalog = described_class.new(config: config)

    expect(catalog.component_names).to eq(["sample_plain"])
    expect(catalog.component_class_name("sample_plain")).to eq("Widgets::SamplePlain")
  end

  it "lists pages, skipping partials" do
    expect(catalog.page_names).to eq(["colors"])
    expect(catalog.page?("colors")).to be(true)
    expect(catalog.page?("_swatch")).to be(false)
    expect(catalog.index_page?).to be(false)
  end

  it "lists pages in page_order first, then the rest alphabetically" do
    config = LivingDesignSystem::Configuration.new
    config.pages_path = "design_system/guides"
    config.page_order = ["outro"]

    expect(described_class.new(config: config).page_names).to eq(["outro", "intro"])
  end

  it "finds an index page and leaves it out of the pages" do
    config = LivingDesignSystem::Configuration.new
    config.pages_path = "design_system/guides"

    catalog = described_class.new(config: config)

    expect(catalog.index_page?).to be(true)
    expect(catalog.page_names).to eq(["intro", "outro"])
    expect(catalog.page?("index")).to be(false)
  end

  it "searches every configured component path" do
    config = LivingDesignSystem::Configuration.new
    config.component_paths = ["app/components/forms", "app/components"]

    catalog = described_class.new(config: config)

    expect(catalog.component_names).to include("forms/sample_field", "sample_field", "sample_button")
  end

  it "leaves out excluded components, named with or without the suffix" do
    config = LivingDesignSystem::Configuration.new
    config.exclude_components = ["sample_broken", "forms/sample_field_component"]

    catalog = described_class.new(config: config)

    expect(catalog.component_names).not_to include("sample_broken", "forms/sample_field")
    expect(catalog.component_path("sample_broken")).to be_nil
  end
end
