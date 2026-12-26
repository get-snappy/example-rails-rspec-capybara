# frozen_string_literal: true

require "rails_helper"

RSpec.describe StatusBadgeComponent, type: :component do
  it "renders approved and failed badge variants" do
    approved = render_inline(described_class.new(status: "approved"))
    expect(approved.text).to include("Approved")
    snap(
      wrap_component_html(approved.to_html),
      name: "StatusBadgeComponent - approved",
      dimensions: [{ width: 260, height: 96 }]
    )

    failed = render_inline(described_class.new(status: "failed"))
    expect(failed.text).to include("Changes Detected")
    snap(
      wrap_component_html(failed.to_html),
      name: "StatusBadgeComponent - failed",
      dimensions: [{ width: 260, height: 96 }]
    )
  end
end
