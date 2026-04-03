# app/controllers/products_controller.rb
class ProductsController < ApplicationController
  def index
    render json: Product.all
  end

  def show
    product = Product.find_by(id: params[:id])

    if product
      render json: product
    else
      render json: { error: "Product not found" }, status: 404
    end
  end

  def create
    product = Product.create!(product_params)
    render json: product, status: :created
  end

  private

  def product_params
    params.require(:product).permit(:name, :price, :vendor, :category)
  end
end