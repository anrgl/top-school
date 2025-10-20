class Enrollment < ApplicationRecord
  belongs_to :user
  belongs_to :course

  after_create :track_enrollment
  after_update :track_finished_enrollment

  private

  def track_enrollment
    Yabeda.top_school.course_started.increment({ kind: course.kind })
    Yabeda.top_school.money_earned.increment({}, by: course.amount)
  end

  def track_finished_enrollment
    Yabeda.top_school.course_finished.increment({ kind: course.kind })
  end
end
