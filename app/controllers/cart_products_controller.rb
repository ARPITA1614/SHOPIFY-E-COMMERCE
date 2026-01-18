class CartProductsController < ApplicationController
  def create
    product = Product.find(params[:product_id])
    cart = current_cart

    cart_product = cart.cart_products.find_or_initialize_by(product: product)
    cart_product.quantity = (cart_product.quantity || 0) + 1
    cart_product.save

    redirect_to carts_path, notice: "Product added to cart"
  end

  def update
  cart_product = CartProduct.find(params[:id])

  if params[:operation] == "decrease"
    cart_product.quantity -= 1
  elsif params[:operation] == "increase"
    cart_product.quantity += 1
  end

  if cart_product.quantity <= 0
    cart_product.destroy
  else
    cart_product.save
  end

  # Reload cart & associations
  @cart = current_cart
  @cart.cart_products.reload

  redirect_to cart_path

  end


  def destroy
    cart_product = CartProduct.find(params[:id])
    cart_product.destroy
    redirect_to cart_path, notice: "Product removed from cart"
  end

  private

  def current_cart
    Cart.find(session[:cart_id])
  rescue ActiveRecord::RecordNotFound
    cart = Cart.create
    session[:cart_id] = cart.id
    cart
  end
end
