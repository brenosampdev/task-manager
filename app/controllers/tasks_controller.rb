class TasksController < ApplicationController
  before_action :set_category
  before_action :set_task, only: %i[ show edit update destroy ]
  before_action :authenticate_user!

  def index
    @tasks = current_user.tasks
  end

  def show
  end

  def new
    @task = Task.new
  end

  def edit
  end

  def create
    @task = @category.tasks.build(task_params)

    respond_to do |format|
      if @task.save
        format.html { redirect_to category_task_path(@category, @task), notice: "Tarefa criada com sucesso." }
        format.json { render :show, status: :created, location: @task }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @task.errors, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @task.update(task_params)
        @pending_tasks = @category.tasks.pending
        @completed_tasks = @category.tasks.completed
        format.turbo_stream
        format.html { redirect_to category_task_path(@category, @task), notice: "Tarefa atualizada com sucesso.", status: :see_other }
        format.json { render :show, status: :ok, location: @task }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @task.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @task.destroy!
    redirect_to category_path(@category), notice: "Tarefa deletada com sucesso.", status: :see_other
  end

  private
    def set_task
      @task = @category.tasks.find(params.expect(:id))
    end

    def task_params
      params.expect(task: [ :title, :description, :status, :priority, :due_date ])
    end

    def set_category
      @category = current_user.categories.find(params[:category_id])
    end
end
