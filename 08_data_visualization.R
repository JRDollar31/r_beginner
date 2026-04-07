# ============================================
# R 数据可视化 - 各种图表演示
# ============================================
# R 是数据分析和可视化的强大工具
# 本文件演示常用的图表类型 (使用基础 graphics)

# ==========================================
# 1. 准备数据
# ==========================================
print("=== Preparing Sample Data ===")

# 设置随机种子，保证每次运行结果一致
set.seed(123)

# 创建一些示例数据
# 学生成绩数据
students <- data.frame(
  name = paste0("Student", 1:10),
  math = sample(60:100, 10, replace = TRUE),
  english = sample(60:100, 10, replace = TRUE),
  science = sample(60:100, 10, replace = TRUE)
)

print("Student Grades Data:")
print(students)

# 销售数据
sales_data <- data.frame(
  month = c("Jan", "Feb", "Mar", "Apr", "May", "Jun"),
  sales = c(120, 150, 180, 140, 200, 220),
  profit = c(30, 45, 55, 40, 65, 75)
)

print("Sales Data:")
print(sales_data)

# 正态分布数据
normal_data <- rnorm(1000, mean = 50, sd = 10)

# ==========================================
# 2. 条形图 (Bar Plot)
# ==========================================
print("\n=== Bar Plot ===")

# 简单条形图
barplot(
  sales_data$sales,
  names.arg = sales_data$month,
  main = "Monthly Sales",
  xlab = "Month",
  ylab = "Sales (10k USD)",
  col = "steelblue",
  border = "white"
)

# 等待用户按键 (防止图形一闪而过)
cat("Bar plot created. Press Enter to continue...")
line <- readline()

# 横向条形图
barplot(
  sales_data$sales,
  names.arg = sales_data$month,
  main = "Monthly Sales (Horizontal)",
  xlab = "Sales (10k USD)",
  col = "coral",
  horiz = TRUE
)

cat("Horizontal bar plot created. Press Enter to continue...")
line <- readline()

# 堆叠条形图
scores_matrix <- as.matrix(students[, c("math", "english", "science")])
barplot(
  t(scores_matrix),  # transpose so that each student is a group of bars
  beside = TRUE,     # side-by-side bars
  names.arg = students$name,  # one per student
  main = "Student Grades by Subject",
  xlab = "Student",
  ylab = "Grade",
  col = c("red", "green", "blue"),
  legend.text = c("Math", "English", "Science"),
  args.legend = list(x = "topright", cex = 0.8)
)

cat("Stacked bar plot created. Press Enter to continue...")
line <- readline()

# ==========================================
# 3. 饼图 (Pie Chart)
# ==========================================
print("\n=== Pie Chart ===")

# 简单饼图
pie(
  sales_data$sales,
  labels = sales_data$month,
  main = "Monthly Sales Share",
  col = rainbow(length(sales_data$month))
)

cat("Pie chart created. Press Enter to continue...")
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
  main = "Monthly Sales Share (with %)",
  col = c("lightblue", "lightgreen", "lightpink", "lightyellow", "lightgray", "purple")
)

cat("Pie chart with percentages created. Press Enter to continue...")
line <- readline()

# ==========================================
# 4. 直方图 (Histogram)
# ==========================================
print("\n=== Histogram ===")

# 简单直方图
hist(
  normal_data,
  main = "Normal Distribution Histogram",
  xlab = "Value",
  ylab = "Frequency",
  col = "lightblue",
  border = "white"
)

cat("Histogram created. Press Enter to continue...")
line <- readline()

# 带密度曲线的直方图
hist(
  normal_data,
  main = "Histogram + Density Curve",
  xlab = "Value",
  ylab = "Density",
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
  legend = c("Density Curve", "Theoretical Normal Curve"),
  col = c("red", "blue"),
  lwd = 2,
  lty = c(1, 2)
)

cat("Histogram with density curve created. Press Enter to continue...")
line <- readline()

# ==========================================
# 5. 折线图 (Line Plot)
# ==========================================
print("\n=== Line Plot ===")

# 简单折线图
plot(
  seq_along(sales_data$sales),
  sales_data$sales,
  type = "l",
  main = "Monthly Sales Trend",
  xlab = "Month",
  ylab = "Sales (10k USD)",
  col = "blue",
  lwd = 2,
  xaxt = "n",
  xlim = c(1, length(sales_data$month))
)
axis(1, at = seq_along(sales_data$month), labels = sales_data$month)

cat("Line plot created. Press Enter to continue...")
line <- readline()

# 多条折线图
plot(
  seq_along(sales_data$sales),
  sales_data$sales,
  type = "l",
  main = "Sales and Profit Trend",
  xlab = "Month",
  ylab = "Amount (10k USD)",
  col = "blue",
  lwd = 2,
  xaxt = "n",
  xlim = c(1, length(sales_data$month)),
  ylim = c(0, max(sales_data$sales, sales_data$profit))
)
axis(1, at = seq_along(sales_data$month), labels = sales_data$month)

lines(seq_along(sales_data$profit), sales_data$profit, col = "red", lwd = 2)
legend("topleft", legend = c("Sales", "Profit"), col = c("blue", "red"), lwd = 2)

cat("Multiple line plot created. Press Enter to continue...")
line <- readline()

# 带数据点的折线图
plot(
  seq_along(sales_data$sales),
  sales_data$sales,
  type = "b",
  main = "Monthly Sales (with Data Points)",
  xlab = "Month",
  ylab = "Sales (10k USD)",
  col = "green",
  lwd = 2,
  pch = 19,
  cex = 1.5,
  xaxt = "n",
  xlim = c(1, length(sales_data$month))
)
axis(1, at = seq_along(sales_data$month), labels = sales_data$month)

cat("Line plot with data points created. Press Enter to continue...")
line <- readline()

# ==========================================
# 6. 散点图 (Scatter Plot)
# ==========================================
print("\n=== Scatter Plot ===")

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
  main = "Height vs Weight",
  xlab = "Height (cm)",
  ylab = "Weight (kg)",
  pch = 19,
  col = "purple"
)

cat("Scatter plot created. Press Enter to continue...")
line <- readline()

# 带回归线的散点图
plot(
  scatter_data$height,
  scatter_data$weight,
  main = "Height vs Weight (with Regression Line)",
  xlab = "Height (cm)",
  ylab = "Weight (kg)",
  pch = 19,
  col = "purple"
)

# 添加回归线
model <- lm(weight ~ height, data = scatter_data)
abline(model, col = "red", lwd = 2)

# 添加图例
legend("topleft", legend = "Regression Line", col = "red", lwd = 2)

cat("Scatter plot with regression line created. Press Enter to continue...")
line <- readline()

# ==========================================
# 7. 箱线图 (Box Plot)
# ==========================================
print("\n=== Box Plot ===")

# 简单箱线图
boxplot(
  students$math, students$english, students$science,
  names = c("Math", "English", "Science"),
  main = "Grade Distribution by Subject",
  ylab = "Grade",
  col = c("pink", "lightblue", "lightgreen")
)

cat("Box plot created. Press Enter to continue...")
line <- readline()

# 公式形式的箱线图
# 创建分组数据
group <- rep(c("Group A", "Group B", "Group C"), each = 30)
values <- c(rnorm(30, 50, 5), rnorm(30, 55, 8), rnorm(30, 45, 10))

boxplot(
  values ~ group,
  main = "Value Distribution by Group",
  xlab = "Group",
  ylab = "Value",
  col = c("orange", "cyan", "magenta")
)

cat("Formula-style box plot created. Press Enter to continue...")
line <- readline()

# ==========================================
# 8. 多面板图形
# ==========================================
print("\n=== Multi-panel Plots ===")

# 使用 par(mfrow) 创建多面板
par(mfrow = c(2, 2))

barplot(sales_data$sales, names.arg = sales_data$month,
        main = "Sales", col = "steelblue")

pie(sales_data$sales, labels = sales_data$month,
    main = "Sales Share", col = rainbow(6))

plot(seq_along(sales_data$sales), sales_data$sales, type = "b",
     main = "Sales Trend", col = "green", pch = 19,
     xaxt = "n", xlim = c(1, length(sales_data$month)))
axis(1, at = seq_along(sales_data$month), labels = sales_data$month)

hist(normal_data, main = "Data Distribution", col = "lightblue", border = "white")

par(mfrow = c(1, 1))

cat("Multi-panel plot created. Press Enter to continue...")
line <- readline()

# ==========================================
# 9. 图形参数详解
# ==========================================
print("\n=== Graphics Parameters Demo ===")

# 创建一组对比图
par(mfrow = c(2, 2))

# 不同的点形状 (pch)
plot(1:10, 1:10, pch = 19, main = "pch=19 (Solid Circle)", cex = 2)
plot(1:10, 1:10, pch = 17, main = "pch=17 (Solid Triangle)", cex = 2)
plot(1:10, 1:10, pch = 15, main = "pch=15 (Solid Square)", cex = 2)
plot(1:10, 1:10, pch = 8, main = "pch=8 (Asterisk)", cex = 2)

par(mfrow = c(1, 1))

cat("Point shape demo created. Press Enter to continue...")
line <- readline()

# 不同的线条类型 (lty)
plot(1:10, 1:10, type = "n", main = "Line Types (lty)", xlab = "", ylab = "")
lines(1:10, 1:10, lty = 1, lwd = 2)      # 实线
lines(1:10, 2:11, lty = 2, lwd = 2)      # 虚线
lines(1:10, 3:12, lty = 3, lwd = 2)      # 点线
lines(1:10, 4:13, lty = 4, lwd = 2)      # 点划线
legend("topleft", legend = c("lty=1", "lty=2", "lty=3", "lty=4"),
       lty = 1:4, lwd = 2)

cat("Line type demo created. Press Enter to continue...")
line <- readline()

# ==========================================
# 10. 保存图形到文件
# ==========================================
print("\n=== Saving Graphics to Files ===")

# 保存为 PNG
png("sales_chart.png", width = 800, height = 600, res = 100)
barplot(
  sales_data$sales,
  names.arg = sales_data$month,
  main = "Monthly Sales",
  xlab = "Month",
  ylab = "Sales (10k USD)",
  col = "steelblue"
)
dev.off()
print("Saved: sales_chart.png")

# 保存为 PDF
pdf("sales_analysis.pdf", width = 10, height = 8)
par(mfrow = c(2, 2))
barplot(sales_data$sales, names.arg = sales_data$month, main = "Sales", col = "steelblue")
pie(sales_data$sales, labels = sales_data$month, main = "Sales Share")
plot(seq_along(sales_data$sales), sales_data$sales, type = "b", main = "Sales Trend", col = "green", xaxt = "n", xlim = c(1, length(sales_data$month)))
axis(1, at = seq_along(sales_data$month), labels = sales_data$month)
plot(seq_along(sales_data$profit), sales_data$profit, type = "b", main = "Profit Trend", col = "red", xaxt = "n", xlim = c(1, length(sales_data$month)))
axis(1, at = seq_along(sales_data$month), labels = sales_data$month)
dev.off()
print("Saved: sales_analysis.pdf")

# ==========================================
# 11. 常用图形总结
# ==========================================
print("\n=== Chart Type Summary ===")
cat("
1. Bar Plot (barplot)        - Compare data across categories
2. Pie Chart (pie)           - Show proportion of parts to whole
3. Histogram (hist)          - Show data distribution
4. Line Plot (plot type='l') - Show data trends over time
5. Scatter Plot (plot)       - Show relationship between two variables
6. Box Plot (boxplot)        - Show data distribution features and outliers

Common Parameters:
- main: Title
- xlab, ylab: Axis labels
- col: Color
- pch: Point shape
- lty: Line type
- lwd: Line width
- cex: Text and symbol scaling

Saving Graphics:
- png() ... dev.off()  Save as PNG
- pdf() ... dev.off()  Save as PDF
- jpeg() ... dev.off() Save as JPEG
")

print("\n=== Demo Complete! ===")
