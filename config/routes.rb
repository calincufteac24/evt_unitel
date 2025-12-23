Rails.application.routes.draw do
  mount Stejar::Engine => '/stejar'

  # Check by Kamal if the app is up after deployment
  get 'up' => 'rails/health#show', as: :rails_health_check

  # Design system page: layout and components
  get 'ds' => 'ds#show', as: :ds
  # Page counter
  get '/p/:id/ivc' => 'application#count'

  namespace :account do
    resource :user_profile, only: %i[show edit update destroy] do
      member do
        get :password
        patch :password
      end
    end
  end

  # Root path
  root 'application#show'

  get '/search', to: 'stejar/cms/website/searches#index', as: :search
  get '/:id' => 'application#show', as: :page
end
