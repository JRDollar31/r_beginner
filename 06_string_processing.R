# ============================================
# R 字符串处理演示
# ============================================

# ==========================================
# 1. 字符串创建和基本操作
# ==========================================
print("=== Basic String Operations ===")

# 创建字符串
str1 <- "Hello"
str2 <- "World"
str3 <- 'R Language'

print(paste(str1, str2))  # 默认空格分隔
print(paste(str1, str2, sep = "-"))  # 自定义分隔符
print(paste0(str1, str2))  # 无分隔符连接

# 字符串连接
str_concat <- paste("Hello", "World", sep = " ")
print(paste("Concatenated:", str_concat))

# ==========================================
# 2. 字符串长度和大小写
# ==========================================
print("\n=== Length and Case ===")

text <- "Hello World"
print(paste("Original:", text))
print(paste("Length:", nchar(text)))
print(paste("Uppercase:", toupper(text)))
print(paste("Lowercase:", tolower(text)))

# ==========================================
# 3. 字符串截取
# ==========================================
print("\n=== String Subsetting ===")

text <- "Hello, R Language!"
print(paste("Original:", text))
print(paste("First 5 chars:", substr(text, 1, 5)))
print(paste("From char 8:", substr(text, 8, nchar(text))))

# 使用 substring
print(paste("substring:", substring(text, 1, 5)))

# ==========================================
# 4. 字符串查找和匹配
# ==========================================
print("\n=== String Searching ===")

text <- "R is a programming language for statistical computing"

# 检查是否包含某字符串
print(paste("Contains 'R':", grepl("R", text)))
print(paste("Contains 'Python':", grepl("Python", text)))

# 查找位置
print(paste("Position of 'language':", regexpr("language", text)))

# 查找所有匹配
matches <- gregexpr("a", text)
print(paste("Count of 'a':", length(matches[[1]])))

# ==========================================
# 5. 字符串替换
# ==========================================
print("\n=== String Replacement ===")

text <- "Hello World"

# 替换第一个匹配
print(paste("Replace first:", sub("o", "0", text)))

# 替换所有匹配
print(paste("Replace all:", gsub("o", "0", text)))

# 替换多个
text2 <- "cat dog cat bird cat"
print(paste("Original:", text2))
print(paste("After replacement:", gsub("cat", "fish", text2)))

# ==========================================
# 6. 字符串分割
# ==========================================
print("\n=== String Splitting ===")

# 按空格分割
sentence <- "R is awesome"
words <- strsplit(sentence, " ")[[1]]
print("Split Result:")
print(words)

# 按逗号分割
csv_str <- "apple,banana,orange,grape"
fruits <- strsplit(csv_str, ",")[[1]]
print("Fruit List:")
print(fruits)

# ==========================================
# 7. 去除空白
# ==========================================
print("\n=== Trimming Whitespace ===")

text <- "  Hello World  "
print(paste("Original: '", text, "'", sep = ""))
print(paste("Trimmed:", trimws(text)))
print(paste("Trim Left:", trimws(text, "left")))
print(paste("Trim Right:", trimws(text, "right")))

# ==========================================
# 8. 格式化字符串
# ==========================================
print("\n=== String Formatting ===")

# sprintf 格式化
name <- "Zhang San"
age <- 25
salary <- 8500.50

formatted <- sprintf("Name: %s, Age: %d, Salary: %.2f", name, age, salary)
print(formatted)

# 数字格式化
print(sprintf("Pi = %.4f", pi))
print(sprintf("Number: %05d", 42))  # 补零

# ==========================================
# 9. 正则表达式
# ==========================================
print("\n=== Regular Expressions ===")

text <- "Email: test @example.com, Phone: 123-456-7890"

# 提取邮箱
email_pattern <- "[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,}"
email_match <- regmatches(text, regexpr(email_pattern, text))
print(paste("Extracted Email:", email_match))

# 提取电话号码
phone_pattern <- "\\d{3}-\\d{3}-\\d{4}"
phone_match <- regmatches(text, regexpr(phone_pattern, text))
print(paste("Extracted Phone:", phone_match))

# 验证邮箱格式
validate_email <- function(email) {
  pattern <- "^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,}$"
  return(grepl(pattern, email))
}
print(paste("test @example.com Valid:", validate_email("test @example.com")))
print(paste("invalid Valid:", validate_email("invalid")))

# ==========================================
# 10. 实用字符串函数
# ==========================================
print("\n=== Utility Functions ===")

# 重复字符串
print(paste("Repeat 3 times:", strrep("Ha", 3)))

# 反转字符串
reverse_string <- function(s) {
  chars <- strsplit(s, "")[[1]]
  return(paste(rev(chars), collapse = ""))
}
print(paste("Reversed:", reverse_string("Hello")))

# 统计字符出现次数
count_char <- function(text, char) {
  return(length(gregexpr(char, text)[[1]]))
}
print(paste("Count of 'l':", count_char("Hello World", "l")))

# 首字母大写
capitalize <- function(s) {
  return(paste0(toupper(substr(s, 1, 1)), substr(s, 2, nchar(s))))
}
print(paste("Capitalized:", capitalize("hello")))
