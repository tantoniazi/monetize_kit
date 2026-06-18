# frozen_string_literal: true

require_relative "lib/monetize_kit/version"

Gem::Specification.new do |spec|
  spec.name          = "monetize_kit"
  spec.version       = MonetizeKit::VERSION
  spec.authors       = ["Conexus Systems"]
  spec.email         = ["dev@conexus-systems.com.br"]

  spec.summary       = "Monetization helpers for Rails apps (AdSense, affiliates, banners, tracking)"
  spec.description   = "A mountable Rails engine with view helpers for Google AdSense, affiliate links, " \
                        "custom banners, and click/impression tracking."
  spec.homepage      = "https://github.com/tantoniazi/monetizekit"
  spec.license       = "MIT"

  spec.required_ruby_version = ">= 3.1.0"

  spec.metadata = {
    "homepage_uri" => spec.homepage,
    "source_code_uri" => spec.homepage,
    "rubygems_mfa_required" => "true"
  }

  spec.files = Dir.chdir(File.expand_path(__dir__)) do
    tracked = `git ls-files -z 2>/dev/null`.split("\x0")
    if tracked.empty?
      Dir["{lib,app,config}/**/*", "LICENSE", "README.md", "CHANGELOG.md", "Rakefile"].select { |f| File.file?(f) }
    else
      tracked.select do |f|
        File.file?(f) &&
          (f.start_with?("lib/", "app/", "config/") || %w[README.md CHANGELOG.md LICENSE Rakefile].include?(f))
      end
    end
  end

  spec.require_paths = ["lib"]

  spec.add_dependency "rails", ">= 7.0"

  spec.add_development_dependency "rspec", "~> 3.0"
  spec.add_development_dependency "rubocop", ">= 1.0"
end
