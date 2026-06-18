# frozen_string_literal: true

require "spec_helper"

RSpec.describe MonetizeKit::Config do
  describe ".setup" do
    it "yields configuration" do
      MonetizeKit.setup do |config|
        config.adsense_client_id = "ca-pub-test"
        config.adsense_slots = { top: "111", sidebar: "222" }
        config.enabled = false
      end

      expect(MonetizeKit.config.adsense_client_id).to eq("ca-pub-test")
      expect(MonetizeKit.config.adsense_slots).to eq(top: "111", sidebar: "222")
      expect(MonetizeKit.config.enabled).to be(false)
    end
  end

  it "defaults enabled to true and slots to empty hash" do
    expect(MonetizeKit.config.enabled).to be(true)
    expect(MonetizeKit.config.adsense_slots).to eq({})
  end
end
