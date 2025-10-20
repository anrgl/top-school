class GenerateEverythingJob < ApplicationJob
  queue_as :default

  def perform
    seed_students
    seed_paid_courses
    seed_free_courses
    seed_enrollments_to_paid_course
    seed_enrollments_to_free_course
    update_enrollments_status
  end

  private

  def seed_enrollments_to_paid_course
    rand(1..10).times do
      user = User.order("RANDOM()").first
      course = Course.where(kind: "paid").order("RANDOM()").first
      Enrollment.create(user:, course:)
    end
  end

  def seed_enrollments_to_free_course
    rand(1..10).times do
      user = User.order("RANDOM()").first
      course = Course.where(kind: "free").order("RANDOM()").first
      Enrollment.create(user:, course:)
    end
  end

  def seed_students
    rand(5..7).times { User.create(kind: "student") }
  end

  def seed_free_courses
    rand(10..20).times { Course.create(kind: "free", amount: 0) }
  end

  def seed_paid_courses
    rand(1..10).times { Course.create(kind: "paid", amount: rand(100..1000)) }
  end

  def update_enrollments_status
    rand(1..5).times do
      Enrollment.order("RANDOM()").first.update(status: "finish")
    end
  end
end
