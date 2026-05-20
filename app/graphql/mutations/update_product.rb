# frozen_string_literal: true

module Mutations
  class UpdateProduct < BaseMutation
    argument :id, ID, required: true
    argument :name, String, required: false
    argument :description, String, required: false
    argument :price, Float, required: false
    field :product, Types::ProductType, null: true
    field :errors, [String], null: false

    def resolve(id:, **attributes)
      product = ProductService.find_product_by_id(id)

      updated, product = ProductService.update_product(product, attributes)

      if updated
        { product: product, errors: [] }
      else
        { product: nil, errors: product.errors.full_messages }
      end
    end
  end
end
