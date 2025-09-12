module Resolvers
  class GridResolver < BaseResolver
    type Types::GridType, null: false
    argument :id, ID

    def resolve(id:)
      ::Grid.find(id)
    end
  end
end
