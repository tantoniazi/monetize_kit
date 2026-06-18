# frozen_string_literal: true

require "spec_helper"

RSpec.describe MonetizeKit::Affiliate do
  describe ".for" do
    it "returns pdf affiliates" do
      links = described_class.for(:pdf)

      expect(links.map { |l| l[:name] }).to contain_exactly("Adobe Acrobat", "SmallPDF")
    end

    it "returns hosting affiliates" do
      links = described_class.for(:hosting)

      expect(links.first[:name]).to eq("Hostinger")
    end

    it "returns an empty array for unknown categories" do
      expect(described_class.for(:unknown)).to eq([])
    end
  end
end
