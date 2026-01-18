class RemoveDescFromCart < ActiveRecord::Migration[8.1]
  def change
    remove_column :carts,:description, :text
  end
end
