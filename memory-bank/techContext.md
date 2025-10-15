# Tech Context - FieldNote

## Teknoloji Stack

### Frontend
- **Flutter**: 3.24+ (stable channel)
- **Dart**: 3.5+
- **State Management**: Riverpod 2.5+
- **Routing**: go_router 14.0+
- **Code Generation**: freezed, json_serializable, build_runner

### Backend
- **Firebase Auth**: Email/Password (Google/Apple sonra)
- **Cloud Firestore**: NoSQL database
- **Cloud Functions**: Node.js 20 (TypeScript)
- **Firebase Cloud Messaging**: Push notifications
- **App Check**: API abuse protection

### AI/ML
- **OpenAI API**: GPT-4 (kullanıcı kendi key'i sağlar)
- **Local NLP**: Basit regex parsing (fallback)

### Local Storage
- **drift** (sqflite wrapper): Offline cache
- **shared_preferences**: Basit key-value storage
- **hive**: Fast key-value store (alternatif)

### Platform-Specific
- **Android**: WorkManager (background sync)
- **iOS**: BGTaskScheduler (background sync)

## Geliştirme Ortamı

### Gereksinimler
```bash
# Flutter SDK
flutter --version  # 3.24.0 veya üzeri

# Android Studio
# - Android SDK 34
# - Android Emulator

# Firebase CLI
npm install -g firebase-tools
firebase --version  # 13.0.0 veya üzeri

# FlutterFire CLI
dart pub global activate flutterfire_cli
```

### Proje Kurulumu
```bash
# 1. Flutter projesi oluştur
flutter create --org com.fieldnote fieldnote
cd fieldnote

# 2. Dependencies ekle
flutter pub add riverpod flutter_riverpod riverpod_annotation
flutter pub add go_router
flutter pub add firebase_core firebase_auth cloud_firestore cloud_functions
flutter pub add firebase_messaging
flutter pub add freezed_annotation json_annotation
flutter pub add drift drift_flutter
flutter pub add intl flutter_localizations

flutter pub add --dev build_runner freezed json_serializable
flutter pub add --dev riverpod_generator riverpod_lint
flutter pub add --dev drift_dev

# 3. Firebase yapılandır
firebase login
firebase init  # Firestore, Functions, Hosting seç
flutterfire configure

# 4. Code generation
flutter pub run build_runner build --delete-conflicting-outputs
```

## Bağımlılıklar (pubspec.yaml)

```yaml
name: fieldnote
description: AI-powered productivity assistant
publish_to: 'none'
version: 0.1.0+1

environment:
  sdk: '>=3.5.0 <4.0.0'

dependencies:
  flutter:
    sdk: flutter
  flutter_localizations:
    sdk: flutter
  
  # State Management
  riverpod: ^2.5.1
  flutter_riverpod: ^2.5.1
  riverpod_annotation: ^2.3.5
  
  # Routing
  go_router: ^14.0.0
  
  # Firebase
  firebase_core: ^3.3.0
  firebase_auth: ^5.1.4
  cloud_firestore: ^5.2.1
  cloud_functions: ^5.0.4
  firebase_messaging: ^15.0.4
  firebase_app_check: ^0.3.0+4
  
  # Local Storage
  drift: ^2.18.0
  drift_flutter: ^0.1.0
  shared_preferences: ^2.2.3
  
  # Code Generation
  freezed_annotation: ^2.4.1
  json_annotation: ^4.9.0
  
  # Utilities
  intl: ^0.19.0
  uuid: ^4.4.0
  logger: ^2.3.0
  
  # UI
  flutter_svg: ^2.0.10
  cached_network_image: ^3.3.1
  shimmer: ^3.0.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^4.0.0
  
  # Code Generation
  build_runner: ^2.4.11
  freezed: ^2.5.2
  json_serializable: ^6.8.0
  riverpod_generator: ^2.4.0
  riverpod_lint: ^2.3.10
  drift_dev: ^2.18.0
  
  # Testing
  mockito: ^5.4.4
  integration_test:
    sdk: flutter

flutter:
  uses-material-design: true
  generate: true  # l10n için
  
  assets:
    - assets/images/
    - assets/icons/
  
  fonts:
    - family: Inter
      fonts:
        - asset: assets/fonts/Inter-Regular.ttf
        - asset: assets/fonts/Inter-SemiBold.ttf
          weight: 600
```

## Firebase Yapılandırması

### Firestore Indexes
```javascript
// firestore.indexes.json
{
  "indexes": [
    {
      "collectionGroup": "tasks",
      "queryScope": "COLLECTION",
      "fields": [
        {"fieldPath": "ownerUid", "order": "ASCENDING"},
        {"fieldPath": "status", "order": "ASCENDING"},
        {"fieldPath": "dueAt", "order": "ASCENDING"}
      ]
    },
    {
      "collectionGroup": "tasks",
      "queryScope": "COLLECTION",
      "fields": [
        {"fieldPath": "ownerUid", "order": "ASCENDING"},
        {"fieldPath": "tags", "arrayConfig": "CONTAINS"},
        {"fieldPath": "createdAt", "order": "DESCENDING"}
      ]
    }
  ]
}
```

### Firestore Rules
```javascript
// firestore.rules
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    
    // Helper functions
    function isAuthenticated() {
      return request.auth != null;
    }
    
    function isOwner(uid) {
      return request.auth.uid == uid;
    }
    
    // Users
    match /users/{uid} {
      allow read, write: if isOwner(uid);
    }
    
    // Tasks
    match /tasks/{taskId} {
      allow read: if isOwner(resource.data.ownerUid);
      allow create: if isAuthenticated() && isOwner(request.resource.data.ownerUid);
      allow update, delete: if isOwner(resource.data.ownerUid);
    }
    
    // Projects
    match /projects/{projectId} {
      allow read, write: if isOwner(resource.data.ownerUid);
    }
    
    // Events
    match /events/{eventId} {
      allow read, write: if isOwner(resource.data.ownerUid);
    }
    
    // Daily Metrics
    match /daily_metrics/{metricId} {
      allow read: if isAuthenticated() && metricId.startsWith(request.auth.uid);
      allow write: if false;  // Only Cloud Functions can write
    }
  }
}
```

### Cloud Functions (TypeScript)
```typescript
// functions/src/index.ts
import * as functions from 'firebase-functions';
import * as admin from 'firebase-admin';
import OpenAI from 'openai';

admin.initializeApp();

// NLP Task Parse
export const aiParseTask = functions.https.onCall(async (data, context) => {
  if (!context.auth) {
    throw new functions.https.HttpsError('unauthenticated', 'Must be logged in');
  }
  
  const { text, userApiKey } = data;
  
  // Placeholder: Kullanıcı kendi API key'ini sağlar
  const openai = new OpenAI({ apiKey: userApiKey });
  
  const completion = await openai.chat.completions.create({
    model: 'gpt-4',
    messages: [
      {
        role: 'system',
        content: 'You are a task parser. Convert user text into JSON: {title, date?, startTime?, durationMin?, tags[], priority?}'
      },
      { role: 'user', content: text }
    ],
    response_format: { type: 'json_object' }
  });
  
  return JSON.parse(completion.choices[0].message.content || '{}');
});

// Daily Metrics Cron
export const dailyMetricsCron = functions.pubsub
  .schedule('0 0 * * *')
  .timeZone('Asia/Tokyo')
  .onRun(async (context) => {
    const yesterday = new Date();
    yesterday.setDate(yesterday.getDate() - 1);
    const dateStr = yesterday.toISOString().split('T')[0].replace(/-/g, '');
    
    // Aggregate metrics for all users
    const usersSnapshot = await admin.firestore().collection('users').get();
    
    for (const userDoc of usersSnapshot.docs) {
      const uid = userDoc.id;
      
      // Get completed tasks
      const tasksSnapshot = await admin.firestore()
        .collection('tasks')
        .where('ownerUid', '==', uid)
        .where('status', '==', 'done')
        .where('completedAt', '>=', yesterday)
        .get();
      
      const completedCount = tasksSnapshot.size;
      const focusMin = tasksSnapshot.docs.reduce((sum, doc) => {
        return sum + (doc.data().actualMin || 0);
      }, 0);
      
      // Calculate score (placeholder)
      const score = Math.min(100, completedCount * 10 + focusMin / 10);
      
      // Save metrics
      await admin.firestore()
        .collection('daily_metrics')
        .doc(`${uid}_${dateStr}`)
        .set({
          completedCount,
          focusMin,
          score,
          summary: `Completed ${completedCount} tasks, ${focusMin} minutes of focus.`,
          createdAt: admin.firestore.FieldValue.serverTimestamp()
        });
    }
    
    return null;
  });
```

## Lokalizasyon (Japonca)

### l10n.yaml
```yaml
arb-dir: lib/l10n
template-arb-file: app_ja.arb
output-localization-file: app_localizations.dart
```

### lib/l10n/app_ja.arb
```json
{
  "@@locale": "ja",
  "appTitle": "FieldNote",
  "dashboard": "ダッシュボード",
  "tasks": "タスク",
  "schedule": "スケジュール",
  "insights": "インサイト",
  "aiAssistant": "AIアシスタント",
  "addTask": "タスクを追加",
  "completedToday": "今日完了",
  "planned": "計画済み",
  "focusScore": "集中スコア",
  "focusDuration": "集中時間",
  "quickAdd": "クイック追加",
  "focusMode": "集中モード",
  "dailyInsights": "今日のインサイト",
  "weeklyTrend": "週間トレンド",
  "focusSessions": "集中セッション"
}
```

## Ortam Değişkenleri

### .env (git'e eklenmez)
```bash
# Firebase (flutterfire configure ile otomatik)
FIREBASE_PROJECT_ID=fieldnote-prod
FIREBASE_API_KEY=...

# OpenAI (kullanıcı kendi key'ini girecek)
# OPENAI_API_KEY=sk-...  # Sadece development test için
```

### lib/core/config/env.dart
```dart
class Env {
  static const String firebaseProjectId = String.fromEnvironment(
    'FIREBASE_PROJECT_ID',
    defaultValue: 'fieldnote-dev',
  );
  
  // Kullanıcı kendi key'ini settings'ten girecek
  static String? openAiApiKey;
}
```

## Build & Deploy

### Android Build
```bash
# Debug
flutter build apk --debug

# Release
flutter build apk --release
flutter build appbundle --release
```

### iOS Build
```bash
# Debug
flutter build ios --debug

# Release
flutter build ios --release
```

### Firebase Deploy
```bash
# Firestore rules & indexes
firebase deploy --only firestore

# Cloud Functions
cd functions
npm run build
firebase deploy --only functions

# Hosting (web versiyonu için)
flutter build web
firebase deploy --only hosting
```

## Testing Stratejisi

### Unit Tests
```bash
flutter test test/unit/
```

### Widget Tests
```bash
flutter test test/widget/
```

### Integration Tests
```bash
flutter test integration_test/
```

### Coverage
```bash
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html
```

## CI/CD (GitHub Actions)

```yaml
# .github/workflows/flutter.yml
name: Flutter CI

on:
  push:
    branches: [ main, develop ]
  pull_request:
    branches: [ main ]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.24.0'
      - run: flutter pub get
      - run: flutter analyze
      - run: flutter test --coverage
      
  build-android:
    needs: test
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
      - run: flutter build apk --release
      
  build-ios:
    needs: test
    runs-on: macos-latest
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
      - run: flutter build ios --release --no-codesign
```

## Güvenlik

### API Key Yönetimi
- OpenAI key kullanıcı tarafından sağlanır (settings ekranından)
- Secure storage kullanılır (flutter_secure_storage)
- Key'ler asla git'e commit edilmez

### Firebase App Check
```dart
// lib/app/app.dart
await FirebaseAppCheck.instance.activate(
  androidProvider: AndroidProvider.playIntegrity,
  appleProvider: AppleProvider.deviceCheck,
);
```

### Firestore Security
- Her kullanıcı sadece kendi verisini okur/yazar
- Cloud Functions admin SDK kullanır (elevated permissions)
- Rate limiting (Cloud Functions)
