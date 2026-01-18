class CartsController < ApplicationController
  before_action :set_cart, only: [ :show, :destroy ]

  def index
    @cart = current_cart
    @cart.cart_products.reload
  end

  def show
     @cart = current_cart
    @cart.cart_products.reload
  end

  def destroy
    @cart.destroy
    session[:cart_id] = nil
    redirect_to products_path, notice: "Cart cleared"
  end

  private

  def current_cart
    Cart.find(session[:cart_id])
  rescue ActiveRecord::RecordNotFound
    cart = Cart.create
    session[:cart_id] = cart.id
    cart
  end

  def set_cart
    @cart = current_cart
  end
end
