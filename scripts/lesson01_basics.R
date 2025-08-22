# ===============================================
# R学習 - レッスン1: 基本操作とデータ読み込み
# ===============================================

# 1. 基本的なR操作
# -------------------------

# コメントは # で始めます
print("Hello, R!")

# 変数への代入 (2つの方法)
x <- 5        # 推奨される方法
y = 10        # この方法も可能

# 計算
x + y
x * y
x^2

# ベクトルの作成
numbers <- c(1, 2, 3, 4, 5)
names <- c("Alice", "Bob", "Charlie")

# ベクトルの確認
print(numbers)
length(numbers)
class(numbers)

# 2. データの読み込み
# -------------------------

# 作業ディレクトリの確認
getwd()

# CSVファイルの読み込み
sales_data <- read.csv("data/sales_data.csv")
employee_data <- read.csv("data/employee_data.csv")

# 3. データの基本確認
# -------------------------

# データの概要を見る
head(sales_data)        # 最初の6行
tail(sales_data)        # 最後の6行
str(sales_data)         # データ構造
summary(sales_data)     # 統計サマリー

# 行数・列数の確認
nrow(sales_data)        # 行数
ncol(sales_data)        # 列数
dim(sales_data)         # 行数と列数

# 列名の確認
colnames(sales_data)

# ===============================================
# 【課題1】以下のコードを実行してみてください
# ===============================================

# A. employee_data についても同様に確認してください
# head(), str(), summary() を使ってみましょう

# B. 以下の質問に答えてください（コードで確認）
# - sales_data には何行のデータがありますか？
# - employee_data の列名は何ですか？
# - sales_data の sales_amount の平均値は？

# C. 特定の列にアクセスしてみましょう
# sales_data$product        # product列
# sales_data[, "category"]  # category列（別の方法）

# ===============================================
# ヒント：
# - Ctrl+Enter で選択した行を実行できます
# - ?関数名 でヘルプが見れます（例：?head）
# - Tab キーで補完が使えます
# ===============================================