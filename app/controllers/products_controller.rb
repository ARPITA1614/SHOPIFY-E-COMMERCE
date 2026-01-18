class ProductsController < ApplicationController
    before_action :set_product, only: %i[show edit update destroy]

    def index
        @products=Product.all
    end

    def new
        @product=Product.new
    end

    def create
            @product=Product.new(product_params) 
            if @product.save
                redirect_to products_path, notice: "Product has been created successfully"
            else
                render :new
            end
    end

    def show
    end

    def product_params
      params.require(:product).permit(:name,:price,:description)
    end



    def edit
    end


    def update
      if @product.update(product_params)
                redirect_to products_path, notice: "Product has been updated successfully"
      else
                render :new
      end
    end

    def destroy
      @product.destroy!
      redirect_to products_path, notice: "Product has been removed from the product successfully"
    end


    def set_product
      @product=Product.find(params[:id])
    end
end