# ============================================
# R 列表和数据框演示 (类似字典/结构体)
# ============================================

# ==========================================
# 1. 列表 (List) - R 中的"字典"
# ==========================================
print("=== 列表 ===")

# 创建列表
my_list <- list(
  name = "张三",
  age = 25,
  height = 175.5,
  student = TRUE,
  hobbies = c("读书", "游泳", "编程"),
  address = list(
    city = "北京",
    district = "朝阳区"
  )
)

print("列表内容:")
print(my_list)

# 访问列表元素
print(paste("姓名:", my_list$name))
print(paste("年龄:", my_list[["age"]]))
print(paste("第三个爱好:", my_list$hobbies[3]))
print(paste("城市:", my_list$address$city))

# 修改列表元素
my_list$age <- 26
print(paste("修改后年龄:", my_list$age))

# 添加新元素
my_list$email <- "zhangsan @example.com"
print("添加 email 后:")
print(names(my_list))

# 删除元素
my_list$student <- NULL
print("删除 student 后:")
print(names(my_list))

# 列表长度
print(paste("列表长度:", length(my_list)))

# ==========================================
# 2. 数据框 (Data Frame) - 表格数据
# ==========================================
print("\n=== 数据框 ===")

# 创建数据框
df <- data.frame(
  id = 1:5,
  name = c("张三", "李四", "王五", "赵六", "钱七"),
  age = c(25, 30, 28, 35, 22),
  salary = c(8000, 12000, 10000, 15000, 7000),
  department = c("技术", "市场", "技术", "人事", "市场"),
  stringsAsFactors = FALSE
)

print("员工数据框:")
print(df)

# 查看数据结构
print("结构信息:")
str(df)

# 查看前几行
print("前 3 行:")
print(head(df, 3))

# 查看列名
print("列名:")
print(names(df))

# 访问列
print("姓名列:")
print(df$name)

print("使用 $ 访问年龄列:")
print(df$age)

# 访问行
print("第 3 行:")
print(df[3, ])

# 访问特定单元格
print(paste("第 2 行第 3 列:", df[2, 3]))

# 条件筛选
print("年龄大于 25 的员工:")
print(df[df$age > 25, ])

print("技术部员工:")
print(df[df$department == "技术", ])

# 添加新列
df$bonus <- df$salary * 0.1
print("添加奖金列后:")
print(df)

# 排序
print("按工资排序:")
print(df[order(df$salary, decreasing = TRUE), ])

# 数据框统计
print(paste("平均工资:", mean(df$salary)))
print(paste("最高工资:", max(df$salary)))
print("各部门统计:")
print(table(df$department))

# ==========================================
# 3. 命名列表 (Named List) - 类似字典
# ==========================================
print("\n=== 命名列表 (字典) ===")

# 创建命名列表作为字典使用
student_dict <- list(
  "001" = list(name = "张三", grade = 90),
  "002" = list(name = "李四", grade = 85),
  "003" = list(name = "王五", grade = 95)
)

print("学生字典:")
print(student_dict)

print(paste("001 号学生姓名:", student_dict[["001"]]$name))
print(paste("002 号学生成绩:", student_dict[["002"]]$grade))
