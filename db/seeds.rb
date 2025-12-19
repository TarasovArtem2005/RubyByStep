hello_task = Task.find_or_create_by!(
  title: "Hello, Ruby"
) do |task|
  task.description = "Выведи строку Hello, Ruby!"
end

hello_task.tests.find_or_create_by!(
  code: ""
) do |test|
  test.expected_output = "Hello, Ruby!\n"
end


