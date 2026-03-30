class DashboardController < ApplicationController
  def index
    @total_tasks = Task.count
    @completed_tasks = Task.completed.count
    @pending_tasks = Task.pending.count
  end
end
