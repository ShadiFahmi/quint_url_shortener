class CreateLinks < ActiveRecord::Migration[8.0]
  def change
    create_table :links do |t|
      t.string :name, null: false
      t.string :target_url, null: false
      t.string :slug, null: false

      t.timestamps
    end

    add_index :links, :slug, unique: true #fast lookup -- redirect requests needs links by slug, this index  make it fast and unique at DB
  end
end