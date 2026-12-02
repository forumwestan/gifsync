# frozen_string_literal: true

# name: westan-gif-sync
# about: Private GIF libraries for Westan members
# version: 1.0.0
# authors: Westan

module ::WestanGifSync
  class Engine < ::Rails::Engine
    config.root = __dir__
    engine_name "westan_gif_sync"
    isolate_namespace WestanGifSync
  end
end

after_initialize do
  add_to_serializer(:current_user, :westan_gif_sync) { true }
end
