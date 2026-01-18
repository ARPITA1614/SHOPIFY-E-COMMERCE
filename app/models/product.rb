class Product < ApplicationRecord
  validates :name, :price, :description, presence: true
   has_many :cart_products
  has_many :carts, through: :cart_products
end
