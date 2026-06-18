# frozen_string_literal: true

require "spec_helper"

RSpec.describe "MonetizeKit install generator" do
  it "loads the generator class" do
    expect do
      require "generators/monetize_kit/install_generator"
    end.not_to raise_error

    expect(MonetizeKit::Generators::InstallGenerator).to be < Rails::Generators::Base
  end

  it "has the initializer template" do
    template = MonetizeKit::Engine.root.join(
      "lib/generators/monetize_kit/templates/monetize_kit.rb"
    )
    expect(template).to exist
    expect(template.read).to include("config.adsense_slots")
  end
end
