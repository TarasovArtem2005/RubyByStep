class TasksController < ApplicationController
  before_action :require_login

  def index
    @tasks = Task.all
    @solutions = current_user.solutions.index_by(&:task_id)
  end

  def show
    @task = Task.find(params[:id])
  end
end
