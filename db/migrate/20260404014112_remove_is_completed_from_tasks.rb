class RemoveIsCompletedFromTasks < ActiveRecord::Migration[8.1]
  def change
    remove_column :tasks, :is_completed, :boolean
  end
end
