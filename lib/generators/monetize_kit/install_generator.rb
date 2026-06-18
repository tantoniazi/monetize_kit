# frozen_string_literal: true

require "rails/generators"
require "monetize_kit/installer"

module MonetizeKit
  module Generators
    class InstallGenerator < Rails::Generators::Base
      source_root File.expand_path("templates", __dir__)

      desc "Creates MonetizeKit initializer and mounts engine routes"

      def copy_initializer
        template "monetize_kit.rb", "config/initializers/monetize_kit.rb"
      end

      def mount_routes
        MonetizeKit::Installer.install_routes(root: destination_root)
      end

      def show_next_steps
        return unless behavior == :invoke

        MonetizeKit::Installer.print_next_steps
      end
    end
  end
end
