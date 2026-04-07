# ============================================
# R 列表和数据框演示 (类似字典/结构体)
# ============================================

# ==========================================
# 1. 列表 (List) - R 中的"字典"
# ==========================================
print("=== List ===")

# 创建列表
my_list <- list(
  name = "Zhang San",
  age = 25,
  height = 175.5,
  student = TRUE,
  hobbies = c("Reading", "Swimming", "Coding"),
  address = list(
    city = "Beijing",
    district = "Chaoyang"
  )
)

print("List Contents:")
print(my_list)

# 访问列表元素
print(paste("Name:", my_list$name))
print(paste("Age:", my_list[["age"]]))
print(paste("Third Hobby:", my_list$hobbies[3]))
print(paste("City:", my_list$address$city))

# 修改列表元素
my_list$age <- 26
print(paste("Age After Modification:", my_list$age))

# 添加新元素
my_list$email <- "zhangsan @example.com"
print("After Adding Email:")
print(names(my_list))

# 删除元素
my_list$student <- NULL
print("After Deleting Student:")
print(names(my_list))

# 列表长度
print(paste("List Length:", length(my_list)))

# ==========================================
# 2. 数据框 (Data Frame) - 表格数据
# ==========================================
print("\n=== Data Frame ===")

# 创建数据框
df <- data.frame(
  id = 1:5,
  name = c("Zhang San", "Li Si", "Wang Wu", "Zhao Liu", "Qian Qi"),
  age = c(25, 30, 28, 35, 22),
  salary = c(8000, 12000, 10000, 15000, 7000),
  department = c("Tech", "Marketing", "Tech", "HR", "Marketing"),
  stringsAsFactors = FALSE
)

print("Employee Data Frame:")
print(df)

# 查看数据结构
print("Structure Info:")
str(df)

# 查看前几行
print("First 3 Rows:")
print(head(df, 3))

# 查看列名
print("Column Names:")
print(names(df))

# 访问列
print("Name Column:")
print(df$name)

print("Access Age Column with $:")
print(df$age)

# 访问行
print("Row 3:")
print(df[3, ])

# 访问特定单元格
print(paste("Row 2, Col 3:", df[2, 3]))

# 条件筛选
print("Employees Older Than 25:")
print(df[df$age > 25, ])

print("Tech Department Employees:")
print(df[df$department == "Tech", ])

# 添加新列
df$bonus <- df$salary * 0.1
print("After Adding Bonus Column:")
print(df)

# 排序
print("Sorted by Salary:")
print(df[order(df$salary, decreasing = TRUE), ])

# 数据框统计
print(paste("Average Salary:", mean(df$salary)))
print(paste("Max Salary:", max(df$salary)))
print("Department Statistics:")
print(table(df$department))

# ==========================================
# 3. 命名列表 (Named List) - 类似字典
# ==========================================
print("\n=== Named List (Dictionary) ===")

# 创建命名列表作为字典使用
student_dict <- list(
  "001" = list(name = "Zhang San", grade = 90),
  "002" = list(name = "Li Si", grade = 85),
  "003" = list(name = "Wang Wu", grade = 95)
)

print("Student Dictionary:")
print(student_dict)

print(paste("Student 001 Name:", student_dict[["001"]]$name))
print(paste("Student 002 Grade:", student_dict[["002"]]$grade))
