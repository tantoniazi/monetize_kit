# frozen_string_literal: true

require "spec_helper"

RSpec.describe MonetizeKit::Adsense do
  describe ".enabled?" do
    it "is true when configured and client id is present" do
      MonetizeKit.setup do |config|
        config.adsense_client_id = "ca-pub-123"
        config.enabled = true
      end

      expect(described_class.enabled?).to be(true)
    end

    it "is false when disabled globally" do
      MonetizeKit.setup do |config|
        config.adsense_client_id = "ca-pub-123"
        config.enabled = false
      end

      expect(described_class.enabled?).to be(false)
    end

    it "is false when client id is blank" do
      MonetizeKit.setup do |config|
        config.adsense_client_id = nil
        config.enabled = true
      end

      expect(described_class.enabled?).to be(false)
    end
  end

  describe ".resolve_slot" do
    before do
      MonetizeKit.setup do |config|
        config.adsense_slots = {
          top: "111",
          sidebar: "222",
          result_1: "333"
        }
      end
    end

    it "returns slot directly when provided" do
      expect(described_class.resolve_slot(slot: "999")).to eq("999")
    end

    it "maps position to configured slot" do
      expect(described_class.resolve_slot(position: :top)).to eq("111")
      expect(described_class.resolve_slot(position: :result_1)).to eq("333")
    end

    it "prefers explicit slot over position" do
      expect(described_class.resolve_slot(position: :top, slot: "999")).to eq("999")
    end

    it "returns nil when neither slot nor position resolves" do
      expect(described_class.resolve_slot).to be_nil
      expect(described_class.resolve_slot(position: :unknown)).to be_nil
    end
  end
end
