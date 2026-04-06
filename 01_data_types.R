# ============================================
# R 数据类型演示
# ============================================

# 1. 数值型 (Numeric)
num <- 42.5
print(paste("数值型:", num))
print(paste("类型:", typeof(num)))

# 2. 整数型 (Integer) - 使用 L 后缀
int <- 42L
print(paste("整数型:", int))
print(paste("类型:", typeof(int)))

# 3. 字符型 (Character)
char <- "Hello, R!"
print(paste("字符型:", char))
print(paste("类型:", typeof(char)))

# 4. 逻辑型 (Logical/Boolean)
bool_true <- TRUE
bool_false <- FALSE
print(paste("逻辑型 TRUE:", bool_true))
print(paste("逻辑型 FALSE:", bool_false))
print(paste("类型:", typeof(bool_true)))

# 5. 复数型 (Complex)
complex_num <- 3 + 4i
print(paste("复数型:", complex_num))
print(paste("类型:", typeof(complex_num)))

# 6. 因子型 (Factor) - 用于分类数据
factor_var <- factor(c("男", "女", "男", "女", "男"))
print("因子型:")
print(factor_var)
print(paste("类型:", typeof(factor_var)))

# 7. 空值 (NULL) 和 缺失值 (NA)
null_var <- NULL
na_var <- NA
print(paste("NULL:", is.null(null_var)))
print(paste("NA:", is.na(na_var)))

# 8. 日期型 (Date)
date_var <- Sys.Date()
print(paste("日期型:", date_var))
print(paste("类型:", typeof(date_var)))

# 9. 时间型 (POSIXct)
time_var <- Sys.time()
print(paste("时间型:", time_var))
print(paste("类型:", typeof(time_var)))

# 类型转换示例
print("--- 类型转换 ---")
num_str <- "123.45"
num_converted <- as.numeric(num_str)
print(paste("字符串转数值:", num_converted))

int_str <- "100"
int_converted <- as.integer(int_str)
print(paste("字符串转整数:", int_converted))

num_to_char <- as.character(42)
print(paste("数值转字符串:", num_to_char))
