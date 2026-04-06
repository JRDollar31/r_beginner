# ============================================
# R 字符串处理演示
# ============================================

# ==========================================
# 1. 字符串创建和基本操作
# ==========================================
print("=== 字符串基本操作 ===")

# 创建字符串
str1 <- "Hello"
str2 <- "World"
str3 <- 'R 语言'

print(paste(str1, str2))  # 默认空格分隔
print(paste(str1, str2, sep = "-"))  # 自定义分隔符
print(paste0(str1, str2))  # 无分隔符连接

# 字符串连接
str_concat <- paste("Hello", "World", sep = " ")
print(paste("连接结果:", str_concat))

# ==========================================
# 2. 字符串长度和大小写
# ==========================================
print("\n=== 长度和大小写 ===")

text <- "Hello World"
print(paste("原字符串:", text))
print(paste("长度:", nchar(text)))
print(paste("转大写:", toupper(text)))
print(paste("转小写:", tolower(text)))

# ==========================================
# 3. 字符串截取
# ==========================================
print("\n=== 字符串截取 ===")

text <- "Hello, R Language!"
print(paste("原字符串:", text))
print(paste("前 5 个字符:", substr(text, 1, 5)))
print(paste("第 8 个字符开始:", substr(text, 8, nchar(text))))

# 使用 substring
print(paste("substring:", substring(text, 1, 5)))

# ==========================================
# 4. 字符串查找和匹配
# ==========================================
print("\n=== 字符串查找 ===")

text <- "R is a programming language for statistical computing"

# 检查是否包含某字符串
print(paste("包含 'R':", grepl("R", text)))
print(paste("包含 'Python':", grepl("Python", text)))

# 查找位置
print(paste("'language' 的位置:", regexpr("language", text)))

# 查找所有匹配
matches <- gregexpr("a", text)
print(paste("'a' 出现次数:", length(matches[[1]])))

# ==========================================
# 5. 字符串替换
# ==========================================
print("\n=== 字符串替换 ===")

text <- "Hello World"

# 替换第一个匹配
print(paste("替换第一个:", sub("o", "0", text)))

# 替换所有匹配
print(paste("替换所有:", gsub("o", "0", text)))

# 替换多个
text2 <- "cat dog cat bird cat"
print(paste("原句:", text2))
print(paste("替换后:", gsub("cat", "fish", text2)))

# ==========================================
# 6. 字符串分割
# ==========================================
print("\n=== 字符串分割 ===")

# 按空格分割
sentence <- "R is awesome"
words <- strsplit(sentence, " ")[[1]]
print("分割结果:")
print(words)

# 按逗号分割
csv_str <- "apple,banana,orange,grape"
fruits <- strsplit(csv_str, ",")[[1]]
print("水果列表:")
print(fruits)

# ==========================================
# 7. 去除空白
# ==========================================
print("\n=== 去除空白 ===")

text <- "  Hello World  "
print(paste("原字符串: '", text, "'", sep = ""))
print(paste("去除两端:", trimws(text)))
print(paste("去除左边:", trimws(text, "left")))
print(paste("去除右边:", trimws(text, "right")))

# ==========================================
# 8. 格式化字符串
# ==========================================
print("\n=== 格式化字符串 ===")

# sprintf 格式化
name <- "张三"
age <- 25
salary <- 8500.50

formatted <- sprintf("姓名：%s, 年龄：%d, 工资：%.2f", name, age, salary)
print(formatted)

# 数字格式化
print(sprintf("π = %.4f", pi))
print(sprintf("数字：%05d", 42))  # 补零

# ==========================================
# 9. 正则表达式
# ==========================================
print("\n=== 正则表达式 ===")

text <- "邮箱：test @example.com, 电话：123-456-7890"

# 提取邮箱
email_pattern <- "[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,}"
email_match <- regmatches(text, regexpr(email_pattern, text))
print(paste("提取邮箱:", email_match))

# 提取电话号码
phone_pattern <- "\\d{3}-\\d{3}-\\d{4}"
phone_match <- regmatches(text, regexpr(phone_pattern, text))
print(paste("提取电话:", phone_match))

# 验证邮箱格式
validate_email <- function(email) {
  pattern <- "^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,}$"
  return(grepl(pattern, email))
}
print(paste("test @example.com 有效:", validate_email("test @example.com")))
print(paste("invalid 无效:", validate_email("invalid")))

# ==========================================
# 10. 实用字符串函数
# ==========================================
print("\n=== 实用函数 ===")

# 重复字符串
print(paste("重复 3 次:", strrep("Ha", 3)))

# 反转字符串
reverse_string <- function(s) {
  chars <- strsplit(s, "")[[1]]
  return(paste(rev(chars), collapse = ""))
}
print(paste("反转:", reverse_string("Hello")))

# 统计字符出现次数
count_char <- function(text, char) {
  return(length(gregexpr(char, text)[[1]]))
}
print(paste("'l' 出现次数:", count_char("Hello World", "l")))

# 首字母大写
capitalize <- function(s) {
  return(paste0(toupper(substr(s, 1, 1)), substr(s, 2, nchar(s))))
}
print(paste("首字母大写:", capitalize("hello")))
