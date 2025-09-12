# frozen_string_literal: true

module Types
  class GridViewFieldType < Types::BaseObject
    field :id, ID, null: false
    field :created_at, GraphQL::Types::ISO8601DateTime, null: false
    field :updated_at, GraphQL::Types::ISO8601DateTime, null: false
    field :grid_view_id, Integer, null: false
    field :grid_field_id, Integer, null: false
    field :is_visible, Boolean, null: false
    field :is_pinned, Boolean, null: false
    field :display_order, Integer, null: false
    field :width, Integer, null: false
    field :grid_view, [Types::GridViewType]
    field :grid_field, [Types::GridFieldType]
  end
end
