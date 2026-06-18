# frozen_string_literal: true

module MonetizeKit
  class Affiliate
    DATA = {
      pdf: [
        { name: "Adobe Acrobat", url: "https://adobe.com" },
        { name: "SmallPDF", url: "https://smallpdf.com" }
      ],
      hosting: [
        { name: "Hostinger", url: "https://hostinger.com" }
      ]
    }.freeze

    def self.for(category)
      DATA[category.to_sym] || []
    end
  end
end
