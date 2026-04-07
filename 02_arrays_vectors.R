# ============================================
# R 数组和向量演示
# ============================================

# ==========================================
# 1. 向量 (Vector) - R 中最基本的数据结构
# ==========================================
print("=== Vectors ===")

# 创建数值向量
vec_num <- c(1, 2, 3, 4, 5)
print(paste("Numeric Vector:", paste(vec_num, collapse = ", ")))

# 创建字符向量
vec_char <- c("Apple", "Banana", "Orange")
print(paste("Character Vector:", paste(vec_char, collapse = ", ")))

# 创建逻辑向量
vec_logical <- c(TRUE, FALSE, TRUE, FALSE)
print(paste("Logical Vector:", paste(vec_logical, collapse = ", ")))

# 使用序列创建向量
vec_seq <- 1:10
print(paste("Sequence Vector:", paste(vec_seq, collapse = ", ")))

# 使用 seq() 函数
vec_seq2 <- seq(0, 100, by = 10)
print(paste("seq Vector:", paste(vec_seq2, collapse = ", ")))

# 使用 rep() 重复元素
vec_rep <- rep(1:3, times = 3)
print(paste("rep Vector:", paste(vec_rep, collapse = ", ")))

# 向量访问
print(paste("First Element:", vec_num[1]))
print(paste("First Three Elements:", paste(vec_num[1:3], collapse = ", ")))
print(paste("Last Element:", vec_num[length(vec_num)]))

# 向量运算
vec_a <- c(1, 2, 3)
vec_b <- c(4, 5, 6)
print(paste("Vector Addition:", paste(vec_a + vec_b, collapse = ", ")))
print(paste("Vector Multiplication:", paste(vec_a * vec_b, collapse = ", ")))

# 向量统计函数
print(paste("Sum:", sum(vec_num)))
print(paste("Mean:", mean(vec_num)))
print(paste("Max:", max(vec_num)))
print(paste("Min:", min(vec_num)))
print(paste("Standard Deviation:", sd(vec_num)))

# ==========================================
# 2. 矩阵 (Matrix) - 二维数组
# ==========================================
print("\n=== Matrix ===")

# 创建矩阵
mat <- matrix(1:12, nrow = 3, ncol = 4)
print("3x4 Matrix:")
print(mat)

# 按行填充
mat_byrow <- matrix(1:12, nrow = 3, byrow = TRUE)
print("Row-filled Matrix:")
print(mat_byrow)

# 矩阵访问
print(paste("Element at row 2, col 3:", mat[2, 3]))
print(paste("Row 2:", paste(mat[2, ], collapse = ", ")))
print(paste("Col 3:", paste(mat[, 3], collapse = ", ")))

# 矩阵运算
mat_a <- matrix(1:4, nrow = 2)
mat_b <- matrix(5:8, nrow = 2)
print("Matrix Addition:")
print(mat_a + mat_b)

print("Matrix Multiplication:")
print(mat_a %*% t(mat_b))

# ==========================================
# 3. 数组 (Array) - 多维数组
# ==========================================
print("\n=== Array ===")

# 创建三维数组
arr <- array(1:24, dim = c(3, 4, 2))
print("3x4x2 Array:")
print(arr)

# 访问数组元素
print(paste("Element at [2,3,1]:", arr[2, 3, 1]))
print("Second Matrix:")
print(arr[, , 2])

# 给维度命名
dimnames(arr) <- list(
  c("Row 1", "Row 2", "Row 3"),
  c("Col 1", "Col 2", "Col 3", "Col 4"),
  c("Matrix 1", "Matrix 2")
)
print("Array with Dimension Names:")
print(arr)
