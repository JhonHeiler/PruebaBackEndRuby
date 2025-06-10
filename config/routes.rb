Rails.application.routes.draw do
  namespace :api do
    resources :users, only: %i[index show]
    resources :tasks
  end

  # GraphQL Playground (solo en desarrollo)
  if Rails.env.development?
    mount GraphiQL::Rails::Engine, at: "/graphiql", graphql_path: "/graphql"
  end

  # Endpoint de GraphQL (POST)
  post "/graphql", to: "graphql#execute"
end
