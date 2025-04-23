class RenameAdressToAddressInProperties < ActiveRecord::Migration[8.0]
  def change
    rename_column :properties, :adress, :address
  end
end
