# MonetizeKit

Rails engine gem for monetizing web applications: Google AdSense snippets, affiliate links, custom banners, and click/impression tracking via mountable helpers and views.

**v0.2** — ready for AdSense + affiliates across a mini-SaaS network. Not a full ad network (no admin panel, A/B testing, or geolocation yet).

## What is included

| Feature | Status |
|---------|--------|
| Google AdSense (position → slot mapping) | ✅ |
| Affiliate links (static DATA, PT copy) | ✅ |
| Direct ad sales / sponsored banners | ✅ (`Banner` class) |
| Click/impression tracking (Rails.logger) | ✅ |
| Email capture | ❌ separate concern |
| SEO | ❌ separate concern |
| A/B testing, geolocation | ❌ future |

## Installation

Add to your Gemfile:

```ruby
# From RubyGems
gem "monetize_kit"

# Local path (development)
gem "monetize_kit", path: "../monetize_kit"

# Or from Git
gem "monetize_kit", git: "https://github.com/tantoniazi/monetizekit.git"
```

Then run the installer:

```bash
bundle install
rails monetize_kit:install
# or: rails generate monetize_kit:install
```

This creates `config/initializers/monetize_kit.rb` and adds the engine mount to `config/routes.rb`.

## Configuration

The installer creates `config/initializers/monetize_kit.rb`. You can also create it manually:

```ruby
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
```

Replace slot IDs with your real AdSense ad unit IDs. Set `config.enabled = false` in development to hide ads.

## Mount engine routes

The installer adds this to `config/routes.rb` if it is not already present:

```ruby
Rails.application.routes.draw do
  mount MonetizeKit::Engine, at: "/monetize_kit"
  # ...
end
```

The engine exposes `GET /monetize_kit/track/click` for tracked affiliate and banner clicks.

## View helpers

Helpers are auto-included in Action View.

### Google AdSense

Use `position:` (maps to `config.adsense_slots`) or `slot:` directly:

```erb
<%# Home — top banner %>
<%= monetize_adsense(position: :top) %>

<%# Sidebar %>
<%= monetize_adsense(position: :sidebar) %>

<%# Result page — 2–3 ads %>
<%= monetize_adsense(position: :result_1) %>
<%= monetize_adsense(position: :result_2) %>

<%# Blog inline %>
<%= monetize_adsense(position: :blog_inline) %>

<%# Or pass slot ID directly %>
<%= monetize_adsense(slot: "9998887776") %>
```

### Affiliates

By category:

```erb
<%= monetize_affiliate(category: :pdf) %>
<%= monetize_affiliate(category: :hosting) %>
<%= monetize_affiliate(category: :finance) %>
```

By request path (infers category from URL):

```erb
<%# /pdf-para-word → :pdf affiliates (Adobe, Microsoft 365, Dropbox) %>
<%= monetize_affiliate(path: request.path) %>
```

### Sponsored banners (direct sales)

```erb
<%= monetize_banner(position: :sidebar) %>
<%= monetize_banner(position: :header) %>
<%= monetize_banner(position: :footer) %>
```

## Page-type examples

### Home

```erb
<header>
  <%= monetize_adsense(position: :top) %>
</header>

<aside>
  <%= monetize_adsense(position: :sidebar) %>
  <%= monetize_banner(position: :sidebar) %>
</aside>

<footer>
  <%= monetize_adsense(position: :footer) %>
</footer>
```

### Upload / tool page

```erb
<%= monetize_adsense(position: :top) %>
<%= monetize_affiliate(path: request.path) %>
```

### Result page (after conversion)

```erb
<%= monetize_adsense(position: :result_1) %>
<%= monetize_adsense(position: :result_2) %>
<%= monetize_affiliate(category: :pdf) %>
```

### Blog post

```erb
<%= monetize_adsense(position: :blog_inline) %>
<%= monetize_affiliate(category: :general) %>
```

## Affiliates included

| Partner | Category | Tagline (PT) |
|---------|----------|--------------|
| Adobe Acrobat | pdf | Precisa editar PDFs profissionalmente? |
| Microsoft 365 | pdf | Converter para Word e editar online |
| Dropbox | pdf | Armazene seus arquivos na nuvem |
| Hostinger | hosting | Hospedagem rápida e acessível… |
| NordVPN | vpn | Proteja sua navegação… |
| Canva | general | Crie imagens e materiais visuais… |
| Grammarly | general | Revise textos e melhore sua escrita… |
| Asaas | finance | Cobranças, boletos e PIX… |
| Cora | finance | Conta PJ gratuita… |
| Contabilizei | erp | Contabilidade online para MEI… |

URLs are placeholders — replace with your real affiliate links in `lib/monetize_kit/affiliate.rb` or fork the gem.

## Tracking

- **Banners**: impressions logged on render; clicks via `/monetize_kit/track/click`
- **Affiliates**: clicks tracked through the same endpoint
- Events go to `Rails.logger` as `[MONETIZE] action=click|impression type=... id=... ip=...`

For production analytics, pipe logs to your stack or extend `MonetizeKit::Tracker`.

## What is NOT in this gem

- **Email capture / newsletter** — use a dedicated gem or your own model
- **SEO** (meta tags, sitemap, structured data) — separate concern
- **Premium subscriptions** — your app’s billing layer
- **Admin panel** for managing ads/affiliates — DATA is static in code for now

## Development

```bash
cd monetize_kit
bundle install
bundle exec rspec
```

## License

MIT — see [LICENSE](LICENSE).
