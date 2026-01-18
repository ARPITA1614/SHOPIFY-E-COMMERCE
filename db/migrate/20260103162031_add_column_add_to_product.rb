class AddColumnAddToProduct < ActiveRecord::Migration[8.1]
  def change
    add_column :products, :Add_to_Cart, :string
  end
end
