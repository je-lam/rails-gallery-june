class CreateExhibitions < ActiveRecord::Migration[8.1]
  def change
    create_table :exhibitions do |t|
      t.string :title, null: false
      t.text :description
      t.date :starts_on
      t.date :ends_on

      t.timestamps
    end
  end
end
