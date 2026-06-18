# frozen_string_literal: true

module MonetizeKit
  class Adsense
    def self.client_id
      MonetizeKit.config.adsense_client_id
    end

    def self.slots
      MonetizeKit.config.adsense_slots || {}
    end

    def self.slot_for(position)
      slots[position.to_sym]
    end

    def self.resolve_slot(position: nil, slot: nil)
      return slot if slot.present?
      return slot_for(position) if position.present?

      nil
    end

    def self.enabled?
      MonetizeKit.config.enabled && client_id.present?
    end
  end
end
