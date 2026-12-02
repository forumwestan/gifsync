# frozen_string_literal: true

WestanGifSync::Engine.routes.draw do
  get "/users/:user_id" => "libraries#index", defaults: { format: :json }
  post "/users/:user_id" => "libraries#create", defaults: { format: :json }
end

Discourse::Application.routes.draw { mount WestanGifSync::Engine, at: "/westan-gifs" }
