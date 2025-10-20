class HelloController < ApplicationController
  def index
    Yabeda.top_school.index_page_opened_total.increment
    render plain: "Main page"
  end

  def refresh_online
    users_online_count = rand(100..1000)
    Yabeda.top_school.user_online.set({}, users_online_count)
    render plain: "#{users_online_count} users online now"
  end

  def seed_everything
    GenerateEverythingJob.perform_now
    render plain: "Done!"
  end
end
