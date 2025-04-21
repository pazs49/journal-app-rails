class DashboardController < ApplicationController
  before_action :authenticate_user!
  def show
    @category = Category.new
    @categories = current_user.categories
    @today_tasks = current_user.tasks.where(due_date: Date.today)
  end

  def profile
    render partial: 'profile'
  end
end
