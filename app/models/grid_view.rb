class GridView < ApplicationRecord
  belongs_to :grid
  belongs_to :created_by, class_name: 'User', foreign_key: 'created_by_id'
  has_many :grid_view_fields, dependent: :destroy
end
