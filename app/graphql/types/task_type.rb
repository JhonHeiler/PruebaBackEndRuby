module Types
  class TaskType < Types::BaseObject
    field :id, ID, null: false
    field :title, String, null: true
    field :description, String, null: true
    field :status, String, null: true
    field :due_date, GraphQL::Types::ISO8601Date, null: true
    field :user, Types::UserType, null: false
  end
end
