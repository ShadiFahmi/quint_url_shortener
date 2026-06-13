class CreateVisits < ActiveRecord::Migration[8.0]
  def change
    create_table :visits do |t|
      t.references :link, null: false, foreign_key: true
      t.string :visitor_key
      t.text :user_agent
      t.text :referrer
      t.string :ip

      t.timestamps
    end

    add_index :visits, [:link_id, :created_at] # get recent visits efficiently
    add_index :visits, :visitor_key # for future unique visitor analysis -- not in scope
  end
end
