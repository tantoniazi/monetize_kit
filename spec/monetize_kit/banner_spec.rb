# frozen_string_literal: true

require "spec_helper"

RSpec.describe MonetizeKit::Banner do
  describe ".pick" do
    it "returns a banner entry for a known position" do
      banner = described_class.pick(:sidebar)

      expect(banner).to be_a(MonetizeKit::Banner::Entry)
      expect(banner.position).to eq(:sidebar)
      expect(banner.id).to eq("sidebar-conexus-pro")
      expect(banner.name).to be_present
      expect(banner.image_url).to be_present
      expect(banner.link_url).to be_present
    end

    it "returns nil for positions without banners" do
      stub_const("MonetizeKit::Banner::DATA", { empty: [] })

      expect(described_class.pick(:empty)).to be_nil
    end

    it "returns nil for unknown positions" do
      expect(described_class.pick(:nonexistent)).to be_nil
    end
  end
end
