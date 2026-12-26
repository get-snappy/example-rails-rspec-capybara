# frozen_string_literal: true

class StatusBadgeComponent < ViewComponent::Base
  LABELS = {
    "approved" => "Approved",
    "pending" => "Pending Review",
    "failed" => "Changes Detected"
  }.freeze

  def initialize(status:)
    @status = status.to_s
  end

  def label
    LABELS.fetch(@status, @status.capitalize)
  end

  def css_class
    "badge badge--#{@status}"
  end
end
