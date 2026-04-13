Rails.application.routes.draw do
  root "appointments#index"

  resources :clients
  resources :services
  
  resources :appointments do
    collection do
      get :today
      get :tomorrow
    end

    member do
      patch :complete
      patch :cancel
    end
  end

  get "financeiro", to: "financeiro#index"
  get "financeiro/entrada", to: "financeiro#entrada", as: :financeiro_entrada
  get "financeiro/saida", to: "financeiro#saida", as: :financeiro_saida
  get "financeiro/resumo_anual", to: "financeiro#resumo_anual", as: :financeiro_resumo_anual
end
