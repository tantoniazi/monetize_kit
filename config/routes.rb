# frozen_string_literal: true

MonetizeKit::Engine.routes.draw do
  get "track/click", to: "tracked#click", as: :track_click
end
