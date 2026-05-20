class ProductService
  def self.all_products
    Product.all
  end

  def self.find_product_by_id(id)
    Product.find(id)
  end

  def self.create_product(product_params)
    product = Product.new(product_params)

    [product.save, product]
  end

  def self.update_product(product, product_params)
    [product.update(product_params), product]
  end

  def self.destroy_product(product)
    if product.destroy
      [true, product, []]
    else
      [false, nil, product.errors.full_messages]
    end
  end
end