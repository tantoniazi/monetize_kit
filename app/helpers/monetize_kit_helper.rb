# frozen_string_literal: true

module MonetizeKitHelper
  def monetize_adsense(slot: nil, position: nil)
    return unless MonetizeKit::Adsense.enabled?

    resolved_slot = MonetizeKit::Adsense.resolve_slot(position: position, slot: slot)
    return if resolved_slot.blank?

    render partial: "monetize_kit/adsense", locals: { slot: resolved_slot, position: position }
  end

  def monetize_affiliate(category: nil, path: nil)
    links = if path.present?
              MonetizeKit::Affiliate.for_page(path)
            elsif category.present?
              MonetizeKit::Affiliate.for(category)
            else
              []
            end
    return if links.empty?

    resolved_category = category || MonetizeKit::Affiliate.infer_category(path)
    render partial: "monetize_kit/affiliate", locals: { links: links, category: resolved_category }
  end

  def monetize_banner(position:)
    banner = MonetizeKit::Banner.pick(position)
    return if banner.nil?

    render partial: "monetize_kit/banner", locals: { banner: banner }
  end
end
