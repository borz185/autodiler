Rails.application.routes.draw do
  root "home#index"
  resources :cars, only: [:index, :show]
  get '/order', to: 'cars#order', as: :order
  get '/test-drive', to: 'test_drives#index', as: :test_drive
  get '/service', to: 'services#index', as: :service
  get '/finance', to: 'finances#index', as: :finance
  post '/requests', to: 'requests#create', as: :requests
end