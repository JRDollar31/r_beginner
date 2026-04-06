# ============================================
# R 数组和向量演示
# ============================================

# ==========================================
# 1. 向量 (Vector) - R 中最基本的数据结构
# ==========================================
print("=== 向量 ===")

# 创建数值向量
vec_num <- c(1, 2, 3, 4, 5)
print(paste("数值向量:", paste(vec_num, collapse = ", ")))

# 创建字符向量
vec_char <- c("苹果", "香蕉", "橙子")
print(paste("字符向量:", paste(vec_char, collapse = ", ")))

# 创建逻辑向量
vec_logical <- c(TRUE, FALSE, TRUE, FALSE)
print(paste("逻辑向量:", paste(vec_logical, collapse = ", ")))

# 使用序列创建向量
vec_seq <- 1:10
print(paste("序列向量:", paste(vec_seq, collapse = ", ")))

# 使用 seq() 函数
vec_seq2 <- seq(0, 100, by = 10)
print(paste("seq 向量:", paste(vec_seq2, collapse = ", ")))

# 使用 rep() 重复元素
vec_rep <- rep(1:3, times = 3)
print(paste("rep 向量:", paste(vec_rep, collapse = ", ")))

# 向量访问
print(paste("第一个元素:", vec_num[1]))
print(paste("前三个元素:", paste(vec_num[1:3], collapse = ", ")))
print(paste("最后一个元素:", vec_num[length(vec_num)]))

# 向量运算
vec_a <- c(1, 2, 3)
vec_b <- c(4, 5, 6)
print(paste("向量相加:", paste(vec_a + vec_b, collapse = ", ")))
print(paste("向量相乘:", paste(vec_a * vec_b, collapse = ", ")))

# 向量统计函数
print(paste("总和:", sum(vec_num)))
print(paste("平均值:", mean(vec_num)))
print(paste("最大值:", max(vec_num)))
print(paste("最小值:", min(vec_num)))
print(paste("标准差:", sd(vec_num)))

# ==========================================
# 2. 矩阵 (Matrix) - 二维数组
# ==========================================
print("\n=== 矩阵 ===")

# 创建矩阵
mat <- matrix(1:12, nrow = 3, ncol = 4)
print("3x4 矩阵:")
print(mat)

# 按行填充
mat_byrow <- matrix(1:12, nrow = 3, byrow = TRUE)
print("按行填充的矩阵:")
print(mat_byrow)

# 矩阵访问
print(paste("第 2 行第 3 列元素:", mat[2, 3]))
print(paste("第 2 行:", paste(mat[2, ], collapse = ", ")))
print(paste("第 3 列:", paste(mat[, 3], collapse = ", ")))

# 矩阵运算
mat_a <- matrix(1:4, nrow = 2)
mat_b <- matrix(5:8, nrow = 2)
print("矩阵相加:")
print(mat_a + mat_b)

print("矩阵乘法:")
print(mat_a %*% t(mat_b))

# ==========================================
# 3. 数组 (Array) - 多维数组
# ==========================================
print("\n=== 数组 ===")

# 创建三维数组
arr <- array(1:24, dim = c(3, 4, 2))
print("3x4x2 数组:")
print(arr)

# 访问数组元素
print(paste("第 1 个矩阵的第 2 行第 3 列:", arr[2, 3, 1]))
print("第 2 个矩阵:")
print(arr[, , 2])

# 给维度命名
dimnames(arr) <- list(
  c("行 1", "行 2", "行 3"),
  c("列 1", "列 2", "列 3", "列 4"),
  c("矩阵 1", "矩阵 2")
)
print("带维度名称的数组:")
print(arr)
