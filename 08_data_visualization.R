# ============================================
# R 数据可视化 - 各种图表演示
# ============================================
# R 是数据分析和可视化的强大工具
# 本文件演示常用的图表类型 (使用基础 graphics)

# ==========================================
# 1. 准备数据
# ==========================================
print("=== 准备示例数据 ===")

# 设置随机种子，保证每次运行结果一致
set.seed(123)

# 创建一些示例数据
# 学生成绩数据
students <- data.frame(
  name = paste0("学生", 1:10),
  math = sample(60:100, 10, replace = TRUE),
  english = sample(60:100, 10, replace = TRUE),
  science = sample(60:100, 10, replace = TRUE)
)

print("学生成绩数据:")
print(students)

# 销售数据
sales_data <- data.frame(
  month = c("1 月", "2 月", "3 月", "4 月", "5 月", "6 月"),
  sales = c(120, 150, 180, 140, 200, 220),
  profit = c(30, 45, 55, 40, 65, 75)
)

print("销售数据:")
print(sales_data)

# 正态分布数据
normal_data <- rnorm(1000, mean = 50, sd = 10)

# ==========================================
# 2. 条形图 (Bar Plot)
# ==========================================
print("\n=== 条形图 ===")

# 简单条形图
barplot(
  sales_data$sales,
  names.arg = sales_data$month,
  main = "月度销售额",
  xlab = "月份",
  ylab = "销售额 (万元)",
  col = "steelblue",
  border = "white"
)

# 等待用户按键 (防止图形一闪而过)
cat("条形图已绘制，按 Enter 继续...")
line <- readline()

# 横向条形图
barplot(
  sales_data$sales,
  names.arg = sales_data$month,
  main = "月度销售额 (横向)",
  xlab = "销售额 (万元)",
  col = "coral",
  horiz = TRUE
)

cat("横向条形图已绘制，按 Enter 继续...")
line <- readline()

# 堆叠条形图
scores_matrix <- as.matrix(students[, c("math", "english", "science")])
barplot(
  t(scores_matrix),  # transpose so that each student is a group of bars
  beside = TRUE,     # side-by-side bars
  names.arg = students$name,  # one per student
  main = "学生各科成绩",
  xlab = "学生",
  ylab = "分数",
  col = c("red", "green", "blue"),
  legend.text = c("数学", "英语", "科学"),
  args.legend = list(x = "topright", cex = 0.8)
)

cat("堆叠条形图已绘制，按 Enter 继续...")
line <- readline()

# ==========================================
# 3. 饼图 (Pie Chart)
# ==========================================
print("\n=== 饼图 ===")

# 简单饼图
pie(
  sales_data$sales,
  labels = sales_data$month,
  main = "月度销售占比",
  col = rainbow(length(sales_data$month))
)

cat("饼图已绘制，按 Enter 继续...")
line <- readline()

# 带百分比的饼图
labels <- paste0(
  sales_data$month, 
  " (", 
  round(sales_data$sales / sum(sales_data$sales) * 100, 1), 
  "%)"
)
pie(
  sales_data$sales,
  labels = labels,
  main = "月度销售占比 (带百分比)",
  col = c("lightblue", "lightgreen", "lightpink", "lightyellow", "lightgray", "purple")
)

cat("带百分比的饼图已绘制，按 Enter 继续...")
line <- readline()

# ==========================================
# 4. 直方图 (Histogram)
# ==========================================
print("\n=== 直方图 ===")

# 简单直方图
hist(
  normal_data,
  main = "正态分布直方图",
  xlab = "数值",
  ylab = "频数",
  col = "lightblue",
  border = "white"
)

cat("直方图已绘制，按 Enter 继续...")
line <- readline()

# 带密度曲线的直方图
hist(
  normal_data,
  main = "直方图 + 密度曲线",
  xlab = "数值",
  ylab = "密度",
  col = "lightblue",
  border = "white",
  freq = FALSE  # 显示密度而不是频数
)

# 添加密度曲线
lines(density(normal_data), col = "red", lwd = 2)

# 添加正态分布理论曲线
curve(
  dnorm(x, mean = mean(normal_data), sd = sd(normal_data)),
  add = TRUE,
  col = "blue",
  lwd = 2,
  lty = 2
)

legend(
  "topright",
  legend = c("密度曲线", "理论正态曲线"),
  col = c("red", "blue"),
  lwd = 2,
  lty = c(1, 2)
)

cat("带密度曲线的直方图已绘制，按 Enter 继续...")
line <- readline()

# ==========================================
# 5. 折线图 (Line Plot)
# ==========================================
print("\n=== 折线图 ===")

# 简单折线图
plot(
  sales_data$month,
  sales_data$sales,
  type = "l",  # l = line
  main = "月度销售趋势",
  xlab = "月份",
  ylab = "销售额 (万元)",
  col = "blue",
  lwd = 2,
  xlim = c(1, length(sales_data$month))  # 设置 x 轴范围
)

cat("折线图已绘制，按 Enter 继续...")
line <- readline()

# 多条折线图
plot(
  sales_data$month,
  sales_data$sales,
  type = "l",
  main = "销售与利润趋势",
  xlab = "月份",
  ylab = "金额 (万元)",
  col = "blue",
  lwd = 2,
  xlim = c(1, length(sales_data$month)),  # 设置 x 轴范围
  ylim = c(0, max(sales_data$sales, sales_data$profit))
)

lines(sales_data$month, sales_data$profit, col = "red", lwd = 2)
legend("topleft", legend = c("销售额", "利润"), col = c("blue", "red"), lwd = 2)

cat("多条折线图已绘制，按 Enter 继续...")
line <- readline()

# 带数据点的折线图
plot(
  sales_data$month,
  sales_data$sales,
  type = "b",  # b = both (线和点)
  main = "月度销售额 (带数据点)",
  xlab = "月份",
  ylab = "销售额 (万元)",
  col = "green",
  lwd = 2,
  pch = 19,   # 点的形状
  cex = 1.5,  # 点的大小
  xlim = c(1, length(sales_data$month))  # 设置 x 轴范围
)

cat("带数据点的折线图已绘制，按 Enter 继续...")
line <- readline()

# ==========================================
# 6. 散点图 (Scatter Plot)
# ==========================================
print("\n=== 散点图 ===")

# 创建更多数据
n <- 50
scatter_data <- data.frame(
  height = rnorm(n, 170, 10),
  weight = rnorm(n, 65, 8)
)
# 让身高和体重有一定相关性
scatter_data$weight <- 0.5 * scatter_data$height + rnorm(n, 0, 5)

# 简单散点图
plot(
  scatter_data$height,
  scatter_data$weight,
  main = "身高 vs 体重",
  xlab = "身高 (cm)",
  ylab = "体重 (kg)",
  pch = 19,
  col = "purple"
)

cat("散点图已绘制，按 Enter 继续...")
line <- readline()

# 带回归线的散点图
plot(
  scatter_data$height,
  scatter_data$weight,
  main = "身高 vs 体重 (带回归线)",
  xlab = "身高 (cm)",
  ylab = "体重 (kg)",
  pch = 19,
  col = "purple"
)

# 添加回归线
model <- lm(weight ~ height, data = scatter_data)
abline(model, col = "red", lwd = 2)

# 添加图例
legend("topleft", legend = "回归线", col = "red", lwd = 2)

cat("带回归线的散点图已绘制，按 Enter 继续...")
line <- readline()

# ==========================================
# 7. 箱线图 (Box Plot)
# ==========================================
print("\n=== 箱线图 ===")

# 简单箱线图
boxplot(
  students$math, students$english, students$science,
  names = c("数学", "英语", "科学"),
  main = "各科成绩分布",
  ylab = "分数",
  col = c("pink", "lightblue", "lightgreen")
)

cat("箱线图已绘制，按 Enter 继续...")
line <- readline()

# 公式形式的箱线图
# 创建分组数据
group <- rep(c("A 组", "B 组", "C 组"), each = 30)
values <- c(rnorm(30, 50, 5), rnorm(30, 55, 8), rnorm(30, 45, 10))

boxplot(
  values ~ group,
  main = "不同组的数值分布",
  xlab = "组别",
  ylab = "数值",
  col = c("orange", "cyan", "magenta")
)

cat("公式形式的箱线图已绘制，按 Enter 继续...")
line <- readline()

# ==========================================
# 8. 多面板图形
# ==========================================
print("\n=== 多面板图形 ===")

# 使用 par(mfrow) 创建多面板
par(mfrow = c(2, 2))  # 2 行 2 列

# 图 1: 条形图
barplot(sales_data$sales, names.arg = sales_data$month,
        main = "销售额", col = "steelblue")

# 图 2: 饼图
pie(sales_data$sales, labels = sales_data$month,
    main = "销售占比", col = rainbow(6))

# 图 3: 折线图
plot(sales_data$month, sales_data$sales, type = "b",
     main = "销售趋势", col = "green", pch = 19,
     xlim = c(1, length(sales_data$month)))

# 图 4: 直方图
hist(normal_data, main = "数据分布", col = "lightblue", border = "white")

# 重置为单面板
par(mfrow = c(1, 1))

cat("多面板图形已绘制，按 Enter 继续...")
line <- readline()

# ==========================================
# 9. 图形参数详解
# ==========================================
print("\n=== 图形参数演示 ===")

# 创建一组对比图
par(mfrow = c(2, 2))

# 不同的点形状 (pch)
plot(1:10, 1:10, pch = 19, main = "pch=19 (实心圆)", cex = 2)
plot(1:10, 1:10, pch = 17, main = "pch=17 (实心三角)", cex = 2)
plot(1:10, 1:10, pch = 15, main = "pch=15 (实心方块)", cex = 2)
plot(1:10, 1:10, pch = 8, main = "pch=8 (星号)", cex = 2)

par(mfrow = c(1, 1))

cat("点形状演示已绘制，按 Enter 继续...")
line <- readline()

# 不同的线条类型 (lty)
plot(1:10, 1:10, type = "n", main = "线条类型 (lty)", xlab = "", ylab = "")
lines(1:10, 1:10, lty = 1, lwd = 2)      # 实线
lines(1:10, 2:11, lty = 2, lwd = 2)      # 虚线
lines(1:10, 3:12, lty = 3, lwd = 2)      # 点线
lines(1:10, 4:13, lty = 4, lwd = 2)      # 点划线
legend("topleft", legend = c("lty=1", "lty=2", "lty=3", "lty=4"),
       lty = 1:4, lwd = 2)

cat("线条类型演示已绘制，按 Enter 继续...")
line <- readline()

# ==========================================
# 10. 保存图形到文件
# ==========================================
print("\n=== 保存图形到文件 ===")

# 保存为 PNG
png("sales_chart.png", width = 800, height = 600, res = 100)
barplot(
  sales_data$sales,
  names.arg = sales_data$month,
  main = "月度销售额",
  xlab = "月份",
  ylab = "销售额 (万元)",
  col = "steelblue"
)
dev.off()
print("已保存：sales_chart.png")

# 保存为 PDF
pdf("sales_analysis.pdf", width = 10, height = 8)
par(mfrow = c(2, 2))
barplot(sales_data$sales, names.arg = sales_data$month, main = "销售额", col = "steelblue")
pie(sales_data$sales, labels = sales_data$month, main = "销售占比")
plot(sales_data$month, sales_data$sales, type = "b", main = "销售趋势", col = "green", xlim = c(1, length(sales_data$month)))
plot(sales_data$month, sales_data$profit, type = "b", main = "利润趋势", col = "red", xlim = c(1, length(sales_data$month)))
dev.off()
print("已保存：sales_analysis.pdf")

# ==========================================
# 11. 常用图形总结
# ==========================================
print("\n=== 图表类型总结 ===")
cat("
1. 条形图 (barplot)     - 比较不同类别的数据
2. 饼图 (pie)           - 显示各部分占总体的比例
3. 直方图 (hist)        - 显示数据的分布情况
4. 折线图 (plot type='l') - 显示数据随时间的变化趋势
5. 散点图 (plot)        - 显示两个变量之间的关系
6. 箱线图 (boxplot)     - 显示数据的分布特征和异常值

常用参数:
- main: 标题
- xlab, ylab: 坐标轴标签
- col: 颜色
- pch: 点的形状
- lty: 线条类型
- lwd: 线条宽度
- cex: 文字和符号的缩放比例

图形保存:
- png() ... dev.off()  保存为 PNG
- pdf() ... dev.off()  保存为 PDF
- jpeg() ... dev.off() 保存为 JPEG
")

print("\n=== 演示完成! ===")
