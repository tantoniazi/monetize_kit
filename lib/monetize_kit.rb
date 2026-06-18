# frozen_string_literal: true

require "monetize_kit/version"
require "monetize_kit/config"
require "monetize_kit/adsense"
require "monetize_kit/affiliate"
require "monetize_kit/banner"
require "monetize_kit/tracker"
require "monetize_kit/engine"

module MonetizeKit
  class Error < StandardError; end
end
