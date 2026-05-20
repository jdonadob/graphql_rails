class ProductGraphqlService
  def self.create_product(name:, description:, price:)
    product = Product.new(name:, description:, price:)

    [product.save, product]
  end

  def self.destroy_product(product)
    if product.destroy
      { product: product, errors: [] }
    else
      { product: nil, errors: product.errors.full_messages }
    end
  end
end