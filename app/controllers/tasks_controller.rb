class TasksController < ApplicationController
  before_action :authenticate_user!

  def create
    @category = Category.find(params[:category_id])
    @task = @category.tasks.build(task_params)
    if @task.save
      flash.now[:notice] = "Task created successfully"
      @new_task = @category.tasks.new
      respond_to do |format|
        format.turbo_stream
      end
    else
      flash.now[:alert] = @task.errors.full_messages.join(', ')
      @new_task = @task
      respond_to do |format|
        format.turbo_stream
      end
    end
  end

  def update
    @category = Category.find(params[:category_id])
    @task = @category.tasks.find(params[:id])
    if @task.update(task_params)
      respond_to do |format|
        format.turbo_stream { flash.now[:notice] = "Task updated successfully" }
      end
    else
      respond_to do |format|
        format.turbo_stream
      end
    end
  end

  def destroy
    @category = Category.find(params[:category_id])
    @task = @category.tasks.find(params[:id])
    @task.destroy
    respond_to do |format|
      format.turbo_stream
    end
  end

  private

  def task_params
    params.require(:task).permit(:name, :due_date)
  end

end
