class CreateExhibitionArtworks < ActiveRecord::Migration[8.1]
  def change
    create_table :exhibition_artworks do |t|
      t.references :exhibition, null: false, foreign_key: true
      t.references :artwork, null: false, foreign_key: true
      t.references :submitted_by, null: false, foreign_key: { to_table: :users }
      t.integer :status, null: false, default: 0

      t.timestamps
    end

    add_index :exhibition_artworks, [ :exhibition_id, :artwork_id ], unique: true
  end
end
