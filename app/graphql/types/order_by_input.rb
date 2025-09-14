# frozen_string_literal: true

module Types
  class OrderByInput < Types::BaseInputObject
    description "Input type for ordering queries"

    argument :field, String, required: true, description: "Field to order by"
    argument :direction, String, required: true, description: "Sort direction (asc or desc)"
  end
end