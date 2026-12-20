class CreateListings < ActiveRecord::Migration[8.1]
  def change
    create_table :listings do |t|
      t.string :title
      t.decimal :price
      t.text :description
      t.string :category
      t.string :location
      t.string :status
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
