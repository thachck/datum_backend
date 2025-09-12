module Resolvers
  class GridViewResolver < BaseResolver
    type Types::GridViewType, null: false
    argument :id, ID

    def resolve(id:)
      ::GridView.find(id)
    end
  end
end
