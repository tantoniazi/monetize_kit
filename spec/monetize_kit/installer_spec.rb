# frozen_string_literal: true

require "spec_helper"
require "monetize_kit/installer"

RSpec.describe MonetizeKit::Installer do
  let(:tmpdir) { Dir.mktmpdir("monetize_kit_install") }

  after { FileUtils.remove_entry(tmpdir) }

  describe ".template_path" do
    it "points to the install template" do
      expect(described_class.template_path).to exist
      expect(described_class.template_path.read).to include("MonetizeKit.setup")
    end
  end

  describe ".install_initializer" do
    it "copies the initializer template" do
      described_class.install_initializer(root: Pathname(tmpdir))

      initializer = File.join(tmpdir, "config/initializers/monetize_kit.rb")
      expect(File).to exist(initializer)
      expect(File.read(initializer)).to include('ENV.fetch("ADSENSE_CLIENT_ID"')
    end

    it "skips when initializer already exists" do
      destination = File.join(tmpdir, "config/initializers/monetize_kit.rb")
      FileUtils.mkdir_p(File.dirname(destination))
      File.write(destination, "# existing")

      expect do
        described_class.install_initializer(root: Pathname(tmpdir))
      end.to output(/Skipping initializer/).to_stderr
    end
  end

  describe ".inject_route" do
    it "inserts mount route inside routes.draw block" do
      routes = <<~RUBY
        Rails.application.routes.draw do
          root "home#index"
        end
      RUBY

      result = described_class.inject_route(routes)
      expect(result).to include('mount MonetizeKit::Engine, at: "/monetize_kit"')
      expect(result).to match(/routes\.draw do\n  mount MonetizeKit::Engine/)
    end
  end

  describe ".install_routes" do
    it "adds mount route when missing" do
      routes_path = File.join(tmpdir, "config/routes.rb")
      FileUtils.mkdir_p(File.dirname(routes_path))
      File.write(routes_path, <<~RUBY)
        Rails.application.routes.draw do
          root "home#index"
        end
      RUBY

      described_class.install_routes(root: Pathname(tmpdir))

      expect(File.read(routes_path)).to include('mount MonetizeKit::Engine, at: "/monetize_kit"')
    end

    it "skips when mount route already present" do
      routes_path = File.join(tmpdir, "config/routes.rb")
      FileUtils.mkdir_p(File.dirname(routes_path))
      File.write(routes_path, <<~RUBY)
        Rails.application.routes.draw do
          mount MonetizeKit::Engine, at: "/monetize_kit"
        end
      RUBY

      expect do
        described_class.install_routes(root: Pathname(tmpdir))
      end.to output(/Skipping routes/).to_stderr
    end
  end
end
