class CreateArtworks < ActiveRecord::Migration[8.1]
  def change
    create_table :artworks do |t|
      t.string :title, null: false
      t.text :description
      t.references :artist, null: false, foreign_key: true

      t.timestamps
    end
  end
end
