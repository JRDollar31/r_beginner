# ============================================
# R 函数演示
# ============================================

# ==========================================
# 1. 内置函数
# ==========================================
print("=== 内置函数 ===")

# 数学函数
print(paste("绝对值:", abs(-10)))
print(paste("平方根:", sqrt(16)))
print(paste("向上取整:", ceiling(3.14)))
print(paste("向下取整:", floor(3.14)))
print(paste("四舍五入:", round(3.14159, 2)))
print(paste("幂运算:", 2^3))

# 字符串函数
print(paste("字符串长度:", nchar("Hello")))
print(paste("转大写:", toupper("hello")))
print(paste("转小写:", tolower("HELLO")))

# 序列函数
print(paste("1:5 的和:", sum(1:5)))
print(paste("1:5 的平均:", mean(1:5)))
print(paste("1:5 的最大值:", max(1:5)))

# ==========================================
# 2. 自定义函数
# ==========================================
print("\n=== 自定义函数 ===")

# 简单函数
greet <- function() {
  print("Hello, R!")
}
greet()

# 带参数的函数
greet_person <- function(name) {
  print(paste("Hello,", name, "!"))
}
greet_person("张三")

# 带默认参数的函数
greet_default <- function(name = "朋友") {
  print(paste("你好，", name, "!", sep = ""))
}
greet_default()
greet_default("李四")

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
print("统计结果:")
print(stats)

# ==========================================
# 3. 可变参数 (...)
# ==========================================
print("\n=== 可变参数 ===")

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
print("\n=== 匿名函数 ===")

# 在 apply 系列函数中使用匿名函数
numbers <- 1:5
squared <- sapply(numbers, function(x) x^2)
print("平方:")
print(squared)

# ==========================================
# 5. 递归函数
# ==========================================
print("\n=== 递归函数 ===")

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
print("斐波那契数列前 10 项:")
fib_seq <- sapply(0:9, fibonacci)
print(fib_seq)

# ==========================================
# 6. 闭包 (Closure)
# ==========================================
print("\n=== 闭包 ===")

# 创建计数器
create_counter <- function() {
  count <- 0
  return(function() {
    count <<- count + 1
    return(count)
  })
}

counter <- create_counter()
print(paste("计数器 1:", counter()))
print(paste("计数器 2:", counter()))
print(paste("计数器 3:", counter()))

# ==========================================
# 7. 函数作为参数
# ==========================================
print("\n=== 高阶函数 ===")

# 接受函数作为参数
apply_operation <- function(x, y, operation) {
  return(operation(x, y))
}

print(paste("5 + 3 =", apply_operation(5, 3, function(a, b) a + b)))
print(paste("5 * 3 =", apply_operation(5, 3, function(a, b) a * b)))

# ==========================================
# 8. 作用域
# ==========================================
print("\n=== 作用域 ===")

global_var <- "全局变量"

scope_demo <- function() {
  local_var <- "局部变量"
  print(paste("函数内访问:", global_var))
  print(paste("函数内访问:", local_var))
}
scope_demo()
# print(local_var)  # 这会报错，因为 local_var 是局部变量
