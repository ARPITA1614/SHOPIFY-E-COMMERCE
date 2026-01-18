class AddColumnToCart < ActiveRecord::Migration[8.1]
  def change
    add_column :carts, :quantity, :integer
  end
end
