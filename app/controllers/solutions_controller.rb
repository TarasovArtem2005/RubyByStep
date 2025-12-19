class SolutionsController < ApplicationController
  before_action :require_login

  def create
    task = Task.find(params[:task_id])
    test = task.tests.first

    full_code = params[:code] + "\n" + test.code

    Rails.logger.debug "Full code:\n#{full_code}"
    Rails.logger.debug "Expected output: #{test.expected_output}"

    output = run_ruby(full_code)

    Rails.logger.debug "Actual output: #{output}"

    passed = output == test.expected_output

    solution = Solution.find_or_initialize_by(user: current_user, task: task)
    solution.passed = passed
    solution.save!

    flash[:passed] = passed
    flash[:result] = passed ? "✅ Задача решена!" : "❌ Неверный результат"

    redirect_to task_path(task)
  end


  private

  def run_ruby(code)
    IO.popen("ruby", "r+") do |io|
      io.puts code
      io.close_write
      io.read
    end
  rescue
    ""
  end
end
