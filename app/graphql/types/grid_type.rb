# frozen_string_literal: true

module Types
  class GridType < Types::BaseObject
    field :id, ID, null: false
    field :created_at, GraphQL::Types::ISO8601DateTime, null: false
    field :updated_at, GraphQL::Types::ISO8601DateTime, null: false
    field :name, String, null: false
    field :description, String
    field :organization_id, Integer, null: false
    field :kind, Types::GridKind, null: false
    field :grid_views, [Types::GridViewType]
    field :grid_fields, [Types::GridFieldType]
  end
end
