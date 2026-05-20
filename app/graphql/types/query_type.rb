# frozen_string_literal: true

module Types
  class QueryType < Types::BaseObject
    field :products, [Types::ProductType], null: false

    field :product, Types::ProductType, null: true do
      argument :id, ID, required: true
    end

    def products
      ProductService.all_products
    end

    def product(id:)
      ProductService.find_product_by_id(id)
    end
  end
end
