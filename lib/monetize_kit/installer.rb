# frozen_string_literal: true

require "fileutils"

module MonetizeKit
  class Installer
    INITIALIZER_RELATIVE_PATH = "config/initializers/monetize_kit.rb"
    ROUTES_RELATIVE_PATH = "config/routes.rb"
    MOUNT_ROUTE = '  mount MonetizeKit::Engine, at: "/monetize_kit"'
    MOUNT_ROUTE_PATTERN = /mount\s+MonetizeKit::Engine/

    class << self
      def template_path
        Engine.root.join("lib/generators/monetize_kit/templates/monetize_kit.rb")
      end

      def run(root: Rails.root)
        install_initializer(root: root)
        install_routes(root: root)
        print_next_steps
      end

      def install_initializer(root:)
        destination = root.join(INITIALIZER_RELATIVE_PATH)

        unless template_path.exist?
          warn "MonetizeKit install template not found: #{template_path}"
          return false
        end

        if destination.exist?
          warn "Skipping initializer (already exists): #{INITIALIZER_RELATIVE_PATH}"
          return false
        end

        FileUtils.mkdir_p(destination.dirname)
        FileUtils.cp(template_path, destination)
        puts "Created #{INITIALIZER_RELATIVE_PATH}"
        true
      end

      def install_routes(root:)
        routes_file = root.join(ROUTES_RELATIVE_PATH)

        unless routes_file.exist?
          warn "Skipping routes (#{ROUTES_RELATIVE_PATH} not found)"
          return false
        end

        content = routes_file.read
        if content.match?(MOUNT_ROUTE_PATTERN)
          warn "Skipping routes (MonetizeKit::Engine mount already present)"
          return false
        end

        routes_file.write(inject_route(content))
        puts "Added MonetizeKit mount route to #{ROUTES_RELATIVE_PATH}"
        true
      end

      def inject_route(content)
        if content.match?(/Rails\.application\.routes\.draw\s+do/)
          content.sub(/Rails\.application\.routes\.draw\s+do\n/) do |match|
            "#{match}#{MOUNT_ROUTE}\n"
          end
        else
          "#{content.rstrip}\n\nRails.application.routes.draw do\n#{MOUNT_ROUTE}\nend\n"
        end
      end

      def print_next_steps
        puts
        puts "MonetizeKit installed successfully!"
        puts
        puts "Next steps:"
        puts "  1. Set your Google AdSense client ID in config/initializers/monetize_kit.rb"
        puts "     or via ENV[\"ADSENSE_CLIENT_ID\"]"
        puts "  2. Replace AdSense slot IDs (top, sidebar, footer, result_1, result_2, blog_inline)"
        puts "     or set ADSENSE_SLOT_* environment variables"
        puts "  3. Replace placeholder affiliate URLs in lib/monetize_kit/affiliate.rb"
        puts "     (or fork the gem) with your real partner links"
        puts "  4. Add helpers to your views, e.g.:"
        puts "       <%= monetize_adsense(position: :top) %>"
        puts "       <%= monetize_affiliate(category: :pdf) %>"
        puts
        puts "Not included in this gem (handle separately):"
        puts "  - Email capture / newsletter"
        puts "  - SEO (meta tags, sitemap, structured data)"
        puts "  - A/B testing"
        puts "  - Geolocation-based ad targeting"
        puts
      end
    end
  end
end
