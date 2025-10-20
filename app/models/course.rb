class Course < ApplicationRecord
  has_many :users, through: :enrollment
  has_many :enrollments
end
