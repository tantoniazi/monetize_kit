# frozen_string_literal: true

require "spec_helper"

RSpec.describe MonetizeKit::Config do
  describe ".setup" do
    it "yields configuration" do
      MonetizeKit.setup do |config|
        config.adsense_client_id = "ca-pub-test"
        config.enabled = false
      end

      expect(MonetizeKit.config.adsense_client_id).to eq("ca-pub-test")
      expect(MonetizeKit.config.enabled).to be(false)
    end
  end

  it "defaults enabled to true" do
    expect(MonetizeKit.config.enabled).to be(true)
  end
end
