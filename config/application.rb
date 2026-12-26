# frozen_string_literal: true

require_relative "boot"

require "rails"
require "action_controller/railtie"
require "action_view/railtie"

Bundler.require(*Rails.groups)

module RailsRspecCapybaraExample
  class Application < Rails::Application
    config.load_defaults 8.0
    config.eager_load = false
    config.secret_key_base = "snappy-rails-rspec-capybara-example-secret-key-base-0123456789abcdef"
    config.hosts.clear
  end
end
