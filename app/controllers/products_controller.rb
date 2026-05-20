class ProductsController < ApplicationController
  before_action :set_product, only: %i[ show update destroy ]

  # GET /products
  def index
    @products = ProductService.all_products

    render json: @products
  end

  # GET /products/1
  def show
    render json: @product
  end

  # POST /products
  def create
    created, @product = ProductService.create_product(product_params)
    

    if created
      render json: @product, status: :created, location: @product
    else
      render json: @product.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /products/1
  def update
    updated, @product = ProductService.update_product(@product, product_params)

    if updated
      render json: @product
    else
      render json: @product.errors, status: :unprocessable_content
    end
  end

  # DELETE /products/1
  def destroy
    ProductService.destroy_product(@product)
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_product
      @product = ProductService.find_product_by_id(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def product_params
      params.expect(product: [ :name, :description, :price ])
    end
end
