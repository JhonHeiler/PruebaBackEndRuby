module Types
  class MutationType < Types::BaseObject
    # MUTACIÓN: Crear tarea
    field :create_task, Types::TaskType, null: false do
      argument :title, String, required: true
      argument :description, String, required: false
      argument :status, String, required: false
      argument :due_date, GraphQL::Types::ISO8601Date, required: false
      argument :user_id, ID, required: true
    end

    def create_task(title:, description: nil, status: nil, due_date: nil, user_id:)
      Task.create!(
        title: title,
        description: description,
        status: status,
        due_date: due_date,
        user_id: user_id
      )
    end

    # MUTACIÓN: Actualizar tarea
    field :update_task, Types::TaskType, null: false do
      argument :id, ID, required: true
      argument :title, String, required: false
      argument :description, String, required: false
      argument :status, String, required: false
      argument :due_date, GraphQL::Types::ISO8601Date, required: false
    end

    def update_task(id:, title: nil, description: nil, status: nil, due_date: nil)
      task = Task.find(id)
      task.update!(
        title: title,
        description: description,
        status: status,
        due_date: due_date
      )
      task
    end

    # MUTACIÓN: Borrar tarea
    field :delete_task, Boolean, null: false do
      argument :id, ID, required: true
    end

    def delete_task(id:)
      task = Task.find(id)
      task.destroy
      true
    end
  end
end
