json.extract! task, :id, :title, :description, :status, :priority, :due_date, :category_id, :user_id, :created_at, :updated_at
json.url task_url(task, format: :json)
