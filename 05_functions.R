# ============================================
# R 函数演示
# ============================================

# ==========================================
# 1. 内置函数
# ==========================================
print("=== Built-in Functions ===")

# 数学函数
print(paste("Absolute Value:", abs(-10)))
print(paste("Square Root:", sqrt(16)))
print(paste("Ceiling:", ceiling(3.14)))
print(paste("Floor:", floor(3.14)))
print(paste("Round:", round(3.14159, 2)))
print(paste("Power:", 2^3))

# 字符串函数
print(paste("String Length:", nchar("Hello")))
print(paste("Uppercase:", toupper("hello")))
print(paste("Lowercase:", tolower("HELLO")))

# 序列函数
print(paste("Sum of 1:5:", sum(1:5)))
print(paste("Mean of 1:5:", mean(1:5)))
print(paste("Max of 1:5:", max(1:5)))

# ==========================================
# 2. 自定义函数
# ==========================================
print("\n=== Custom Functions ===")

# 简单函数
greet <- function() {
  print("Hello, R!")
}
greet()

# 带参数的函数
greet_person <- function(name) {
  print(paste("Hello,", name, "!"))
}
greet_person("Zhang San")

# 带默认参数的函数
greet_default <- function(name = "Friend") {
  print(paste("Hello, ", name, "!", sep = ""))
}
greet_default()
greet_default("Li Si")

# 返回值的函数
add <- function(a, b) {
  return(a + b)
}
print(paste("2 + 3 =", add(2, 3)))

# 返回多个值 (列表)
calc_stats <- function(numbers) {
  return(list(
    sum = sum(numbers),
    mean = mean(numbers),
    max = max(numbers),
    min = min(numbers)
  ))
}

stats <- calc_stats(c(1, 2, 3, 4, 5))
print("Statistics:")
print(stats)

# ==========================================
# 3. 可变参数 (...)
# ==========================================
print("\n=== Variable Arguments (...) ===")

# 接受任意数量参数的函数
sum_all <- function(...) {
  args <- list(...)
  return(sum(unlist(args)))
}
print(paste("sum_all(1, 2, 3) =", sum_all(1, 2, 3)))
print(paste("sum_all(1, 2, 3, 4, 5) =", sum_all(1, 2, 3, 4, 5)))

# ==========================================
# 4. 匿名函数
# ==========================================
print("\n=== Anonymous Functions ===")

# 在 apply 系列函数中使用匿名函数
numbers <- 1:5
squared <- sapply(numbers, function(x) x^2)
print("Squares:")
print(squared)

# ==========================================
# 5. 递归函数
# ==========================================
print("\n=== Recursive Functions ===")

# 计算阶乘
factorial_recursive <- function(n) {
  if (n <= 1) {
    return(1)
  }
  return(n * factorial_recursive(n - 1))
}
print(paste("5! =", factorial_recursive(5)))

# 斐波那契数列
fibonacci <- function(n) {
  if (n <= 1) {
    return(n)
  }
  return(fibonacci(n - 1) + fibonacci(n - 2))
}
print("First 10 Fibonacci Numbers:")
fib_seq <- sapply(0:9, fibonacci)
print(fib_seq)

# ==========================================
# 6. 闭包 (Closure)
# ==========================================
print("\n=== Closures ===")

# 创建计数器
create_counter <- function() {
  count <- 0
  return(function() {
    count <<- count + 1
    return(count)
  })
}

counter <- create_counter()
print(paste("Counter 1:", counter()))
print(paste("Counter 2:", counter()))
print(paste("Counter 3:", counter()))

# ==========================================
# 7. 函数作为参数
# ==========================================
print("\n=== Higher-Order Functions ===")

# 接受函数作为参数
apply_operation <- function(x, y, operation) {
  return(operation(x, y))
}

print(paste("5 + 3 =", apply_operation(5, 3, function(a, b) a + b)))
print(paste("5 * 3 =", apply_operation(5, 3, function(a, b) a * b)))

# ==========================================
# 8. 作用域
# ==========================================
print("\n=== Scoping ===")

global_var <- "全局变量"

scope_demo <- function() {
  local_var <- "Local Variable"
  print(paste("Inside function - Global:", global_var))
  print(paste("Inside function - Local:", local_var))
}
scope_demo()
# print(local_var)  # This would error, as local_var is local
