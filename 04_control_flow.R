# ============================================
# R 流程控制演示 (条件和循环)
# ============================================

# ==========================================
# 1. 条件语句 (if-else)
# ==========================================
print("=== Conditional Statements ===")

# 简单的 if 语句
score <- 85

if (score >= 60) {
  print("Pass!")
}

# if-else 语句
score <- 45

if (score >= 60) {
  print("Pass")
} else {
  print("Fail")
}

# if-else if-else 多条件
score <- 75

if (score >= 90) {
  grade <- "A"
  print("Excellent")
} else if (score >= 80) {
  grade <- "B"
  print("Good")
} else if (score >= 70) {
  grade <- "C"
  print("Average")
} else if (score >= 60) {
  grade <- "D"
  print("Pass")
} else {
  grade <- "F"
  print("Fail")
}
print(paste("Grade:", grade))

# 嵌套 if 语句
age <- 20
has_license <- TRUE

if (age >= 18) {
  if (has_license) {
    print("Can drive")
  } else {
    print("Need driver's license")
  }
} else {
  print("Minor")
}

# 向量化条件 (ifelse)
numbers <- 1:10
result <- ifelse(numbers %% 2 == 0, "Even", "Odd")
print("Number Parity:")
print(data.frame(Number = numbers, Type = result))

# ==========================================
# 2. for 循环
# ==========================================
print("\n=== for Loop ===")

# 基本 for 循环
print("1 to 5:")
for (i in 1:5) {
  print(i)
}

# 遍历向量
fruits <- c("Apple", "Banana", "Orange", "Grape")
print("Fruit List:")
for (fruit in fruits) {
  print(fruit)
}

# 带索引的 for 循环
print("Fruit List with Index:")
for (i in seq_along(fruits)) {
  print(paste(i, ": ", fruits[i], sep = ""))
}

# for 循环计算累加和
sum_val <- 0
for (i in 1:10) {
  sum_val <- sum_val + i
}
print(paste("Sum of 1 to 10:", sum_val))

# 嵌套 for 循环
print("Multiplication Table (Partial):")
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
print("\n=== while Loop ===")

# 基本 while 循环
count <- 1
print("while loop 1 to 5:")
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
print(paste("5!:", factorial_result))

# ==========================================
# 4. repeat 循环 (无限循环)
# ==========================================
print("\n=== repeat Loop ===")

# repeat 配合 break 使用
count <- 1
print("repeat loop 1 to 5:")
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
print("\n=== break and next ===")

# break - 跳出循环
print("Stop at 3:")
for (i in 1:10) {
  if (i == 3) {
    break
  }
  print(i)
}

# next - 跳过当前迭代
print("Skip 3:")
for (i in 1:10) {
  if (i == 3) {
    next
  }
  print(i)
}

# 综合示例：找出 100 以内的所有素数
print("Prime Numbers up to 100:")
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
