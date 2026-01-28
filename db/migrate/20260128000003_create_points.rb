class CreatePoints < ActiveRecord::Migration[8.1]
  def change
    create_table :points do |t|
      t.string :name, null: false
      t.text :description
      t.references :user, null: false, foreign_key: true
      t.st_point :lonlat, geographic: true, srid: 4326, null: false

      t.timestamps
    end

    add_index :points, :lonlat, using: :gist
  end
end
