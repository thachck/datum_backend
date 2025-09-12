class Grid < ApplicationRecord
  has_many :grid_fields, dependent: :destroy
  has_many :grid_views, dependent: :destroy
end
