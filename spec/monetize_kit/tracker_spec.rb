# frozen_string_literal: true

require "spec_helper"

RSpec.describe MonetizeKit::Tracker do
  let(:request) { instance_double("Request", remote_ip: "203.0.113.1") }
  let(:logger) { instance_double("Logger", info: nil) }
  let(:rails) { class_double("Rails", logger: logger) }

  before do
    stub_const("Rails", rails)
  end

  describe ".track_click" do
    it "logs click events" do
      described_class.track_click(type: "banner", id: "sidebar-1", request: request)

      expect(logger).to have_received(:info).with(
        "[MONETIZE] action=click type=banner id=sidebar-1 ip=203.0.113.1"
      )
    end
  end

  describe ".track_impression" do
    it "logs impression events" do
      described_class.track_impression(type: "banner", id: "sidebar-1", request: request)

      expect(logger).to have_received(:info).with(
        "[MONETIZE] action=impression type=banner id=sidebar-1 ip=203.0.113.1"
      )
    end
  end
end
