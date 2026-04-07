# ============================================
# R 数据类型演示
# ============================================

# 1. 数值型 (Numeric)
num <- 42.5
print(paste("Numeric:", num))
print(paste("Type:", typeof(num)))

# 2. 整数型 (Integer) - 使用 L 后缀
int <- 42L
print(paste("Integer:", int))
print(paste("Type:", typeof(int)))

# 3. 字符型 (Character)
char <- "Hello, R!"
print(paste("Character:", char))
print(paste("Type:", typeof(char)))

# 4. 逻辑型 (Logical/Boolean)
bool_true <- TRUE
bool_false <- FALSE
print(paste("Logical TRUE:", bool_true))
print(paste("Logical FALSE:", bool_false))
print(paste("Type:", typeof(bool_true)))

# 5. 复数型 (Complex)
complex_num <- 3 + 4i
print(paste("Complex:", complex_num))
print(paste("Type:", typeof(complex_num)))

# 6. 因子型 (Factor) - 用于分类数据
factor_var <- factor(c("Male", "Female", "Male", "Female", "Male"))
print("Factor:")
print(factor_var)
print(paste("Type:", typeof(factor_var)))

# 7. 空值 (NULL) 和 缺失值 (NA)
null_var <- NULL
na_var <- NA
print(paste("NULL:", is.null(null_var)))
print(paste("NA:", is.na(na_var)))

# 8. 日期型 (Date)
date_var <- Sys.Date()
print(paste("Date:", date_var))
print(paste("Type:", typeof(date_var)))

# 9. 时间型 (POSIXct)
time_var <- Sys.time()
print(paste("POSIXct:", time_var))
print(paste("Type:", typeof(time_var)))

# 类型转换示例
print("--- Type Conversion ---")
num_str <- "123.45"
num_converted <- as.numeric(num_str)
print(paste("String to Numeric:", num_converted))

int_str <- "100"
int_converted <- as.integer(int_str)
print(paste("String to Integer:", int_converted))

num_to_char <- as.character(42)
print(paste("Numeric to String:", num_to_char))
