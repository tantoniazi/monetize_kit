# frozen_string_literal: true

module MonetizeKitHelper
  def monetize_adsense(slot: nil)
    return unless MonetizeKit::Adsense.enabled?

    render partial: "monetize_kit/adsense", locals: { slot: slot }
  end

  def monetize_affiliate(category:)
    links = MonetizeKit::Affiliate.for(category)
    return if links.empty?

    render partial: "monetize_kit/affiliate", locals: { links: links, category: category }
  end

  def monetize_banner(position:)
    banner = MonetizeKit::Banner.pick(position)
    return if banner.nil?

    render partial: "monetize_kit/banner", locals: { banner: banner }
  end
end
