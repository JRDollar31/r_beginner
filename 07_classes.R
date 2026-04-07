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
print("=== S3 Class Basics ===")

# S3 类的核心：给对象添加 class 属性
# 然后为这个类定义 generic 函数 (泛型函数)

# 创建一个简单的对象并设置类
person <- list(
  name = "Zhang San",
  age = 25,
  email = "zhangsan @example.com"
)
class(person) <- "Person"

print("Created a Person class object:")
print(person)
print(paste("Object Class:", class(person)))

# ==========================================
# 2. 定义泛型函数和方法
# ==========================================
print("\n=== Defining Generic Functions and Methods ===")

# 定义一个泛型函数 (generic function)
print_info <- function(x) {
  UseMethod("print_info")
}

# 为 person 类定义方法
print_info.Person <- function(x) {
  cat("=== Person Info ===\n")
  cat("Name:", x$name, "\n")
  cat("Age:", x$age, "\n")
  cat("Email:", x$email, "\n")
}

# 测试
print_info(person)

# ==========================================
# 3. 构造函数 (推荐做法)
# ==========================================
print("\n=== Constructor Function ===")

# 创建一个更完整的 person 构造函数
new_person <- function(name, age, email) {
  # 参数验证
  if (missing(name) || !is.character(name)) {
    stop("name must be a character")
  }
  if (missing(age) || !is.numeric(age) || age < 0) {
    stop("age must be a positive number")
  }

  # 创建对象
  person_obj <- list(
    name = name,
    age = age,
    email = email
  )

  # 设置类
  class(person_obj) <- "Person"

  return(person_obj)
}

# 使用构造函数创建对象
p1 <- new_person("Li Si", 30, "lisi @example.com")
p2 <- new_person("Wang Wu", 28, "wangwu @example.com")

print_info(p1)
print_info(p2)

# ==========================================
# 4. 为同一个泛型函数定义多个方法
# ==========================================
print("\n=== Polymorphism Demo ===")

# 为默认情况定义方法
print_info.default <- function(x) {
  cat("This is a regular object:\n")
  print.default(x)
}

# 测试默认方法
print_info(c(1, 2, 3))  # 会调用 print_info.default

# 为 data.frame 定义方法
print_info.data.frame <- function(x) {
  cat("=== Data Frame Info ===\n")
  cat("Rows:", nrow(x), "\n")
  cat("Cols:", ncol(x), "\n")
  cat("Columns:", paste(names(x), collapse = ", "), "\n")
}

df <- data.frame(
  name = c("Zhang San", "Li Si"),
  age = c(25, 30)
)
print_info(df)

# ==========================================
# 5. 定义更多方法 (summary, plot 等)
# ==========================================
print("\n=== Custom summary Method ===")

# summary 泛型函数
summary_person <- function(x) {
  UseMethod("summary_person")
}

# summary 方法
summary_person.Person <- function(x) {
  cat("=== Person Summary ===\n")
  cat("Name:", x$name, "\n")
  cat("Age:", x$age, "years\n")

  # 年龄分类
  if (x$age < 18) {
    cat("Category: Minor\n")
  } else if (x$age < 60) {
    cat("Category: Adult\n")
  } else {
    cat("Category: Senior\n")
  }
}

summary_person(p1)

# ==========================================
# 6. 运算符重载
# ==========================================
print("\n=== Operator Overloading ===")

# 重载 [ 运算符来获取属性
`[.Person` <- function(x, key) {
  return(x[[key]])
}

print(paste("p1 Name:", p1["name"]))
print(paste("p1 Age:", p1["age"]))

# ==========================================
# 7. 继承
# ==========================================
print("\n=== Inheritance Demo ===")

# 创建学生类 (继承自 person)
new_student <- function(name, age, email, student_id, major) {
  # 先创建 person 对象
  student <- new_person(name, age, email)
  
  # 添加学生特有属性
  student$student_id <- student_id
  student$major <- major
  
  # 设置继承 (student 继承自 Person)
  class(student) <- c("student", "Person")
  
  return(student)
}

# 创建学生对象
s1 <- new_student("Zhao Liu", 20, "zhaoliu @university.edu", "2024001", "Computer Science")

print_info(s1)  # 会调用 print_info.student (如果存在) 或 print_info.person

# 为学生类定义特有的方法
print_info.student <- function(x) {
  cat("=== Student Info ===\n")
  cat("Name:", x$name, "\n")
  cat("Student ID:", x$student_id, "\n")
  cat("Major:", x$major, "\n")
  cat("Age:", x$age, "\n")
}

print_info(s1)  # 现在会调用 print_info.student

# ==========================================
# 8. 完整的实际例子：矩形类
# ==========================================
print("\n=== Complete Example: Rectangle Class ===")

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
  cat("Rectangle(", x$width, "x", x$height, ", Color:", x$color, ")\n", sep = "")
}

# 使用矩形类
r1 <- new_rectangle(5, 3, "red")
print(r1)
print(paste("Area:", area(r1)))
print(paste("Perimeter:", perimeter(r1)))

r2 <- scale_rect(r1, 2)
print(r2)
print(paste("Area After Scaling:", area(r2)))

# ==========================================
# 9. 查看类和方法信息
# ==========================================
print("\n=== Viewing Class and Method Info ===")

# 查看对象的类
print(paste("p1 Class:", class(p1)))

# 查看某个泛型函数的所有方法
print("All methods for print_info:")
print(methods("print_info"))

# 查看对象的结构
str(p1)

# ==========================================
# 10. S3 类的优缺点
# ==========================================
print("\n=== S3 Class Summary ===")
cat("
S3 Class Advantages:
- Simple and easy to use, no formal class definition required
- Flexible, can add new classes and methods at any time
- The most commonly used object-oriented system in R

S3 Class Disadvantages:
- No formal class definition, error-prone
- No access control (all attributes are public)
- Method dispatch only on the first argument

Applicable Scenarios:
- Rapid prototype development
- Simple data structure encapsulation
- Adding methods to existing generic functions (print, summary, plot)
")
