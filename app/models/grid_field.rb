class GridField < ApplicationRecord
  belongs_to :grid
  has_many :grid_view_fields, dependent: :destroy
end
