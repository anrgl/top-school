Yabeda.configure do
  group :top_school do
    counter :users_registered, tags: %i[kind], comment: "Users registered"
    counter :course_started, tags: %i[kind], comment: "Course started"
    counter :course_finished, tags: %i[kind], comment: "Course finished"
    counter :money_earned, comment: "Total GMV"

    gauge :user_online, comment: "Users online"
  end
end
