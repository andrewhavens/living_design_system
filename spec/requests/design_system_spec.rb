RSpec.describe "Design system", type: :request do
  around do |example|
    config = LivingDesignSystem.config.dup
    example.run
  ensure
    LivingDesignSystem.instance_variable_set(:@config, config)
  end

  describe "GET /design-system" do
    it "renders the index inside the host layout with working host route helpers" do
      get "/design-system"

      expect(response).to have_http_status(:ok)
      expect(response.body).to include("<h1 class=\"lds-page-title\">Design System</h1>")
      expect(response.body).to include('href="/home"')
      expect(response.body).to include('href="/design-system/components/sample_button"')
      expect(response.body).to include('href="/design-system/components/forms/sample_field"')
      expect(response.body).to include('href="/design-system/colors"')
      expect(response.body).to include('<h4 class="lds-nav-heading">Foundations</h4>')
    end

    it "renders the app's own index page when it has one" do
      LivingDesignSystem.config.pages_path = "design_system/guides"
      LivingDesignSystem.config.pages_heading = "Guides"

      get "/design-system"

      expect(response).to have_http_status(:ok)
      expect(response.body).to include("<h1>Welcome to the guides</h1>", '<h4 class="lds-nav-heading">Guides</h4>', 'href="/design-system/intro"')
      expect(response.body).not_to include('<h1 class="lds-page-title">')
    end
  end

  describe "GET /design-system/*id" do
    it "renders a page" do
      get "/design-system/colors"

      expect(response).to have_http_status(:ok)
      expect(response.body).to include("<h1>Colors</h1>", "Swatch")
    end

    it "returns 404 for a partial" do
      get "/design-system/_swatch"
      expect(response).to have_http_status(:not_found)
    end

    it "returns 404 for the index page at its own URL" do
      LivingDesignSystem.config.pages_path = "design_system/guides"

      get "/design-system/index"
      expect(response).to have_http_status(:not_found)
    end

    it "returns 404 for an unknown page" do
      get "/design-system/__definitely_does_not_exist__"
      expect(response).to have_http_status(:not_found)
    end

    it "returns 404 for path traversal at the top level" do
      get "/design-system/../../etc/passwd"
      expect(response).to have_http_status(:not_found)
    end

    it "returns 404 for an absolute path" do
      get "/design-system//etc/passwd"
      expect(response).to have_http_status(:not_found)
    end
  end

  describe "GET /design-system/components/*id" do
    it "renders the component's documentation and live examples" do
      get "/design-system/components/sample_button"

      expect(response).to have_http_status(:ok)
      expect(response.body).to include(
        "<h1 class=\"lds-page-title\">SampleButtonComponent</h1>",
        "<p>A button for primary and secondary actions.</p><p>It submits its form unless it&#39;s given a type.</p>",
        "<p>Use one primary button per page. Pair it with a secondary button.</p>",
        "One of :primary or :secondary.",
        "Required",
        "Undocumented",
        "renders_one <span class=\"lds-slot-name\">:icon</span>",
        "renders_many <span class=\"lds-slot-name\">:badges</span>",
        '<button class="sample-button sample-button--primary">Save</button>',
        '<button class="sample-button sample-button--secondary">Cancel</button>',
        '<pre class="lds-code"><code>',
        "<style"
      )
      expect(response.body).not_to include("html_options", "<code>block</code>")
    end

    it "links each example to its own page" do
      get "/design-system/components/sample_button"
      expect(response.body).to include('<a class="lds-example-link" title="Open on its own page" aria-label="Open Primary on its own page" href="/design-system/components/sample_button/examples/primary">')
    end

    it "documents a component that isn't a ViewComponent" do
      LivingDesignSystem.config.component_paths = ["app/widgets"]
      LivingDesignSystem.config.component_suffix = ""

      get "/design-system/components/sample_plain"

      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Widgets::SamplePlain", "What it says", '<p id="sample-plain">Plain</p>')
      expect(response.body).not_to include("Slots")
    end

    it "renders a nested component" do
      get "/design-system/components/forms/sample_field"

      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Forms::SampleFieldComponent", "A labelled text field.", "No documented examples")
    end

    it "generates URLs for the current page from examples" do
      get "/design-system/components/sample_sort_link"

      expect(response).to have_http_status(:ok)
      expect(response.body).to include(
        '<a id="sort-link" href="/design-system/components/sample_sort_link?sort=name">Sort by name</a>',
        'id="current-page-form" action="/design-system/components/sample_sort_link"'
      )
    end

    it "keeps host route helpers working in the host layout" do
      get "/design-system/components/sample_button"
      expect(response.body).to include('<a id="host-home-link" href="/home">Home</a>')
    end

    it "raises a failing example's error by default outside development" do
      expect { get "/design-system/components/sample_broken" }.to raise_error(ActionView::Template::Error, /Boom/)
    end

    it "shows a failing example's error in its place when rescue_example_errors is on" do
      LivingDesignSystem.config.rescue_example_errors = true

      get "/design-system/components/sample_broken"

      expect(response).to have_http_status(:ok)
      expect(response.body).to include('<div class="lds-example-error" role="alert"><p><strong>RuntimeError</strong></p><pre>Boom</pre></div>',
        '<p id="working-example">Still here</p>')
    end

    it "returns 404 for an excluded component" do
      LivingDesignSystem.config.exclude_components = ["sample_broken_component"]

      get "/design-system/components/sample_broken"
      expect(response).to have_http_status(:not_found)
    end

    it "returns 404 for the file name with its suffix" do
      get "/design-system/components/sample_button_component"
      expect(response).to have_http_status(:not_found)
    end

    it "returns 404 for a non-component file in a component directory" do
      get "/design-system/components/forms/field_helpers"
      expect(response).to have_http_status(:not_found)
    end

    it "returns 404 for an unknown component" do
      get "/design-system/components/__definitely_does_not_exist__"
      expect(response).to have_http_status(:not_found)
    end

    it "returns 404 for path traversal in the component path" do
      get "/design-system/components/../../config/routes"
      expect(response).to have_http_status(:not_found)
    end
  end

  describe "GET /design-system/components/*id/examples/:example" do
    it "renders the example alone in the host layout" do
      get "/design-system/components/sample_dialog/examples/open"

      expect(response).to have_http_status(:ok)
      expect(response.body).to include('<dialog id="sample-dialog" open="open">Are you sure?</dialog>', 'id="host-home-link"')
      expect(response.body).not_to include('<h1 class="lds-page-title">', '<pre class="lds-code">')
    end

    it "returns 404 for an unknown example" do
      get "/design-system/components/sample_button/examples/nope"
      expect(response).to have_http_status(:not_found)
    end

    it "returns 404 for an unknown component" do
      get "/design-system/components/__definitely_does_not_exist__/examples/primary"
      expect(response).to have_http_status(:not_found)
    end
  end

  describe "the navigation partial on a host page" do
    it "links into the design system" do
      get "/home"

      expect(response).to have_http_status(:ok)
      expect(response.body).to include(
        '<a href="/design-system/components/sample_button">Sample Button</a>',
        '<a href="/design-system/components/forms/sample_field">Sample Field</a>',
        "<summary>Forms</summary>"
      )
    end
  end
end
