Rails.application.routes.draw do
  mount Yabeda::Prometheus::Exporter, at: "/metrics"

  get "up" => "rails/health#show", as: :rails_health_check

  get "hello/index"
  get "seed" => "hello#seed_everything"
  get "refresh_online" => "hello#refresh_online"
end
