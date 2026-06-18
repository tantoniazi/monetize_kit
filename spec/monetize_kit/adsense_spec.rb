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
end
