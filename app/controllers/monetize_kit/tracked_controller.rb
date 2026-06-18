# frozen_string_literal: true

module MonetizeKit
  class TrackedController < ApplicationController
    def click
      MonetizeKit::Tracker.track_click(
        type: params[:type],
        id: params[:id],
        request: request
      )

      redirect_to params[:redirect_to], allow_other_host: true
    end
  end
end
