class SolutionsController < ApplicationController
  before_action :require_login

  def create
    task = Task.find(params[:task_id])
    tests = task.tests

    user_code = params[:code]

    all_passed = true
    results = []

    tests.each_with_index do |test, index|
      full_code = user_code + "\n" + test.code
      Rails.logger.debug "Running test #{index + 1}:\n#{full_code}"

      output = run_ruby(full_code)
      passed = output == test.expected_output

      Rails.logger.debug "Expected: #{test.expected_output}"
      Rails.logger.debug "Actual: #{output}"
      Rails.logger.debug "Passed: #{passed}"

      results << { test_number: index + 1, passed: passed, output: output, expected: test.expected_output }
      all_passed &&= passed
    end

    solution = Solution.find_or_initialize_by(user: current_user, task: task)
    solution.passed = all_passed
    solution.save!


    flash[:passed] = all_passed
    flash[:result] = results.map do |r|
      r[:passed] ? "✅ Test #{r[:test_number]} passed" : "❌ Test #{r[:test_number]} failed"
    end.join("<br>").html_safe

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
