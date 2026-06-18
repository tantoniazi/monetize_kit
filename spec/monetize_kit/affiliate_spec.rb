# frozen_string_literal: true

require "spec_helper"

RSpec.describe MonetizeKit::Affiliate do
  describe ".for" do
    it "returns pdf affiliates sorted by priority" do
      links = described_class.for(:pdf)

      expect(links.map { |l| l[:name] }).to eq(["Adobe Acrobat", "Microsoft 365", "Dropbox"])
    end

    it "returns hosting affiliates" do
      links = described_class.for(:hosting)

      expect(links.first[:name]).to eq("Hostinger")
      expect(links.first[:tagline]).to be_present
    end

    it "returns finance affiliates" do
      links = described_class.for(:finance)

      expect(links.map { |l| l[:name] }).to contain_exactly("Asaas", "Cora")
    end

    it "returns an empty array for unknown categories" do
      expect(described_class.for(:unknown)).to eq([])
    end

    it "includes required fields for each affiliate" do
      described_class::DATA.each do |entry|
        expect(entry).to include(:name, :url, :tagline, :category, :priority, :id, :cta)
      end
    end
  end

  describe ".infer_category" do
    it "infers pdf from tool paths" do
      expect(described_class.infer_category("/pdf-para-word")).to eq(:pdf)
      expect(described_class.infer_category("/compress-pdf")).to eq(:pdf)
      expect(described_class.infer_category("/jpg-para-png")).to eq(:pdf)
    end

    it "infers hosting from hosting paths" do
      expect(described_class.infer_category("/hosting-barato")).to eq(:hosting)
    end

    it "infers finance from finance paths" do
      expect(described_class.infer_category("/cobranca-pix")).to eq(:finance)
    end

    it "defaults to general for unmatched paths" do
      expect(described_class.infer_category("/blog/dicas")).to eq(:general)
      expect(described_class.infer_category("/")).to eq(:general)
    end
  end

  describe ".for_page" do
    it "returns affiliates for the inferred category" do
      links = described_class.for_page("/pdf-para-word")

      expect(links.map { |l| l[:name] }).to eq(["Adobe Acrobat", "Microsoft 365", "Dropbox"])
    end

    it "returns general affiliates for blog paths" do
      links = described_class.for_page("/blog/como-usar-pdf")

      expect(links.map { |l| l[:name] }).to contain_exactly("Canva", "Grammarly")
    end
  end
end
