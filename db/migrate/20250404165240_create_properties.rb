class CreateProperties < ActiveRecord::Migration[8.0]
  def change
    create_table :properties do |t|
      t.string :title
      t.string :description
      t.string :adress
      t.integer :price_per_night
      t.integer :max_guests

      t.timestamps
    end
  end
end
