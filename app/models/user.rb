class User < ApplicationRecord
  has_many :courses, through: :enrollment
  has_many :enrollments

  after_create :track_user

  private

  def track_user
    Yabeda.top_school.users_registered.increment({ kind: })
  end
end
