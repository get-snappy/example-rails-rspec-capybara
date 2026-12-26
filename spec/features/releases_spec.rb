# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Filtering releases", type: :feature do
  it "snapshots the filtered view using Capybara page" do
    visit releases_path
    select "Pending", from: "Status"
    click_button "Filter"

    expect(page).to have_content("v2.13.4")
    expect(page).not_to have_content("v2.14.0")

    snap(
      page,
      name: "Releases - Filtered Pending",
      full_page: true,
      dimensions: [{ width: 1280, height: 720 }]
    )
  end
end
