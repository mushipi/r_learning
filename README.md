# 📊 R言語学習プロジェクト

> 1日1レッスンで体系的にR言語をマスターする学習プロジェクト

[![学習進捗](https://img.shields.io/badge/Lessons%20Completed-1-brightgreen)]()
[![学習時間](https://img.shields.io/badge/Total%20Hours-3-blue)]()
[![R Version](https://img.shields.io/badge/R-4.3.3-lightblue)]()

## 🎯 プロジェクト概要

このリポジトリは、R言語の基礎から応用まで体系的に学習するためのプロジェクトです。
実際のビジネスデータを使用し、段階的にスキルアップを目指します。

### 🏆 学習目標
- [ ] R言語の基本文法習得
- [ ] データ操作・可視化技術の習得  
- [ ] 統計解析・機械学習の基礎理解
- [ ] 実務レベルのデータ分析能力獲得

## 📚 学習進捗

| レッスン | タイトル | 状態 | 学習日 | 習得スキル |
|---------|---------|------|--------|-----------|
| 01 | 基本操作とデータ読み込み | ✅ | 2025-08-21 | ベクトル、CSV読み込み、データ確認 |
| 02 | データフィルタリングと集計 | 🔄 | 予定 | 条件抽出、グループ集計 |
| 03 | データ可視化の基礎 | ⏳ | 予定 | ggplot2、基本プロット |

## 📁 プロジェクト構成

```
r_learning_project/
├── 📊 data/                    # 学習用データセット
│   ├── sales_data.csv         # 売上データ (30件)
│   └── employee_data.csv      # 従業員データ (15件)
├── 💻 scripts/                # Rスクリプト
│   └── lesson01_basics.R      # レッスン1: 基本操作
├── 📈 outputs/                # 分析結果・図表
├── 📝 learning_logs/          # 学習記録
│   ├── lesson01_log.md        # レッスン1学習記録
│   └── lesson_template.md     # 学習記録テンプレート
├── 📖 review_materials/       # 復習・参考書
│   ├── lesson01_review.md     # レッスン1復習テキスト
│   ├── lesson01_reference.md  # レッスン1完全ガイド
│   └── templates/             # テンプレート集
├── .gitignore                 # Git無視ファイル設定
└── README.md                  # このファイル
```

## 💾 データセット詳細

### 📊 sales_data.csv (売上データ)
**概要**: 2024年1月の売上記録データ (30行 × 7列)

| 列名 | データ型 | 説明 |
|------|----------|------|
| `date` | character | 売上日 (YYYY-MM-DD) |
| `product` | character | 商品名 |
| `category` | character | カテゴリ (Electronics/Home/Office) |
| `sales_amount` | numeric | 売上金額 (円) |
| `quantity` | numeric | 販売数量 |
| `region` | character | 地域 (Tokyo/Osaka/Fukuoka) |
| `salesperson` | character | 販売担当者 |

**分析例**: 地域別売上分析、商品カテゴリ分析、時系列トレンド

### 👥 employee_data.csv (従業員データ)
**概要**: 会社の従業員情報 (15行 × 7列)

| 列名 | データ型 | 説明 |
|------|----------|------|
| `employee_id` | numeric | 従業員ID |
| `name` | character | 従業員名 |
| `department` | character | 部署 (Sales/IT/Marketing/HR/Finance) |
| `salary` | numeric | 年収 (円) |
| `age` | numeric | 年齢 |
| `years_experience` | numeric | 職歴年数 |
| `education` | character | 学歴 (University/Graduate) |

**分析例**: 部署別給与分析、経験年数-給与相関、学歴別統計

## 🚀 はじめ方

### 前提条件
- R (4.3.x以降)
- RStudio
- Git

### セットアップ
```bash
# 1. リポジトリのクローン
git clone https://github.com/mushipi/r_learning.git
cd r_learning

# 2. RStudioでプロジェクトを開く
# RStudio → File → Open Project → r_learning_project.Rproj

# 3. 最初のレッスンを開始
# scripts/lesson01_basics.R を開いて実行
```

## 📖 学習リソース

### 📝 学習記録システム
- **learning_logs/**: 各レッスンの詳細な学習記録
- **review_materials/**: 復習用テキスト・完全ガイド

### 🎓 復習教材
| ファイル | レベル | 用途 |
|----------|--------|------|
| `lesson*_review.md` | 基本 | 即座の復習・要点確認 |
| `lesson*_reference.md` | 参考書 | 深い理解・技術的詳細 |

## 📊 学習統計

- **開始日**: 2025-08-21
- **現在のレッスン**: 1/予定20
- **習得関数数**: 15個
- **作成コード行数**: 約100行
- **学習データ件数**: 45件

## 🛠️ 使用技術

- **言語**: R 4.3.3
- **IDE**: RStudio
- **バージョン管理**: Git/GitHub
- **データ形式**: CSV
- **ドキュメント**: Markdown

## 🤝 学習方針

### 📅 学習ペース
- **頻度**: 1日1レッスン
- **時間**: 1-2時間/レッスン
- **復習**: 週末に総復習

### 📚 学習方法
1. **実践重視**: コードを実際に実行
2. **質問記録**: 疑問点を詳細に記録
3. **段階的習得**: 基礎→応用の体系的学習
4. **復習徹底**: 見直しテキストで定着確認

## 📈 今後の予定

### Phase 1: 基礎編 (レッスン1-5)
- 基本操作とデータ読み込み ✅
- データフィルタリングと集計
- データ可視化の基礎
- 記述統計と探索的データ分析
- データクリーニング

### Phase 2: 応用編 (レッスン6-15)
- 統計的検定
- 回帰分析
- 機械学習入門
- 時系列分析
- R Markdown

## 📝 学習完了後の必須作業フロー

### 🔄 毎レッスン後の標準作業（必須）

#### 1. 学習記録作成
```bash
# learning_logs/lesson[番号]_log.md を作成
# - 学習内容の詳細記録
# - 質問と回答の記録  
# - 理解度評価
# - 次回への申し送り
```

#### 2. 復習教材作成（2段階システム）
```bash
# A. 基本版復習テキスト
# review_materials/lesson[番号]_review.md
# - 質問重点セクション
# - レッスン内容完全網羅
# - 実践コード集
# - 復習チェックリスト

# B. 参考書版完全ガイド
# review_materials/lesson[番号]_reference.md  
# - 理論的完全性（設計思想、内部動作）
# - 実践的網羅性（段階的学習、応用例）
# - 参照性と体系性（関数リファレンス、索引）
```

#### 3. GitHub管理（バージョン管理・バックアップ）
```bash
# 自動コミット（推奨）
./scripts/commit_lesson.sh [番号] "[タイトル]"

# または手動コミット
git add .
git commit -m "📚 レッスン[番号]完了: [タイトル]

🎯 学習内容:
- [学習内容1]
- [学習内容2]

📊 成果物:
- lesson[番号]_basics.R
- lesson[番号]_log.md
- lesson[番号]_review.md  
- lesson[番号]_reference.md

🚀 Generated with [Claude Code](https://claude.ai/code)

Co-Authored-By: Claude <noreply@anthropic.com>"

# GitHubにプッシュ
git push origin main
```

### ✅ 作業完了チェックリスト

各レッスン後、以下を確認：
- [ ] **Rスクリプト**: `scripts/lesson[番号]_basics.R` 作成
- [ ] **学習記録**: `learning_logs/lesson[番号]_log.md` 作成
- [ ] **基本復習**: `review_materials/lesson[番号]_review.md` 作成
- [ ] **参考書版**: `review_materials/lesson[番号]_reference.md` 作成
- [ ] **Gitコミット**: 変更をコミット・プッシュ完了
- [ ] **進捗更新**: README.mdの学習進捗テーブル更新

### 🎯 品質基準

#### 学習記録（learning_logs）
- 実際の質問内容を詳細記録
- 理解度を5段階で客観評価
- 次回レッスンへの具体的申し送り

#### 復習教材（review_materials）
- **基本版**: 即座の復習・要点確認用
- **参考書版**: 深い理解・長期参照用
- 質問があった項目を最優先で詳解
- レッスン内容の完全網羅

#### GitHub管理
- わかりやすいコミットメッセージ
- 定期的なプッシュでバックアップ
- 学習の軌跡を美しく記録

### 🔄 継続のコツ

1. **習慣化**: 毎レッスン後に必ず実行
2. **品質重視**: 手を抜かず、丁寧に作成
3. **振り返り**: 定期的に過去の教材を見直し
4. **改善**: テンプレートや手順を継続改善

この作業フローにより、**学習効果の最大化**と**知識の長期定着**を実現します。

## 📞 サポート

質問・提案・改善案があれば、Issuesまたはお気軽にお声がけください。

---

**🎯 目標**: R言語で実務レベルのデータ分析ができるようになること  
**📍 現在地**: 基本操作習得完了  
**🚀 次のマイルストーン**: データ可視化の習得
