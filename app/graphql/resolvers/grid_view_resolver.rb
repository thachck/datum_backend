module Resolvers
  class GridViewResolver < BaseResolver
    type Types::GridViewType, null: false
    argument :id, Int

    def resolve(id:)
      ::GridView.find(id)
    end
  end
end
