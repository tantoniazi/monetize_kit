# frozen_string_literal: true

module MonetizeKit
  class Engine < ::Rails::Engine
    isolate_namespace MonetizeKit

    initializer "monetize_kit.helpers" do
      ActiveSupport.on_load(:action_view) do
        include MonetizeKitHelper
      end
    end

    rake_tasks do
      load root.join("lib/tasks/monetize_kit.rake")
    end
  end
end
