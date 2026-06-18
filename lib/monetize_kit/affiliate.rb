# frozen_string_literal: true

module MonetizeKit
  class Affiliate
    DATA = [
      {
        id: "adobe-acrobat",
        name: "Adobe Acrobat",
        url: "https://www.adobe.com/br/acrobat.html?aff=placeholder",
        tagline: "Precisa editar PDFs profissionalmente?",
        cta: "Experimentar Adobe Acrobat",
        category: :pdf,
        priority: 1
      },
      {
        id: "microsoft-365",
        name: "Microsoft 365",
        url: "https://www.microsoft.com/pt-br/microsoft-365?aff=placeholder",
        tagline: "Converter para Word e editar online",
        cta: "Conhecer Microsoft 365",
        category: :pdf,
        priority: 2
      },
      {
        id: "dropbox",
        name: "Dropbox",
        url: "https://www.dropbox.com/pt_BR?aff=placeholder",
        tagline: "Armazene seus arquivos na nuvem",
        cta: "Criar conta no Dropbox",
        category: :pdf,
        priority: 3
      },
      {
        id: "hostinger",
        name: "Hostinger",
        url: "https://www.hostinger.com.br?aff=placeholder",
        tagline: "Hospedagem rápida e acessível para seu site ou ferramenta online",
        cta: "Ver planos Hostinger",
        category: :hosting,
        priority: 1
      },
      {
        id: "nordvpn",
        name: "NordVPN",
        url: "https://nordvpn.com/pt/?aff=placeholder",
        tagline: "Proteja sua navegação e acesse conteúdo com segurança",
        cta: "Conhecer NordVPN",
        category: :vpn,
        priority: 1
      },
      {
        id: "canva",
        name: "Canva",
        url: "https://www.canva.com/pt_br/?aff=placeholder",
        tagline: "Crie imagens e materiais visuais em minutos",
        cta: "Usar Canva grátis",
        category: :general,
        priority: 1
      },
      {
        id: "grammarly",
        name: "Grammarly",
        url: "https://www.grammarly.com/?aff=placeholder",
        tagline: "Revise textos e melhore sua escrita em português e inglês",
        cta: "Testar Grammarly",
        category: :general,
        priority: 2
      },
      {
        id: "asaas",
        name: "Asaas",
        url: "https://www.asaas.com/?aff=placeholder",
        tagline: "Cobranças, boletos e PIX para seu negócio digital",
        cta: "Abrir conta Asaas",
        category: :finance,
        priority: 1
      },
      {
        id: "cora",
        name: "Cora",
        url: "https://www.cora.com.br/?aff=placeholder",
        tagline: "Conta PJ gratuita com emissão de boletos e cartão empresarial",
        cta: "Conhecer Cora",
        category: :finance,
        priority: 2
      },
      {
        id: "contabilizei",
        name: "Contabilizei",
        url: "https://www.contabilizei.com.br/?aff=placeholder",
        tagline: "Contabilidade online para MEI e pequenas empresas",
        cta: "Falar com Contabilizei",
        category: :erp,
        priority: 1
      }
    ].freeze

    PATH_PATTERNS = {
      pdf: %r{/pdf|/word|/excel|/ppt|/powerpoint|/compress|/merge|/split|/converter|/ocr|/jpg|/png|/image}i,
      hosting: %r{/hosting|/dominio|/site|/servidor}i,
      vpn: %r{/vpn|/seguranca|/privacidade}i,
      finance: %r{/finance|/pagamento|/cobranca|/boleto|/pix|/asaas}i,
      erp: %r{/contabil|/erp|/nota-fiscal|/nf-e|/contabilizei}i
    }.freeze

    def self.for(category)
      DATA.select { |entry| entry[:category] == category.to_sym }
          .sort_by { |entry| entry[:priority] }
    end

    def self.infer_category(path)
      PATH_PATTERNS.each do |category, pattern|
        return category if path.to_s.match?(pattern)
      end

      :general
    end

    def self.for_page(path)
      self.for(infer_category(path))
    end
  end
end
