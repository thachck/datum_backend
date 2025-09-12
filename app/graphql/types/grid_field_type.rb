# frozen_string_literal: true

module Types
  class GridFieldType < Types::BaseObject
    field :id, ID, null: false
    field :created_at, GraphQL::Types::ISO8601DateTime, null: false
    field :updated_at, GraphQL::Types::ISO8601DateTime, null: false
    field :grid_id, Integer, null: false
    field :field_name, String, null: false
    field :display_name, String, null: false
    field :kind, Types::GridFieldKind, null: false
    field :grid, Types::GridType, null: false
  end
end
