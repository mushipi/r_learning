# 📖 R学習見直しテキスト - レッスン1: 基本操作とデータ読み込み

**作成日**: 2025-08-21  
**対象レッスン**: lesson01_basics.R  
**復習推奨度**: ⭐⭐⭐⭐⭐ (基礎重要)

---

## 🔍 質問重点セクション

### 1. `c()` 関数 - combine（結合）
**実際の質問**: "cは必要？どんな意味？"

#### 詳細解説
```r
# c() = combine（結合）の略
# 複数の値を1つのベクトルに結合する関数

# ❌ これはエラー
"Alice", "Bob", "Charlie"

# ✅ 正しい書き方
names <- c("Alice", "Bob", "Charlie")

# 1つの値なら c() は不要
single_value <- "Alice"    # OK

# 複数の値は必ず c() が必要
multiple_values <- c("Alice", "Bob")  # 必須
```

#### 重要ポイント
- **必須性**: 2つ以上の値をまとめる時は必ず必要
- **意味**: combine = 結合・統合
- **用途**: ベクトル作成の基本関数

---

### 2. `numeric` データ型
**実際の質問**: "numeric とは"

#### 詳細解説
```r
# Rの主要データ型
numbers <- c(1, 2, 3, 4, 5)
class(numbers)  # "numeric" - 数値型

names <- c("Alice", "Bob", "Charlie") 
class(names)    # "character" - 文字型

results <- c(TRUE, FALSE, TRUE)
class(results)  # "logical" - 論理型
```

#### データ型の特徴
| 型 | 値の例 | できること | できないこと |
|---|--------|-----------|-------------|
| numeric | 1, 2.5, -10 | 計算、統計処理 | 文字として扱う |
| character | "Alice", "東京" | 文字結合、検索 | 数値計算 |
| logical | TRUE, FALSE | 条件判定 | 計算（一部除く） |

#### 実践例
```r
# numericでできること
sum(numbers)        # 15 (合計)
mean(numbers)       # 3 (平均)
numbers * 2         # 2, 4, 6, 8, 10

# characterでできないこと
sum(names)          # エラー！
names * 2           # エラー！

# characterでできること  
paste(names, "さん")  # "Aliceさん", "Bobさん", "Charlieさん"
```

---

### 3. `str()` 関数 - structure（構造）
**実際の質問**: "str についておしえて"

#### 詳細解説
```r
# str() = structure（構造）の略
# データの設計図を表示する最重要関数

str(numbers)
# num [1:5] 1 2 3 4 5
#  ↑   ↑      ↑
#  型  長さ   実際の値
```

#### 出力の読み方
```r
# ベクトルの場合
str(numbers)
# num [1:5] 1 2 3 4 5
# num = numeric（数値型）
# [1:5] = 1番目から5番目まで（5個の要素）
# 1 2 3 4 5 = 実際の値

# データフレームの場合
str(sales_data)
# 'data.frame': 30 obs. of 7 variables:
# $ date         : chr "2024-01-15" "2024-01-15" ...
# $ sales_amount : int 89999 2980 1200 ...

# 読み方：
# - 30 obs. = 30行のデータ
# - 7 variables = 7列
# - $ date : chr = date列は文字型
# - $ sales_amount : int = sales_amount列は整数型
```

#### 他の確認関数との使い分け
| 関数 | 用途 | 出力内容 |
|------|------|----------|
| `str()` | 構造確認 | データ型、サイズ、値の例 |
| `head()` | 値確認 | 最初の6行だけ表示 |
| `summary()` | 統計確認 | 平均、最小値、最大値など |

---

### 4. 実行結果の解釈
**実際の質問**: `length(numbers)` が3になった理由

#### 解説
```r
# 元々のコード（レッスンファイル）
numbers <- c(1, 2, 3, 4, 5)  # 5つの要素
length(numbers)  # [1] 5

# もし実際に実行したのがこれなら
numbers <- c(1, 2, 3)        # 3つの要素
length(numbers)  # [1] 3
```

#### `[1]` の意味
```r
> length(numbers)
[1] 5

# [1] = 1番目の要素から表示開始
# 5 = 実際の値

# 長いベクトルの場合
long_vector <- 1:20
print(long_vector)
# [1]  1  2  3  4  5  6  7  8  9 10 11 12 13 14 15 16 17 18 19 20
# [1] = 1番目から表示開始のマーク
```

---

## 📚 レッスン内容完全網羅

### 1. 基本的なR操作

#### 変数と代入
```r
# 2つの代入方法
x <- 5        # 推奨方法（左向き矢印）
y = 10        # 等号も可能だが非推奨

# 理由：Rの文化的慣習
# <- は代入、= は引数指定で使い分ける
```

#### 基本計算
```r
x + y         # 15 (足し算)
x - y         # -5 (引き算)  
x * y         # 50 (掛け算)
x / y         # 0.5 (割り算)
x^2           # 25 (べき乗)
x %% 3        # 2 (剰余)
```

#### ベクトル操作
```r
# ベクトル作成
numbers <- c(1, 2, 3, 4, 5)
names <- c("Alice", "Bob", "Charlie")

# ベクトル確認
print(numbers)    # 値の表示
length(numbers)   # 長さ
class(numbers)    # データ型
typeof(numbers)   # より詳細な型
```

### 2. データ読み込み

#### 作業ディレクトリ
```r
# 現在の作業ディレクトリ確認
getwd()

# ディレクトリ変更（必要に応じて）
setwd("/path/to/directory")  # 通常は不要
```

#### CSV読み込み
```r
# 基本的な読み込み
sales_data <- read.csv("data/sales_data.csv")
employee_data <- read.csv("data/employee_data.csv")

# オプション付き読み込み
read.csv("data/file.csv", 
         header = TRUE,        # 1行目を列名として使用
         stringsAsFactors = FALSE)  # 文字を因子型にしない
```

### 3. データ確認関数（全関数詳解）

#### 基本確認関数
```r
# データの一部を見る
head(sales_data)      # 最初の6行
head(sales_data, 10)  # 最初の10行
tail(sales_data)      # 最後の6行

# データ構造
str(sales_data)       # 構造確認（最重要）
summary(sales_data)   # 統計サマリー

# サイズ確認
nrow(sales_data)      # 行数
ncol(sales_data)      # 列数  
dim(sales_data)       # c(行数, 列数)

# 列情報
colnames(sales_data)  # 列名
rownames(sales_data)  # 行名（通常は行番号）
```

#### 特定列アクセス
```r
# $ 記号を使用（推奨）
sales_data$product         # product列
sales_data$sales_amount    # sales_amount列

# [ ] を使用（別方法）
sales_data[, "product"]           # product列
sales_data[, c("product", "category")]  # 複数列

# 列番号でアクセス
sales_data[, 2]           # 2番目の列
sales_data[, 1:3]         # 1-3番目の列
```

---

## 🎯 実践コード集

### レッスンで実行したコード全て
```r
# ===== 基本操作 =====
print("Hello, R!")
x <- 5
y <- 10
x + y
x * y
x^2

numbers <- c(1, 2, 3, 4, 5)
names <- c("Alice", "Bob", "Charlie")
print(numbers)
length(numbers)
class(numbers)

# ===== データ読み込み =====
getwd()
sales_data <- read.csv("data/sales_data.csv")
employee_data <- read.csv("data/employee_data.csv")

# ===== データ確認 =====
head(sales_data)
tail(sales_data)
str(sales_data)
summary(sales_data)
nrow(sales_data)
ncol(sales_data)
dim(sales_data)
colnames(sales_data)

# ===== 課題実行結果 =====
head(employee_data)
str(employee_data)  
summary(employee_data)
nrow(sales_data)              # 30
colnames(employee_data)       # 7つの列名
mean(sales_data$sales_amount) # 16817.97

# ===== 列アクセス =====
sales_data$product
sales_data$category
sales_data$sales_amount
```

---

## ✅ 理解度確認問題

### 基礎レベル
1. `c(1, 2, 3)` と `1, 2, 3` の違いは？
2. `class()` と `str()` の違いは？
3. `head()` と `tail()` の使い分けは？

### 応用レベル
4. `sales_data$product[1:5]` の意味は？
5. `nrow()` と `length()` をデータフレームに使った時の違いは？
6. CSVファイルが読み込めない場合の確認ポイントは？

### 答え（復習時に確認）
<details>
<summary>クリックで回答表示</summary>

1. `c()`はベクトル作成関数。`1,2,3`だけではエラー
2. `class()`は型のみ、`str()`は構造全体を表示
3. `head()`は最初、`tail()`は最後の数行を表示
4. product列の最初の5つの要素
5. `nrow()`は行数、`length()`は列数を返す
6. ファイルパス、作業ディレクトリ、ファイル存在を確認

</details>

---

## 🔄 復習チェックリスト

### 必須理解項目
- [ ] `c()` 関数の役割と必要性
- [ ] `numeric`, `character`, `logical` の違い
- [ ] `str()` の出力の読み方
- [ ] `$` を使った列アクセス方法
- [ ] `head()`, `summary()` の使い分け

### 実践できること  
- [ ] ベクトルを作成できる
- [ ] CSVファイルを読み込める
- [ ] データの基本情報を確認できる
- [ ] 特定の列にアクセスできる
- [ ] データ型を確認できる

### トラブルシューティング
- [ ] `c()` を忘れた時のエラーに対処できる
- [ ] 作業ディレクトリ問題を解決できる
- [ ] 基本的な関数のヘルプを参照できる (`?head`)

---

**💡 復習のコツ**: このテキストを読んだ後、実際にRStudioでコードを再実行して理解を深めましょう！