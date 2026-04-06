# ============================================
# R 流程控制演示 (条件和循环)
# ============================================

# ==========================================
# 1. 条件语句 (if-else)
# ==========================================
print("=== 条件语句 ===")

# 简单的 if 语句
score <- 85

if (score >= 60) {
  print("及格!")
}

# if-else 语句
score <- 45

if (score >= 60) {
  print("及格")
} else {
  print("不及格")
}

# if-else if-else 多条件
score <- 75

if (score >= 90) {
  grade <- "A"
  print("优秀")
} else if (score >= 80) {
  grade <- "B"
  print("良好")
} else if (score >= 70) {
  grade <- "C"
  print("中等")
} else if (score >= 60) {
  grade <- "D"
  print("及格")
} else {
  grade <- "F"
  print("不及格")
}
print(paste("成绩等级:", grade))

# 嵌套 if 语句
age <- 20
has_license <- TRUE

if (age >= 18) {
  if (has_license) {
    print("可以开车")
  } else {
    print("需要考驾照")
  }
} else {
  print("未成年")
}

# 向量化条件 (ifelse)
numbers <- 1:10
result <- ifelse(numbers %% 2 == 0, "偶数", "奇数")
print("数字奇偶性:")
print(data.frame(数字 = numbers, 类型 = result))

# ==========================================
# 2. for 循环
# ==========================================
print("\n=== for 循环 ===")

# 基本 for 循环
print("1 到 5:")
for (i in 1:5) {
  print(i)
}

# 遍历向量
fruits <- c("苹果", "香蕉", "橙子", "葡萄")
print("水果列表:")
for (fruit in fruits) {
  print(fruit)
}

# 带索引的 for 循环
print("带索引的水果列表:")
for (i in seq_along(fruits)) {
  print(paste(i, ": ", fruits[i], sep = ""))
}

# for 循环计算累加和
sum_val <- 0
for (i in 1:10) {
  sum_val <- sum_val + i
}
print(paste("1 到 10 的和:", sum_val))

# 嵌套 for 循环
print("乘法表 (部分):")
for (i in 1:5) {
  row <- c()
  for (j in 1:5) {
    row <- c(row, i * j)
  }
  print(paste(row, collapse = "\t"))
}

# ==========================================
# 3. while 循环
# ==========================================
print("\n=== while 循环 ===")

# 基本 while 循环
count <- 1
print("while 循环 1 到 5:")
while (count <= 5) {
  print(count)
  count <- count + 1
}

# while 循环计算阶乘
n <- 5
factorial_result <- 1
i <- 1
while (i <= n) {
  factorial_result <- factorial_result * i
  i <- i + 1
}
print(paste("5 的阶乘:", factorial_result))

# ==========================================
# 4. repeat 循环 (无限循环)
# ==========================================
print("\n=== repeat 循环 ===")

# repeat 配合 break 使用
count <- 1
print("repeat 循环 1 到 5:")
repeat {
  print(count)
  count <- count + 1
  if (count > 5) {
    break
  }
}

# ==========================================
# 5. 循环控制 (break 和 next)
# ==========================================
print("\n=== break 和 next ===")

# break - 跳出循环
print("遇到 3 就停止:")
for (i in 1:10) {
  if (i == 3) {
    break
  }
  print(i)
}

# next - 跳过当前迭代
print("跳过 3:")
for (i in 1:10) {
  if (i == 3) {
    next
  }
  print(i)
}

# 综合示例：找出 100 以内的所有素数
print("100 以内的素数:")
primes <- c()
for (num in 2:100) {
  is_prime <- TRUE
  for (i in 2:sqrt(num)) {
    if (num %% i == 0) {
      is_prime <- FALSE
      break
    }
  }
  if (is_prime) {
    primes <- c(primes, num)
  }
}
print(primes)
