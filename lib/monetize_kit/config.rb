# frozen_string_literal: true

module MonetizeKit
  class Config
    attr_accessor :adsense_client_id, :enabled

    def initialize
      @enabled = true
    end
  end

  def self.config
    @config ||= Config.new
  end

  def self.setup
    yield(config)
  end
end
