class AddQuantityToCartProducts < ActiveRecord::Migration[8.1]
  def change
    add_column :cart_products, :quantity, :integer, default: 1, null: false
  end
end
