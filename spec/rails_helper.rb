# frozen_string_literal: true

ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"

require "rspec/rails"
require "capybara/rspec"
require "view_component/test_helpers"
require "snappy_rails"

module ComponentLayoutHelper
  def wrap_component_html(fragment)
    css_href = ApplicationController.helpers.stylesheet_path("application")
    <<~HTML
      <!DOCTYPE html>
      <html lang="en">
        <head>
          <meta charset="utf-8" />
          <link rel="stylesheet" href="#{css_href}" />
        </head>
        <body>
          <div class="component-stage">#{fragment}</div>
        </body>
      </html>
    HTML
  end
end

RSpec.configure do |config|
  config.include SnappyRails::Helpers
  config.include ViewComponent::TestHelpers, type: :component
  config.include ComponentLayoutHelper, type: :component
end
