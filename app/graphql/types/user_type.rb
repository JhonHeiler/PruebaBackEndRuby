module Types
  class UserType < Types::BaseObject
    field :id, ID, null: false
    field :email, String, null: false
    field :full_name, String, null: true
    field :role, String, null: true
    field :tasks, [Types::TaskType], null: true  # si quieres incluir las tareas del usuario
  end
end
