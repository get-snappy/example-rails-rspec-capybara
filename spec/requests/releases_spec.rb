# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Releases", type: :request do
  it "snapshots the full release board across desktop and mobile viewports" do
    get releases_path
    expect(response).to have_http_status(:ok)

    snap(
      response.body,
      name: "Releases - Responsive",
      full_page: true,
      dimensions: [
        { width: 1280, height: 720 },
        { width: 375, height: 812 }
      ]
    )
  end

  it "snapshots the release board in dark mode" do
    get releases_path
    expect(response).to have_http_status(:ok)

    snap(
      response.body,
      name: "Releases - Dark Mode",
      full_page: true,
      dark_mode: true,
      dimensions: [{ width: 1280, height: 720 }]
    )
  end
end
