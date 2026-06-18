# frozen_string_literal: true

module MonetizeKit
  class Tracker
    def self.track_click(type:, id:, request:)
      log_event("click", type, id, request)
    end

    def self.track_impression(type:, id:, request:)
      log_event("impression", type, id, request)
    end

    def self.log_event(action, type, id, request)
      ip = request&.remote_ip || "unknown"
      Rails.logger.info("[MONETIZE] action=#{action} type=#{type} id=#{id} ip=#{ip}")
    end

    private_class_method :log_event
  end
end
