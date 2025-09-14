class Organization < ApplicationRecord
  has_many :memberships, dependent: :destroy
end
