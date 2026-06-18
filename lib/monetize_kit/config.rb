# frozen_string_literal: true

module MonetizeKit
  class Config
    attr_accessor :adsense_client_id, :adsense_slots, :enabled

    def initialize
      @enabled = true
      @adsense_slots = {}
    end
  end

  def self.config
    @config ||= Config.new
  end

  def self.setup
    yield(config)
  end
end
