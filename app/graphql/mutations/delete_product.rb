# frozen_string_literal: true

module Mutations
  class DeleteProduct < BaseMutation
    argument :id, ID, required: true

    field :product, Types::ProductType, null: true
    field :errors, [String], null: false

    def resolve(id:)
      product = ProductService.find_product_by_id(id)

      ProductGraphqlService.destroy_product(product)
    end
  end
end
