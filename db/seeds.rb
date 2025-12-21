hello_task = Task.find_or_initialize_by(title: "Hello, Ruby")
hello_task.description = "Выведи строку Hello, Ruby!"
hello_task.save!

test = hello_task.tests.find_or_initialize_by(code: "")
test.expected_output = "Hello, Ruby!\n"
test.save!



sum_two = Task.find_or_initialize_by(title: "Сумма двух чисел")
sum_two.description =
  "Заведите переменную a со значением 10 и b со значением 20. Выведите в консоль их сумму."
sum_two.save!


test = sum_two.tests.find_or_initialize_by(code: "")
test.expected_output = "30\n"
test.save!



func_hello = Task.find_or_initialize_by(title: "Метод greet")
func_hello.description = <<~Text
  Напиши метод greet(name),
  который выводит:
  Hello, <name>
Text
func_hello.save!


test = func_hello.tests.find_or_initialize_by(code: "puts greet 'Ruby'")
test.expected_output = "Hello, Ruby\n"
test.save!

func_lst_sum = Task.find_or_initialize_by(title: "Сумма массива")
func_lst_sum.description = <<~Text
  Напиши метод sum(lst),
  который возвращает сумму элементов массива lst.
Text
test = func_lst_sum.tests.find_or_initialize_by(code: "puts sum [1, 2, 3]")
test.expected_output = "6\n"
test.save!
test = func_lst_sum.tests.find_or_initialize_by(code: "puts sum [9, 9, 9, 9]")
test.expected_output = "36\n"
test.save!
test = func_lst_sum.tests.find_or_initialize_by(code: "puts sum []")
test.expected_output = "0\n"
test.save!