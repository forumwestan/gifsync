# frozen_string_literal: true

class CreateWestanGifEntries < ActiveRecord::Migration[7.2]
  def change
    create_table :westan_gif_entries do |t|
      t.references :user, null: false, foreign_key: { on_delete: :cascade }, index: false
      t.string :digest, null: false, limit: 64
      t.text :url, null: false
    end
    add_index :westan_gif_entries, %i[user_id digest], unique: true
    add_index :westan_gif_entries, %i[user_id id]
  end
end
