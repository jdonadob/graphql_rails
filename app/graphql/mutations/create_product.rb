# frozen_string_literal: true

module Mutations
  class CreateProduct < BaseMutation
    argument :name, String, required: true
    argument :description, String, required: true
    argument :price, Float, required: true
    field :product, Types::ProductType, null: true
    field :errors, [String], null: false

    def resolve(name:, price:, description:)
      created, product = ProductGraphqlService.create_product(name:, description:, price:)
      if created
        { product: product, errors: [] }
      else
        { product: nil, errors: product.errors.full_messages }
      end
    end
  end
end
