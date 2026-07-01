Rails.application.routes.draw do
  root to: 'emails#index'
  resources :emails do
    member do
      patch :toggle_read
    end
  end
end
