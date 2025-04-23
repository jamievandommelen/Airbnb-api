class AddHostIdToProperties < ActiveRecord::Migration[8.0]
  def change
    add_reference :properties, :host, foreign_key: { to_table: :users }, null: true
  end
end
