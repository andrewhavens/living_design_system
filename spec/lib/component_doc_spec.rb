RSpec.describe LivingDesignSystem::ComponentDoc do
  subject(:doc) { component_doc("sample_button") }

  let(:view_context) do
    controller = LivingDesignSystem::ComponentsController.new
    controller.request = ActionDispatch::TestRequest.create
    controller.view_context
  end

  def component_doc(name)
    described_class.new(name, file_name: "#{name}_component", path: Rails.root.join("app/components/#{name}_component.rb").to_s, view_context: view_context)
  end

  it "reads the class docstring and note" do
    expect(doc.class_name).to eq("SampleButtonComponent")
    expect(doc.description).to eq("A button for primary and secondary actions.\n\nIt submits its form unless it's given a type.")
    expect(doc.note).to eq("Use one primary button per page.\nPair it with a secondary button.")
  end

  it "takes a class name that its file name doesn't spell" do
    doc = described_class.new("sample_plain", class_name: "Widgets::SamplePlain", path: Rails.root.join("app/widgets/sample_plain.rb").to_s, view_context: view_context)

    expect(doc.class_name).to eq("Widgets::SamplePlain")
    expect(doc.arguments.map(&:name)).to eq(["text"])
    expect(doc.slots?).to be(false)
    expect(doc.slots).to eq([])
  end

  it "defaults the file name to the name" do
    doc = described_class.new("sample_button_component", path: Rails.root.join("app/components/sample_button_component.rb").to_s, view_context: view_context)
    expect(doc.class_name).to eq("SampleButtonComponent")
  end

  it "lists the initialize arguments, documented or not, leaving out splats and blocks" do
    arguments = doc.arguments.to_h { |arg| [arg.name, [arg.type, arg.default, arg.description]] }

    expect(arguments).to eq(
      "label" => ["String", "Required", "Text on the button"],
      "style" => ["Symbol", ":primary", "One of :primary or :secondary."],
      "size" => ["Symbol", ":medium", "Button size"],
      "disabled" => [nil, "false", "Undocumented"]
    )
  end

  it "documents an initialize inherited from the superclass" do
    arguments = component_doc("sample_icon_button").arguments

    expect(arguments.map(&:name)).to eq(%w[label style size disabled])
    expect(arguments.first.description).to eq("Text on the button")
    expect(arguments.second.default).to eq(":primary")
  end

  it "has no arguments when initialize takes none" do
    expect(component_doc("sample_dialog").arguments).to eq([])
  end

  it "lists slots" do
    expect(doc.slots.map { |slot| [slot.macro, slot.name] }).to eq([["renders_one", :icon], ["renders_many", :badges]])
  end

  it "lists examples with their titles and slugs" do
    expect(doc.examples.map { |example| [example.title, example.slug] }).to eq([["Primary", "primary"], ["Secondary", "secondary"]])
    expect(doc.examples.first.source).to eq('<%= render SampleButtonComponent.new(label: "Save") %>')
    expect(doc.example("secondary").title).to eq("Secondary")
  end

  it "gives examples with the same title their own slugs" do
    examples = component_doc("sample_dialog").examples

    expect(examples.map(&:slug)).to eq(%w[open open-2])
  end
end
