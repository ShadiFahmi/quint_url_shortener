Rails.application.routes.draw do
  #Dashboard
  root "links#index"
  
  #Link management
  resources :links,
            param: :slug,
            only: [:new, :create, :show]
  
  #public redirect endpoint
  get "/r/:slug",
      to: "redirects#show",
      as: :redirect
end
