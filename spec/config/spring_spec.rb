require "rails_helper"

RSpec.describe "Spring compatibility" do
  it "keeps code reloading enabled in the test environment, as Spring refuses to boot otherwise" do
    expect(Rails.application.config.cache_classes).to be false
  end
end
