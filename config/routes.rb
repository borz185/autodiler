Rails.application.routes.draw do
  namespace :admin do
    root "dashboard#index"
    
    resources :requests, only: [:index, :show, :update]
    
    # Авто: список, редактирование + создание нового
    resources :cars, only: [:index, :edit, :update, :new, :create]
    
    # Акции: список + создание новой
    resources :promotions, only: [:index, :new, :create, :edit, :update] 
  end

  root "home#index"
  resources :cars, only: [:index, :show]
  get '/order', to: 'cars#order', as: :order
  get '/test-drive', to: 'test_drives#index', as: :test_drive
  get '/service', to: 'services#index', as: :service
  get '/finance', to: 'finances#index', as: :finance
  post '/requests', to: 'requests#create', as: :requests
end