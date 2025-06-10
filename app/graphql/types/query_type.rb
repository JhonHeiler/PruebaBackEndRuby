module Types
  class QueryType < Types::BaseObject
    # 1️⃣ Consultar todos los usuarios
    field :users, [Types::UserType], null: false

    def users
      User.all
    end

    # 2️⃣ Consultar todas las tareas
    field :tasks, [Types::TaskType], null: false

    def tasks
      Task.all
    end

    # 6️⃣ Consultar un solo usuario con sus tareas
    field :user, Types::UserType, null: false do
      argument :id, ID, required: true
    end

    def user(id:)
      User.find(id)
    end
  end
end
