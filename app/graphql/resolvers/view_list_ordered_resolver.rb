module Resolvers
  class ViewListOrderedResolver < BaseResolver
    type [Types::GridViewType], null: false
    argument :orderBy, [Types::OrderByInput], required: false, default_value: []

    def resolve(orderBy:)
      query = ::GridView.all

      orderBy.each do |order_item|
        field = normalize_field_name(order_item[:field])
        direction = order_item[:direction].downcase.to_sym

        if valid_field?(field) && valid_direction?(direction)
          query = query.order(field => direction)
        end
      end

      query
    end

    private

    def normalize_field_name(field)
      field_mappings = {
        "isDefault" => "is_default",
        "isPublic" => "is_public",
        "createdAt" => "created_at",
        "updatedAt" => "updated_at",
        "createdById" => "created_by_id",
        "gridId" => "grid_id"
      }

      field_mappings[field] || field.underscore
    end

    def valid_field?(field)
      %w[id name is_default is_public created_at updated_at created_by_id grid_id].include?(field)
    end

    def valid_direction?(direction)
      [:asc, :desc].include?(direction)
    end
  end
end
