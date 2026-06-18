# frozen_string_literal: true

require "monetize_kit/installer"

namespace :monetize_kit do
  desc "Install MonetizeKit initializer and mount engine routes"
  task install: :environment do
    MonetizeKit::Installer.run
  end
end
