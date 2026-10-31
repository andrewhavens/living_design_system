RSpec.describe LivingDesignSystem::NavLink do
  describe ".tree" do
    it "nests names by directory and sorts by title" do
      links = described_class.tree(["zebra_component", "forms/text_field_component", "forms/nested/select_component", "alert_component"], title_suffix: "_component") { |name| "/#{name}" }

      expect(links.map(&:title)).to eq(["Alert", "Forms", "Zebra"])
      expect(links.first.url).to eq("/alert_component")

      forms = links.second
      expect(forms.url).to be_nil
      expect(forms.children.map(&:title)).to eq(["Nested", "Text Field"])
      expect(forms.children.first.children.first.url).to eq("/forms/nested/select_component")
    end

    it "keeps the names' order with sort: false" do
      links = described_class.tree(["zebra", "guides/b", "alert", "guides/a"], sort: false) { |name| "/#{name}" }

      expect(links.map(&:title)).to eq(["Zebra", "Alert", "Guides"])
      expect(links.last.children.map(&:title)).to eq(["B", "A"])
    end
  end
end
