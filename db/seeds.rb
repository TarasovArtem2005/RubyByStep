# 1. Вывод строки
hello_task = Task.find_or_initialize_by(title: "Hello, Ruby")
hello_task.description = "Выведи строку Hello, Ruby!"
hello_task.save!

test = hello_task.tests.find_or_initialize_by(code: "")
test.expected_output = "Hello, Ruby!\n"
test.save!


# 2. Сумма чисел
sum_two = Task.find_or_initialize_by(title: "Сумма двух чисел")
sum_two.description =
  "Заведите переменную a со значением 10 и b со значением 20. Выведите в консоль их сумму."
sum_two.save!


test = sum_two.tests.find_or_initialize_by(code: "")
test.expected_output = "30\n"
test.save!


# 3. Метод Greet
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

# 4. Проверка положительного числа
positive_task = Task.find_or_initialize_by(title: "Положительное число")
positive_task.description = "Напишите метод positive?(n), который возвращает true если число положительное, иначе false."
positive_task.save!

test = positive_task.tests.find_or_initialize_by(code: "puts positive?(5)")
test.expected_output = "true\n"
test.save!

test2 = positive_task.tests.find_or_initialize_by(code: "puts positive?(-3)")
test2.expected_output = "false\n"
test2.save!

# 5. Квадрат числа
square_task = Task.find_or_initialize_by(title: "Квадрат числа")
square_task.description = "Напишите метод square(n), который возвращает квадрат числа n."
square_task.save!

test = square_task.tests.find_or_initialize_by(code: "puts square(5)")
test.expected_output = "25\n"
test.save!

# 6. Минимум из двух
min_task = Task.find_or_initialize_by(title: "Минимум из двух")
min_task.description = "Напишите метод min(a, b), который возвращает минимальное из двух чисел."
min_task.save!

test = min_task.tests.find_or_initialize_by(code: "puts min(5, 3)")
test.expected_output = "3\n"

test.save!