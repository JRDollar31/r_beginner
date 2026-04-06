# ============================================
# R 面向对象 - S3 类系统演示
# ============================================
# R 主要有三种面向对象系统:
# 1. S3 - 最简单，最常用 (本文件演示)
# 2. S4 - 更正式，更严格
# 3. R6 - 类似其他语言的类，支持引用语义

# ==========================================
# 1. S3 类的基本概念
# ==========================================
print("=== S3 类的基本概念 ===")

# S3 类的核心：给对象添加 class 属性
# 然后为这个类定义 generic 函数 (泛型函数)

# 创建一个简单的对象并设置类
person <- list(
  name = "张三",
  age = 25,
  email = "zhangsan @example.com"
)
class(person) <- "person"

print("创建了一个 person 类的对象:")
print(person)
print(paste("对象的类:", class(person)))

# ==========================================
# 2. 定义泛型函数和方法
# ==========================================
print("\n=== 定义泛型函数和方法 ===")

# 定义一个泛型函数 (generic function)
print_info <- function(x) {
  UseMethod("print_info")
}

# 为 person 类定义方法
print_info.person <- function(x) {
  cat("=== 人员信息 ===\n")
  cat("姓名:", x$name, "\n")
  cat("年龄:", x$age, "\n")
  cat("邮箱:", x$email, "\n")
}

# 测试
print_info(person)

# ==========================================
# 3. 构造函数 (推荐做法)
# ==========================================
print("\n=== 构造函数 ===")

# 创建一个更完整的 person 构造函数
new_person <- function(name, age, email) {
  # 参数验证
  if (missing(name) || !is.character(name)) {
    stop("name 必须是字符型")
  }
  if (missing(age) || !is.numeric(age) || age < 0) {
    stop("age 必须是正数")
  }
  
  # 创建对象
  person_obj <- list(
    name = name,
    age = age,
    email = email
  )
  
  # 设置类
  class(person_obj) <- "person"
  
  return(person_obj)
}

# 使用构造函数创建对象
p1 <- new_person("李四", 30, "lisi @example.com")
p2 <- new_person("王五", 28, "wangwu @example.com")

print_info(p1)
print_info(p2)

# ==========================================
# 4. 为同一个泛型函数定义多个方法
# ==========================================
print("\n=== 多态性演示 ===")

# 为默认情况定义方法
print_info.default <- function(x) {
  cat("这是一个普通对象:\n")
  print(x)
}

# 测试默认方法
print_info(c(1, 2, 3))  # 会调用 print_info.default

# 为 data.frame 定义方法
print_info.data.frame <- function(x) {
  cat("=== 数据框信息 ===\n")
  cat("行数:", nrow(x), "\n")
  cat("列数:", ncol(x), "\n")
  cat("列名:", paste(names(x), collapse = ", "), "\n")
}

df <- data.frame(
  name = c("张三", "李四"),
  age = c(25, 30)
)
print_info(df)

# ==========================================
# 5. 定义更多方法 (summary, plot 等)
# ==========================================
print("\n=== 自定义 summary 方法 ===")

# summary 泛型函数
summary_person <- function(x) {
  UseMethod("summary_person")
}

# summary 方法
summary_person.person <- function(x) {
  cat("=== 人员摘要 ===\n")
  cat("姓名:", x$name, "\n")
  cat("年龄:", x$age, "岁\n")
  
  # 年龄分类
  if (x$age < 18) {
    cat("类别：未成年\n")
  } else if (x$age < 60) {
    cat("类别：成年人\n")
  } else {
    cat("类别：老年人\n")
  }
}

summary_person(p1)

# ==========================================
# 6. 运算符重载
# ==========================================
print("\n=== 运算符重载 ===")

# 重载 [ 运算符来获取属性
`[.person` <- function(x, key) {
  return(x[[key]])
}

print(paste("p1 的姓名:", p1["name"]))
print(paste("p1 的年龄:", p1["age"]))

# ==========================================
# 7. 继承
# ==========================================
print("\n=== 继承演示 ===")

# 创建学生类 (继承自 person)
new_student <- function(name, age, email, student_id, major) {
  # 先创建 person 对象
  student <- new_person(name, age, email)
  
  # 添加学生特有属性
  student$student_id <- student_id
  student$major <- major
  
  # 设置继承 (student 继承自 person)
  class(student) <- c("student", "person")
  
  return(student)
}

# 创建学生对象
s1 <- new_student("赵六", 20, "zhaoliu @university.edu", "2024001", "计算机科学")

print_info(s1)  # 会调用 print_info.student (如果存在) 或 print_info.person

# 为学生类定义特有的方法
print_info.student <- function(x) {
  cat("=== 学生信息 ===\n")
  cat("姓名:", x$name, "\n")
  cat("学号:", x$student_id, "\n")
  cat("专业:", x$major, "\n")
  cat("年龄:", x$age, "\n")
}

print_info(s1)  # 现在会调用 print_info.student

# ==========================================
# 8. 完整的实际例子：矩形类
# ==========================================
print("\n=== 完整例子：矩形类 ===")

# 构造函数
new_rectangle <- function(width, height, color = "white") {
  rect <- list(
    width = width,
    height = height,
    color = color
  )
  class(rect) <- "rectangle"
  return(rect)
}

# 计算面积
area <- function(x) {
  UseMethod("area")
}

area.rectangle <- function(x) {
  return(x$width * x$height)
}

# 计算周长
perimeter <- function(x) {
  UseMethod("perimeter")
}

perimeter.rectangle <- function(x) {
  return(2 * (x$width + x$height))
}

# 缩放
scale_rect <- function(x, factor) {
  UseMethod("scale_rect")
}

scale_rect.rectangle <- function(x, factor) {
  x$width <- x$width * factor
  x$height <- x$height * factor
  return(x)
}

# 打印方法
print.rectangle <- function(x) {
  cat("矩形 (", x$width, "x", x$height, ", 颜色:", x$color, ")\n", sep = "")
}

# 使用矩形类
r1 <- new_rectangle(5, 3, "red")
print(r1)
print(paste("面积:", area(r1)))
print(paste("周长:", perimeter(r1)))

r2 <- scale_rect(r1, 2)
print(r2)
print(paste("缩放后面积:", area(r2)))

# ==========================================
# 9. 查看类和方法信息
# ==========================================
print("\n=== 查看类和方法信息 ===")

# 查看对象的类
print(paste("p1 的类:", class(p1)))

# 查看某个泛型函数的所有方法
print("print_info 的所有方法:")
print(methods("print_info"))

# 查看对象的结构
str(p1)

# ==========================================
# 10. S3 类的优缺点
# ==========================================
print("\n=== S3 类的总结 ===")
cat("
S3 类的优点:
- 简单易用，不需要正式的类定义
- 灵活，可以随时添加新类和新方法
- R 中最常用的面向对象系统

S3 类的缺点:
- 没有正式的类定义，容易出错
- 没有访问控制 (所有属性都是公开的)
- 方法分派只在第一个参数上

适用场景:
- 快速原型开发
- 简单的数据结构封装
- 为现有泛型函数 (print, summary, plot) 添加方法
")
