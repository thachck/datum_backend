module Resolvers
  class GetDefaultGridViewResolver < BaseResolver
    type Types::GridViewType, null: false
    argument :kind, String

    def resolve(kind:)
      ::GridView.joins(:grid)
        .where(grids: {kind: kind, organization_id: context[:current_user].organization_ids}, is_default: true)
        .first
    end
  end
end
