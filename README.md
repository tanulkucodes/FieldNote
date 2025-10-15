# FieldNote

**思考せずに計画する生産性アシスタント**

AI駆動のタスク管理、習慣分析、スマートスケジューリングを組み合わせたモバイルアプリケーション。

## 🎯 主な機能

### MVP (フェーズ1)
- ✅ **ダッシュボード**: 今日の概要、メトリクス、クイックタスク追加
- ✅ **タスク管理**: CRUD操作、タグ、優先度、期限
- ✅ **スケジュール**: 週間カレンダービュー、時間スロット
- ✅ **インサイト**: パフォーマンス分析、生産的な時間帯、週間トレンド
- ✅ **集中モード**: カスタマイズ可能なタイマー (15/25/45/90分)
- ✅ **AIアシスタント**: チャットインターフェース (プレースホルダー)
- ✅ **日本語UI**: 完全な日本語ローカライゼーション

### 今後の機能 (フェーズ2-3)
- 🔄 Firebase統合 (Auth, Firestore, Functions)
- 🔄 OpenAI統合 (NLP、習慣分析、スケジューリング)
- 🔄 オフラインファースト (ローカルキャッシュ + バックグラウンド同期)
- 🔄 Googleカレンダー同期
- 🔄 スマート通知
- 🔄 チームコラボレーション

## 🏗️ アーキテクチャ

**Clean Architecture + Riverpod**

```
lib/
├── app/              # ルーター、テーマ、ナビゲーション
├── core/             # 共有ユーティリティ、エラーハンドリング、定数
├── data/             # データソース、DTO、リポジトリ実装
├── domain/           # ビジネスロジック、エンティティ、リポジトリインターフェース
└── features/         # 機能モジュール
    ├── auth/
    ├── tasks/
    ├── schedule/
    ├── insights/
    ├── focus/
    └── chat/
```

## 🚀 セットアップ

### 前提条件
- Flutter SDK 3.24.0以上
- Dart 3.5.0以上
- Android Studio または VS Code

### インストール

1. **リポジトリをクローン**
```bash
git clone https://github.com/yourusername/fieldnote.git
cd fieldnote
```

2. **依存関係をインストール**
```bash
flutter pub get
```

3. **アプリを実行**
```bash
# Android
flutter run -d android

# iOS
flutter run -d ios

# Windows
flutter run -d windows
```

## 🔧 Firebase設定 (オプション)

Firebase機能を有効にするには:

1. **Firebase CLIをインストール**
```bash
npm install -g firebase-tools
firebase login
```

2. **Firebaseプロジェクトを作成**
```bash
firebase init
# Firestore, Functions, Hostingを選択
```

3. **FlutterFireを設定**
```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

4. **環境変数を設定**
`.env`ファイルを作成:
```
FIREBASE_PROJECT_ID=your-project-id
```

## 🎨 デザインシステム

### カラーパレット
- **Emerald** (#10B981): 成功、完了
- **Sky** (#0EA5E9): 計画、カレンダー
- **Purple** (#A855F7): フォーカス、ターゲット
- **Orange** (#F97316): トレンド、警告
- **Red** (#EF4444): 締切、緊急

### タイポグラフィ
- **フォント**: Inter
- **見出し**: Semibold, 18-24pt
- **本文**: Regular, 14-16pt
- **行の高さ**: ≥ 1.4

## 📱 スクリーンショット

### ダッシュボード
- 今日完了: 0
- 計画済み: 2
- 集中スコア: 87/100
- 集中時間: 3h

### タスク
- 未スケジュールのタスク
- 計画済みタスク
- タグ、期限、時間表示

### スケジュール
- 週間カレンダービュー
- 8:00-19:00の時間スロット
- ドラッグ&ドロップ (今後実装)

### インサイト
- 今日のパフォーマンス
- 生産的な時間帯
- 週間トレンドグラフ
- 集中セッション統計

### 集中モード
- 時間選択 (15/25/45/90分)
- カスタムスライダー
- 通知消音機能

### AIアシスタント
- チャットインターフェース
- タスク提案 (今後実装)
- 習慣分析 (今後実装)

## 🧪 テスト

```bash
# ユニットテスト
flutter test test/unit/

# ウィジェットテスト
flutter test test/widget/

# 統合テスト
flutter test integration_test/

# カバレッジ
flutter test --coverage
```

## 📦 ビルド

### Android
```bash
flutter build apk --release
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

### Windows
```bash
flutter build windows --release
```

## 🤝 貢献

1. フォーク
2. 機能ブランチを作成 (`git checkout -b feature/amazing-feature`)
3. 変更をコミット (`git commit -m 'Add amazing feature'`)
4. ブランチにプッシュ (`git push origin feature/amazing-feature`)
5. プルリクエストを開く

## 📄 ライセンス

このプロジェクトはMITライセンスの下でライセンスされています。

## 📞 サポート

問題が発生した場合は、[Issues](https://github.com/yourusername/fieldnote/issues)を開いてください。

## 🗺️ ロードマップ

### Q4 2025
- [x] MVP UI実装
- [ ] Firebase統合
- [ ] OpenAI統合
- [ ] オフライン同期

### Q1 2026
- [ ] Googleカレンダー統合
- [ ] チームコラボレーション
- [ ] Webバージョン

### Q2 2026
- [ ] ウェアラブル統合
- [ ] AIメンターモード
- [ ] 高度な分析

## 💡 インスピレーション

このプロジェクトは、以下の原則に基づいています:
- **"心を空にし、システムを訓練する"**: 認知負荷を最小限に抑える
- **オフラインファースト**: 常に利用可能
- **AIアシスタント、独裁者ではない**: ユーザーは常にコントロールを保持
- **測定可能な改善**: データ駆動の洞察

---

**FieldNote**で作成 - 思考せずに計画する 🚀

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
