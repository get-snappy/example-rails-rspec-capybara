# frozen_string_literal: true

Rails.application.routes.draw do
  root "releases#index"
  get "/releases", to: "releases#index", as: :releases
end
