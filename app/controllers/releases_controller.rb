# frozen_string_literal: true

class ReleasesController < ApplicationController
  RELEASES = [
    { version: "v2.14.0", branch: "main", snapshots: 42, status: "approved" },
    { version: "v2.13.4", branch: "feat/checkout-totals", snapshots: 18, status: "pending" },
    { version: "v2.13.3", branch: "fix/mobile-drawer", snapshots: 27, status: "failed" }
  ].freeze

  def index
    @status_filter = params[:status].to_s
    @releases =
      if @status_filter.empty? || @status_filter == "all"
        RELEASES
      else
        RELEASES.select { |r| r[:status] == @status_filter }
      end
  end
end
