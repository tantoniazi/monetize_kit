# frozen_string_literal: true

module MonetizeKit
  class Adsense
    def self.client_id
      MonetizeKit.config.adsense_client_id
    end

    def self.enabled?
      MonetizeKit.config.enabled && client_id.present?
    end
  end
end
