# 📚 R言語完全ガイド - 第1章: 基本操作とデータ読み込み

**版**: 第1版  
**対象レベル**: 初級〜中級  
**前提知識**: コンピューター基本操作  
**推定学習時間**: 2-3時間  
**対応Rバージョン**: R 4.3.x以降

---

# 目次

1. [概要と学習目標](#概要と学習目標)
2. [理論編: R言語の基礎概念](#理論編-r言語の基礎概念)
3. [実践編: 段階的実装](#実践編-段階的実装)
4. [応用編: 実務での活用](#応用編-実務での活用)
5. [参照編: 関数リファレンス](#参照編-関数リファレンス)
6. [付録: トラブルシューティング](#付録-トラブルシューティング)

---

# 概要と学習目標

## 本章の位置づけ

本章は、R言語プログラミングの入門編として、すべての後続学習の基盤となる重要な内容を扱います。ここで学ぶ概念は、データサイエンス、統計解析、機械学習など、Rのあらゆる応用分野で必須となります。

## 学習目標

### 基本レベル（必須）
- [ ] R言語の基本的な設計思想を理解する
- [ ] ベクトルとデータ型の概念を完全に把握する
- [ ] CSVファイルの読み込みとデータ確認ができる
- [ ] RStudioの基本的な操作に習熟する

### 中級レベル（推奨）
- [ ] R言語のメモリ管理とオブジェクトモデルを理解する
- [ ] ベクトル化処理の概念と利点を説明できる
- [ ] データフレーム構造の内部実装を理解する
- [ ] エラーメッセージを読み解き、適切に対処できる

### 上級レベル（発展）
- [ ] R言語と他の統計ソフトウェアとの比較ができる
- [ ] パフォーマンス最適化の基本原則を理解する
- [ ] 大規模データ処理時の考慮事項を把握する

## 前提知識チェックリスト

開始前に以下を確認してください：
- [ ] コンピューターのファイルシステムの基本概念
- [ ] テキストエディターの基本操作
- [ ] RとRStudioがインストールされている
- [ ] 数学の基本概念（算術演算、集合の概念）

---

# 理論編: R言語の基礎概念

## 1. R言語の設計思想と特徴

### 歴史的背景
R言語は1990年代にロス・イハカとロバート・ジェントルマンによって開発されました。統計計算とグラフィックス作成のためのプログラミング言語として設計され、S言語の実装として始まりました。

### 核心的設計原則

#### 1.1 ベクトル指向プログラミング
```r
# R言語の核心概念：すべてがベクトル
single_number <- 5        # 実は長さ1のベクトル
multiple_numbers <- c(1, 2, 3, 4, 5)  # 長さ5のベクトル

# 内部的には同じデータ構造
length(single_number)     # [1] 1
length(multiple_numbers)  # [1] 5
```

**重要概念**: Rでは「スカラー」は存在せず、すべてが最低でも長さ1のベクトルです。この設計により、統計計算に必要な行列演算やベクトル演算が自然に表現できます。

#### 1.2 関数型プログラミング要素
```r
# 関数もオブジェクト
my_function <- function(x) x^2
class(my_function)  # "function"

# 関数を引数として渡すことも可能
apply_function <- function(data, func) func(data)
apply_function(c(1, 2, 3), my_function)
```

#### 1.3 動的型付けシステム
```r
# 実行時に型が決定される
x <- 5        # numeric
x <- "hello"  # character（同じ変数に異なる型を代入可能）
```

## 2. データ型システムの完全理解

### 2.1 基本データ型（原子型）

#### numeric（数値型）
```r
# 数値型の詳細分類
integer_value <- 5L       # integer（整数）
double_value <- 5.0       # double（倍精度浮動小数点）
numeric_value <- 5        # デフォルトはdouble

# 型の確認
typeof(integer_value)     # "integer"
typeof(double_value)      # "double"
typeof(numeric_value)     # "double"

# すべてnumericクラス
class(integer_value)      # "integer"
class(double_value)       # "numeric"
class(numeric_value)      # "numeric"
```

**内部実装**: Rの数値型はIEEE 754標準に準拠しており、整数は32ビット、doubleは64ビットで格納されます。

#### character（文字型）
```r
# 文字型の特徴
char_data <- "Hello, R!"
class(char_data)          # "character"
typeof(char_data)         # "character"

# 内部エンコーディング
Encoding(char_data)       # システム依存（通常はUTF-8）

# 特殊値
missing_string <- ""      # 空文字列
na_string <- NA_character_  # 欠損値
```

#### logical（論理型）
```r
# 論理型の詳細
logical_true <- TRUE      # または T
logical_false <- FALSE    # または F
logical_na <- NA          # 欠損値

# 内部表現（整数として格納）
as.integer(c(TRUE, FALSE, NA))  # [1]  1  0 NA
```

### 2.2 型変換（強制変換）のルール

#### 暗黙的型変換の優先順位
```r
# 型変換の階層: logical < integer < double < character

mixed_vector1 <- c(TRUE, 1L, 2.5)     # doubleに統一
mixed_vector2 <- c(TRUE, 1L, "text")  # characterに統一
mixed_vector3 <- c(1L, 2.5)           # doubleに統一

class(mixed_vector1)  # "numeric"
class(mixed_vector2)  # "character"
class(mixed_vector3)  # "numeric"
```

**重要原則**: Rのベクトルは同種のデータ型のみを格納できるため、異なる型を混在させると自動的に最も一般的な型に変換されます。

## 3. ベクトル化処理の理論

### 3.1 ベクトル化の概念
```r
# 従来のループ処理（非効率）
numbers <- c(1, 2, 3, 4, 5)
result <- numeric(5)
for(i in 1:5) {
  result[i] <- numbers[i] * 2
}

# ベクトル化処理（効率的）
result <- numbers * 2
```

### 3.2 内部実装とパフォーマンス
ベクトル化処理は、以下の理由で高速です：

1. **C言語レベルでの実装**: 基本演算はCで実装された高速なルーチンを使用
2. **メモリアクセスパターンの最適化**: 連続メモリアクセスによりキャッシュ効率が向上
3. **ループオーバーヘッドの削減**: R言語レベルでのループが不要

## 4. `c()` 関数の深層理解

### 4.1 内部動作メカニズム
```r
# c()関数の内部動作
vector1 <- c(1, 2, 3)

# メモリ上での表現
.Internal(inspect(vector1))
# 実際のメモリアドレスと内部構造が表示される
```

### 4.2 型の統一処理
```r
# c()関数による型統一の詳細
mixed <- c(1L, 2.5, TRUE, "text")

# 内部での変換プロセス：
# 1. 最も一般的な型を決定（character）
# 2. すべての要素をその型に変換
# 3. 連続メモリ領域に格納

str(mixed)  # chr [1:4] "1" "2.5" "TRUE" "text"
```

### 4.3 特殊ケースと注意点
```r
# 空ベクトルの作成
empty_logical <- c()          # logical(0)
empty_numeric <- numeric(0)   # numeric(0)
empty_character <- character(0) # character(0)

# NULLとの違い
is.null(c())        # FALSE
is.null(NULL)       # TRUE
length(c())         # 0
length(NULL)        # 0（しかし概念的に異なる）
```

---

# 実践編: 段階的実装

## Stage 1: 基本操作の習得

### 1.1 変数と代入の完全マスター

#### 代入演算子の使い分け
```r
# <- 演算子（推奨）
x <- 5
y <- 10

# = 演算子（関数内パラメータと混同の可能性）
x = 5   # 動作するが非推奨

# -> 演算子（右から左への代入）
5 -> z  # あまり使用されない

# <<- 演算子（グローバル代入）
# 関数内でグローバル変数を変更する際に使用（上級者向け）
```

#### 変数名の命名規則
```r
# 推奨される命名パターン
student_age <- 20          # スネークケース（推奨）
studentAge <- 20           # キャメルケース（許可）
student.age <- 20          # ドット記法（伝統的だが非推奨）

# 避けるべきパターン
2students <- 20            # エラー：数字で開始
student-age <- 20          # エラー：ハイフン使用
T <- 20                    # 非推奨：組み込み定数の上書き
```

### 1.2 ベクトル操作の段階的習得

#### Level 1: 基本的なベクトル作成
```r
# 数値ベクトル
numbers <- c(1, 2, 3, 4, 5)
ages <- c(25, 30, 22, 35, 28)

# 文字ベクトル
names <- c("Alice", "Bob", "Charlie", "Diana", "Eve")
cities <- c("Tokyo", "Osaka", "Nagoya", "Fukuoka", "Sendai")

# 論理ベクトル
passed <- c(TRUE, TRUE, FALSE, TRUE, FALSE)
```

#### Level 2: ベクトル生成関数
```r
# 等差数列の生成
sequence1 <- 1:10                    # 1から10まで
sequence2 <- seq(0, 1, by=0.1)       # 0から1まで0.1刻み
sequence3 <- seq(0, 1, length.out=11) # 0から1まで11個の値

# 繰り返しパターン
repeated1 <- rep(1, 5)               # 1を5回繰り返し
repeated2 <- rep(c(1,2), 3)          # c(1,2)を3回繰り返し
repeated3 <- rep(c(1,2), each=3)     # 各要素を3回ずつ繰り返し
```

#### Level 3: ベクトルの属性と操作
```r
# ベクトルの基本情報
vec <- c(10, 20, 30, 40, 50)

length(vec)      # 長さ
class(vec)       # クラス
typeof(vec)      # 内部型
str(vec)         # 構造表示
summary(vec)     # 統計サマリー

# 要素へのアクセス
vec[1]           # 最初の要素
vec[c(1,3,5)]    # 1,3,5番目の要素
vec[-1]          # 最初の要素以外
vec[vec > 25]    # 条件に合う要素
```

## Stage 2: データ読み込みと管理

### 2.1 作業ディレクトリの理解と管理

#### 作業ディレクトリの概念
```r
# 現在の作業ディレクトリ確認
current_dir <- getwd()
print(current_dir)

# ディレクトリの変更（推奨されない）
# setwd("/path/to/directory")  # プロジェクト管理の観点から非推奨

# 相対パスと絶対パスの理解
# 相対パス: "data/file.csv"        # 現在のディレクトリからの相対位置
# 絶対パス: "/home/user/data/file.csv"  # ファイルシステムの根からの絶対位置
```

#### ファイルシステム操作
```r
# ディレクトリ内容の確認
list.files()                    # 現在のディレクトリ
list.files("data")              # dataディレクトリ内
list.files(pattern="*.csv")     # CSV ファイルのみ

# ファイル存在確認
file.exists("data/sales_data.csv")

# ディレクトリ存在確認
dir.exists("data")
```

### 2.2 CSV読み込みの完全理解

#### 基本的な読み込み
```r
# 最も基本的な形
sales_data <- read.csv("data/sales_data.csv")

# 内部で実行される処理：
# 1. ファイルの存在確認
# 2. エンコーディングの自動判定
# 3. 区切り文字の判定（通常はカンマ）
# 4. 列名の読み取り（1行目）
# 5. データ型の自動推定
# 6. データフレームオブジェクトの作成
```

#### 詳細オプションの活用
```r
# 完全制御による読み込み
sales_data <- read.csv(
  file = "data/sales_data.csv",
  header = TRUE,                    # 1行目を列名として使用
  sep = ",",                       # 区切り文字
  quote = "\"",                    # 引用符
  dec = ".",                       # 小数点記号
  fill = TRUE,                     # 不完全な行を埋める
  comment.char = "",               # コメント文字
  encoding = "UTF-8",              # エンコーディング
  stringsAsFactors = FALSE,        # 文字列を因子に変換しない
  na.strings = c("", "NA", "NULL") # 欠損値として認識する文字列
)
```

#### エラーハンドリングと対策
```r
# 安全な読み込み
tryCatch({
  sales_data <- read.csv("data/sales_data.csv")
  cat("ファイルの読み込みに成功しました\n")
}, error = function(e) {
  cat("エラー:", e$message, "\n")
  # 代替処理やエラーログの記録
})
```

## Stage 3: データ確認関数の習得

### 3.1 `str()` 関数の完全活用

#### 基本的な使用法
```r
str(sales_data)
# 出力例の詳細解読：
# 'data.frame':    30 obs. of  7 variables:
#  ↑               ↑          ↑
#  データ型        行数       列数
# $ date         : chr  "2024-01-15" "2024-01-15" ...
#  ↑             ↑     ↑
#  列名          型    実際の値の例
```

#### 高度な構造表示
```r
# より詳細な表示
str(sales_data, max.level = 2)    # ネスト構造の表示レベル制限
str(sales_data, vec.len = 10)     # 表示する要素数の制限
str(sales_data, give.attr = FALSE) # 属性情報を省略
```

### 3.2 データ概要関数の体系的使用

#### データ形状の確認
```r
# 基本的な形状情報
nrow(sales_data)        # 行数
ncol(sales_data)        # 列数
dim(sales_data)         # c(行数, 列数)
length(sales_data)      # 列数（データフレームの場合）

# 列と行の名前
colnames(sales_data)    # 列名
rownames(sales_data)    # 行名（通常は1, 2, 3, ...）
names(sales_data)       # colnames()と同じ
```

#### データ内容の確認
```r
# データの部分表示
head(sales_data)        # 最初の6行
head(sales_data, 10)    # 最初の10行
tail(sales_data)        # 最後の6行
tail(sales_data, 3)     # 最後の3行

# 統計サマリー
summary(sales_data)     # 各列の統計要約
```

### 3.3 列アクセスの多様な方法

#### `$` 記号による列アクセス
```r
# 最も一般的な方法
product_column <- sales_data$product

# 内部動作：
# 1. データフレームの列名リストを検索
# 2. 一致する列名を発見
# 3. その列のベクトルを返す

# 部分一致も可能（非推奨）
prod_column <- sales_data$prod  # productの部分一致
```

#### `[]` 記号による列アクセス
```r
# 列番号による指定
second_column <- sales_data[, 2]        # 2番目の列
multi_columns <- sales_data[, c(1,3,5)] # 複数列

# 列名による指定
product_column <- sales_data[, "product"]
multi_columns <- sales_data[, c("product", "category")]

# 行と列の同時指定
subset_data <- sales_data[1:5, c("product", "sales_amount")]
```

#### `[[]]` 記号による列アクセス
```r
# 単一列のアクセス（ベクトルとして返される）
product_vector <- sales_data[["product"]]

# 変数を使った列名指定
column_name <- "product"
product_vector <- sales_data[[column_name]]
```

---

# 応用編: 実務での活用

## 1. 実際のデータ分析ワークフロー

### 1.1 データ品質の確認
```r
# 欠損値の確認
sum(is.na(sales_data))                    # 全体の欠損値数
colSums(is.na(sales_data))                # 列ごとの欠損値数
complete.cases(sales_data)                # 完全なケースの確認

# データ型の適切性確認
sapply(sales_data, class)                 # 各列のクラス確認

# 重複データの確認
sum(duplicated(sales_data))               # 重複行数
unique(sales_data)                        # 重複除去
```

### 1.2 基本的な探索的データ分析
```r
# 数値列の基本統計
numeric_columns <- sapply(sales_data, is.numeric)
summary(sales_data[, numeric_columns])

# カテゴリ列の度数分布
table(sales_data$category)                # 度数表
prop.table(table(sales_data$category))    # 比率表

# 売上金額の分析
mean(sales_data$sales_amount)             # 平均
median(sales_data$sales_amount)           # 中央値
sd(sales_data$sales_amount)               # 標準偏差
range(sales_data$sales_amount)            # 範囲
quantile(sales_data$sales_amount)         # 四分位数
```

## 2. パフォーマンス考慮事項

### 2.1 メモリ効率的なデータ処理
```r
# オブジェクトのメモリ使用量確認
object.size(sales_data)                   # バイト単位
format(object.size(sales_data), units="MB") # MB単位

# 大規模データ読み込み時の考慮事項
# 1. 必要な列のみ読み込み
selected_data <- read.csv("data/large_file.csv", 
                         select = c("date", "amount"))

# 2. データ型の事前指定
library(readr)  # より高速な読み込み
sales_data <- read_csv("data/sales_data.csv",
                      col_types = cols(
                        date = col_character(),
                        sales_amount = col_double()
                      ))
```

### 2.2 ベクトル化処理の実践
```r
# 効率的な条件抽出
high_sales <- sales_data[sales_data$sales_amount > 10000, ]

# 効率的な値の変換
sales_data$price_category <- ifelse(sales_data$sales_amount > 10000, 
                                   "High", "Low")

# 複数条件の効率的な処理
electronics_high <- sales_data[sales_data$category == "Electronics" & 
                              sales_data$sales_amount > 50000, ]
```

## 3. エラー予防とデバッグ

### 3.1 一般的なエラーパターンと対策
```r
# ファイルが見つからないエラー
if(file.exists("data/sales_data.csv")) {
  sales_data <- read.csv("data/sales_data.csv")
} else {
  stop("ファイルが見つかりません: data/sales_data.csv")
}

# 列が存在しないエラー
if("sales_amount" %in% colnames(sales_data)) {
  mean_sales <- mean(sales_data$sales_amount)
} else {
  warning("sales_amount列が見つかりません")
}

# 型の不一致エラー
# 数値が期待される場合の安全な変換
safe_numeric <- function(x) {
  result <- as.numeric(x)
  if(any(is.na(result) & !is.na(x))) {
    warning("数値に変換できない値があります")
  }
  return(result)
}
```

---

# 参照編: 関数リファレンス

## 基本関数完全リファレンス

### `c()` - Combine Values into Vector
**構文**: `c(..., recursive = FALSE, use.names = TRUE)`

**パラメータ**:
- `...`: 結合する値（任意の数）
- `recursive`: リストをベクトルに平坦化するか（論理値）
- `use.names`: 名前属性を保持するか（論理値）

**戻り値**: 引数を結合したベクトル

**例**:
```r
c(1, 2, 3)                    # numeric vector
c("a", "b", "c")              # character vector
c(x = 1, y = 2, z = 3)        # named vector
c(list(1, 2), recursive=TRUE) # list flattening
```

### `str()` - Display Structure
**構文**: `str(object, max.level = NA, vec.len = strO$vec.len, ...)`

**パラメータ**:
- `object`: 構造を表示するオブジェクト
- `max.level`: ネスト構造の最大表示レベル
- `vec.len`: ベクトルの最大表示要素数

**用途**: オブジェクトの内部構造とデータ型の確認

### `read.csv()` - Read CSV Files
**構文**: `read.csv(file, header = TRUE, sep = ",", quote = "\"", ...)`

**重要パラメータ**:
- `file`: ファイルパスまたは接続
- `header`: 1行目を列名として扱うか
- `sep`: フィールド区切り文字
- `stringsAsFactors`: 文字列を因子に変換するか
- `na.strings`: 欠損値として認識する文字列

## データ確認関数群

| 関数 | 用途 | 戻り値の型 | 例 |
|------|------|-----------|-----|
| `head()` | 最初の数行表示 | data.frame/vector | `head(df, 10)` |
| `tail()` | 最後の数行表示 | data.frame/vector | `tail(df, 5)` |
| `summary()` | 統計サマリー | table | `summary(df)` |
| `nrow()` | 行数 | integer | `nrow(df)` |
| `ncol()` | 列数 | integer | `ncol(df)` |
| `dim()` | 次元 | integer vector | `dim(df)` |
| `colnames()` | 列名 | character vector | `colnames(df)` |
| `class()` | オブジェクトクラス | character | `class(obj)` |
| `typeof()` | 内部データ型 | character | `typeof(obj)` |

---

# 付録: トラブルシューティング

## 一般的なエラーメッセージと対処法

### ファイル関連エラー
```
Error in file(file, "rt") : cannot open the connection
```
**原因**: ファイルパスが間違っている、またはファイルが存在しない

**対処法**:
```r
# 1. 作業ディレクトリの確認
getwd()

# 2. ファイル存在確認
file.exists("data/sales_data.csv")

# 3. ディレクトリ内容確認
list.files("data")

# 4. 正しいパスの指定
sales_data <- read.csv("./data/sales_data.csv")
```

### データ型関連エラー
```
Error in mean.default(sales_data$product) : 
  argument is not numeric or logical: returning NA
```
**原因**: 数値でない列に数値関数を適用

**対処法**:
```r
# 1. データ型の確認
class(sales_data$product)

# 2. 適切な列の使用
mean(sales_data$sales_amount)  # 数値列を使用

# 3. 型変換（必要に応じて）
as.numeric(sales_data$some_column)
```

### オブジェクトが見つからないエラー
```
Error: object 'my_data' not found
```
**原因**: 変数が定義されていない、またはスペルミス

**対処法**:
```r
# 1. 環境内のオブジェクト確認
ls()

# 2. スペルチェック
# my_data → my_Data? mydata?

# 3. 変数の再定義
my_data <- read.csv("data/file.csv")
```

## パフォーマンス最適化のチェックリスト

### メモリ使用量の監視
```r
# 現在のメモリ使用量
memory.size()           # Windowsのみ
gc()                    # ガベージコレクション実行

# オブジェクトサイズの確認
object.size(large_data)
```

### 効率的なコード作成
- [ ] ベクトル化処理を優先する
- [ ] 不要な変数は削除する（`rm(variable_name)`）
- [ ] 大きなオブジェクトは必要時のみメモリに保持
- [ ] ループよりもapply系関数を使用
- [ ] 文字列操作は適切な関数を使用

## バージョン互換性

### R 4.0以降での変更点
- `stringsAsFactors = FALSE` がデフォルト
- 新しい数値リテラル記法の追加
- パッケージの名前空間の厳格化

### 推奨設定
```r
# セッション開始時の推奨設定
options(stringsAsFactors = FALSE)  # 明示的に指定
options(warn = 1)                  # 警告を即座に表示
```

---

# 索引・用語集

## 重要用語

**ベクトル化 (Vectorization)**: Rの核心概念。要素ごとの処理を効率的に実行する仕組み

**データフレーム (Data Frame)**: 異なるデータ型の列を持つ2次元データ構造

**因子 (Factor)**: カテゴリカルデータを効率的に格納するデータ型

**属性 (Attributes)**: オブジェクトに関連付けられたメタデータ

**環境 (Environment)**: 変数と値の対応関係を格納する空間

## 関数索引

- `c()` - ベクトル結合
- `class()` - オブジェクトクラス確認  
- `colnames()` - 列名取得
- `dim()` - オブジェクトの次元
- `head()` - データの先頭部分表示
- `length()` - オブジェクトの長さ
- `ncol()` - 列数取得
- `nrow()` - 行数取得
- `read.csv()` - CSVファイル読み込み
- `str()` - オブジェクト構造表示
- `summary()` - 統計サマリー
- `tail()` - データの末尾部分表示
- `typeof()` - 内部データ型確認

---

**本章の学習完了チェック**:
- [ ] すべてのコード例を実行した
- [ ] 理解度確認問題に正答した
- [ ] エラーメッセージを読み解けるようになった
- [ ] 実際のデータで応用できるようになった

**次章への準備**: 本章で学んだ基本概念を基に、次章では条件抽出、データ集計、基本的な可視化について学習します。