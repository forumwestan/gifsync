# frozen_string_literal: true

module WestanGifSync
  class Entry < ActiveRecord::Base
    self.table_name = "westan_gif_entries"
  end
end
