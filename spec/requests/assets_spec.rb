require "rails_helper"

RSpec.describe "Assets", type: :request do
  def stylesheet_urls
    Nokogiri::HTML(response.body).css("link[rel=stylesheet]").map { |link| link["href"] }
  end

  def importmap_urls
    JSON.parse(Nokogiri::HTML(response.body).at_css("script[type=importmap]").text)["imports"]
  end

  def expect_served(url)
    get url
    expect(response).to have_http_status(:ok), "expected #{url} to be served"
  end

  describe "public layout" do
    it "links bootstrap before the app stylesheets" do
      get root_path

      expect(stylesheet_urls).to match [
        %r{/assets/bootstrap\.min-\w+\.css},
        %r{/assets/theme-\w+\.css},
        %r{/assets/fonts-\w+\.css},
        %r{/assets/show-\w+\.css},
        %r{/assets/application-\w+\.css}
      ]
    end

    it "serves every linked stylesheet" do
      get root_path

      stylesheet_urls.each { |url| expect_served(url) }
    end

    it "maps rails-ujs and turbolinks for the application module" do
      get root_path

      expect(importmap_urls.keys).to include("application", "@rails/ujs", "turbolinks")
    end

    it "serves every module of the importmap" do
      get root_path

      importmap_urls.each_value { |url| expect_served(url) }
    end

    it "serves the font referenced by the font stylesheet" do
      get root_path
      get stylesheet_urls.find { |url| url.include?("/fonts-") }

      font_url = response.body[%r{url\("(/assets/PfefferMediaeval-\w+\.otf)"\)}, 1]
      expect(font_url).to be_present
      expect_served(font_url)
    end
  end

  describe "admin layout" do
    it "serves bootstrap and the admin stylesheets" do
      get admin_path, env: http_basic_auth_env

      expect(stylesheet_urls).to match [
        %r{/assets/bootstrap\.min-\w+\.css},
        %r{/assets/theme-\w+\.css},
        %r{/assets/admin-\w+\.css}
      ]
      stylesheet_urls.each { |url| expect_served(url) }
    end
  end
end
