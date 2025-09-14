# frozen_string_literal: true

module Types
  class GridViewType < Types::BaseObject
    field :id, ID, null: false
    field :created_at, GraphQL::Types::ISO8601DateTime, null: false
    field :updated_at, GraphQL::Types::ISO8601DateTime, null: false
    field :grid_id, Integer, null: false
    field :name, String, null: false
    field :created_by_id, Integer, null: false
    field :created_by, Types::UserType, null: false
    field :is_default, Boolean, null: false
    field :filters, GraphQL::Types::JSON, null: false
    field :sorting, GraphQL::Types::JSON, null: false
    field :is_public, Boolean, null: false
    field :grid, GridType, null: false
    field :grid_view_fields, [Types::GridViewFieldType]
  end
end
