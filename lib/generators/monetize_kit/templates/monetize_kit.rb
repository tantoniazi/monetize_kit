# frozen_string_literal: true

MonetizeKit.setup do |config|
  config.adsense_client_id = ENV.fetch("ADSENSE_CLIENT_ID", "ca-pub-XXXXXXXXXX")
  config.enabled = Rails.env.production?

  config.adsense_slots = {
    top: ENV.fetch("ADSENSE_SLOT_TOP", "1234567890"),
    sidebar: ENV.fetch("ADSENSE_SLOT_SIDEBAR", "2345678901"),
    footer: ENV.fetch("ADSENSE_SLOT_FOOTER", "3456789012"),
    result_1: ENV.fetch("ADSENSE_SLOT_RESULT_1", "4567890123"),
    result_2: ENV.fetch("ADSENSE_SLOT_RESULT_2", "5678901234"),
    blog_inline: ENV.fetch("ADSENSE_SLOT_BLOG_INLINE", "6789012345")
  }
end
