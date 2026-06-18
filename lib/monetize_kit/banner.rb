# frozen_string_literal: true

module MonetizeKit
  class Banner
    Entry = Struct.new(:id, :name, :image_url, :link_url, :position, keyword_init: true)

    DATA = {
      sidebar: [
        {
          id: "sidebar-conexus-pro",
          name: "Conexus Pro",
          image_url: "/assets/monetize_kit/banners/conexus-pro.png",
          link_url: "https://conexus-systems.com.br"
        }
      ],
      header: [
        {
          id: "header-hostinger",
          name: "Hostinger",
          image_url: "/assets/monetize_kit/banners/hostinger.png",
          link_url: "https://hostinger.com"
        }
      ],
      footer: [
        {
          id: "footer-newsletter",
          name: "Newsletter",
          image_url: "/assets/monetize_kit/banners/newsletter.png",
          link_url: "https://conexus-systems.com.br/newsletter"
        }
      ]
    }.freeze

    def self.pick(position)
      entries = DATA[position.to_sym]
      return nil if entries.nil? || entries.empty?

      data = entries.sample
      Entry.new(position: position.to_sym, **data)
    end
  end
end
