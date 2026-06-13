class CreateArtists < ActiveRecord::Migration[8.1]
  def change
    create_table :artists do |t|
      t.string :name, null: false
      t.text :bio
      t.references :user, null: true, foreign_key: true, index: { unique: true }

      t.timestamps
    end
  end
end
