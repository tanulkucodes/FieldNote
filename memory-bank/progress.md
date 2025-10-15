# Progress - FieldNote

## Çalışan Özellikler

### ✅ Tamamlanan (MVP Faz 1)
- **Proje İskeleti**: Clean Architecture + Riverpod yapısı kuruldu
- **Core Katmanı**: Error handling, Result pattern, Constants (colors, dimensions, durations)
- **Extensions**: DateTime, String, BuildContext helper'ları
- **Tema Sistemi**: Light/Dark tema, Figma tasarımına uygun renk paleti
- **Lokalizasyon**: Japonca UI metinleri (l10n)
- **Navigation**: Bottom navigation ile 5 ana ekran arası geçiş
- **Dashboard Ekranı**: Metrik kartları, quick add, daily insights
- **Tasks Ekranı**: Görev listesi, etiketler, süre/deadline gösterimi
- **Schedule Ekranı**: Haftalık takvim, gün seçici, zaman slotları
- **Insights Ekranı**: Performans kartı, zaman pencereleri, trend grafikleri
- **Focus Ekranı**: Süre seçici (15/25/45/90dk), custom slider
- **Chat Ekranı**: AI asistan chat interface (placeholder)
- **Firebase Yapılandırması**: Rules, indexes, config dosyaları hazır

## Yapılacaklar

### Faz 1 - MVP (Şu An)

#### 1. Proje Kurulumu
- [x] Flutter projesi oluştur
- [x] Clean Architecture klasör yapısı
- [x] Dependencies ekle (pubspec.yaml)
- [x] Firebase yapılandırma dosyaları (kullanıcı kendi projesini bağlayacak)
- [x] Git repository (.gitignore güncellenmiş)

#### 2. Core Katmanı
- [x] Error handling (Result pattern, Failures, Exceptions)
- [x] Constants (colors, dimensions, durations)
- [x] Extensions (DateTime, String, BuildContext)
- [x] Logger yapılandırması

#### 3. Domain Katmanı
- [x] Task entity (basit class, freezed sonra eklenecek)
- [x] Project entity (basit class)
- [x] User entity (basit class)
- [x] DailyMetric entity (basit class)
- [x] Event entity (basit class)
- [x] Repository interfaces (TaskRepository, AuthRepository, ProjectRepository)
- [x] Use cases (CreateTask, GetTasks, UpdateTask, DeleteTask, CompleteTask)

#### 4. Data Katmanı
- [x] Firestore data sources (FirestoreTaskDataSource)
- [x] Local DB (drift) setup (AppDatabase, Tasks, SyncQueue tables)
- [x] DTOs ve mappers (TaskDto with Firestore/Entity conversion)
- [x] Repository implementations (TaskRepositoryImpl with offline-first)
- [x] Sync service (offline-first with retry logic)

#### 5. Presentation - Auth
- [ ] Login screen
- [ ] Register screen
- [ ] Auth provider (Riverpod)
- [ ] Auth guard (GoRouter)

#### 6. Presentation - Dashboard
- [x] Dashboard screen
- [x] Metrics widgets (completed, planned, focus score, focus duration)
- [x] Quick add widget
- [x] Daily insights widget
- [x] Dashboard provider (Riverpod - task providers)

#### 7. Presentation - Tasks
- [x] Task list screen
- [x] Task card widget
- [x] Add task dialog (full form with validation)
- [x] Edit task dialog (with delete confirmation)
- [x] Task detail screen (complete view with metadata)
- [x] Tasks provider (Riverpod with CRUD operations)

#### 8. Presentation - Schedule
- [x] Weekly calendar view
- [x] Day selector
- [x] Time slots (8:00-19:00)
- [x] Event cards (with drag & drop support)
- [x] Schedule provider (Riverpod - date selection, events)

#### 9. Presentation - Insights
- [x] Performance card
- [x] Time windows card
- [x] Weekly trend chart
- [x] Focus sessions chart
- [x] Insights provider (Riverpod - stats, time windows, focus score)

#### 10. Presentation - Focus Mode
- [x] Duration selector (15, 25, 45, 90 min)
- [x] Custom duration slider
- [x] Timer widget (countdown logic with circular progress)
- [x] Start/pause/stop controls (functional)
- [x] Focus session provider (Riverpod with state management)

#### 11. Presentation - AI Assistant
- [x] Chat screen
- [x] Message list (placeholder message)
- [x] Input field
- [ ] AI provider (OpenAI integration)

#### 12. Lokalizasyon
- [x] l10n.yaml setup
- [x] app_ja.arb (Japonca metinler)
- [x] Tüm ekranlarda Japonca metinler (hardcoded, l10n entegrasyonu sonra)

#### 13. Tema
- [x] Light theme
- [x] Dark theme
- [x] Color palette (Figma'dan)
- [x] Typography (Inter font - font dosyaları eklenmeli)
- [x] Custom widgets (metric cards, task cards, chips)

#### 14. Testing
- [x] Unit tests (CreateTask, GetTasks use cases)
- [x] Widget tests (Dashboard, Focus Timer, Add Task Dialog)
- [x] Integration tests (task flow with mocks)
- [ ] More comprehensive test coverage (target: 80%+)

### Faz 2 - AI & Automation (Gelecek)
- [ ] OpenAI entegrasyonu
- [ ] NLP task parser
- [ ] Habit clustering
- [ ] Adaptive scheduler
- [ ] Daily summary generator
- [ ] Smart reminders (FCM)

### Faz 3 - Integrations (Gelecek)
- [ ] Google Calendar sync
- [ ] Notion integration
- [ ] Slack bot
- [ ] Export/import (JSON, CSV)

## Bilinen Sorunlar

### Build Runner / Freezed
- **Sorun**: `build_runner` analyzer_plugin uyumsuzluğu nedeniyle çalışmıyor
- **Geçici Çözüm**: Entity'ler basit class olarak oluşturuldu (freezed olmadan)
- **Kalıcı Çözüm**: Flutter SDK güncellendiğinde veya dependency çözüldüğünde freezed eklenecek

### Font Dosyaları
- **Sorun**: Inter font dosyaları henüz eklenmedi
- **Geçici Çözüm**: Sistem default font kullanılıyor
- **Yapılacak**: Inter-Regular.ttf ve Inter-SemiBold.ttf indirilip assets/fonts/ klasörüne eklenecek

### Firebase
- **Durum**: Yapılandırma dosyaları hazır, proje bağlantısı kullanıcı tarafından yapılacak
- **Yapılacak**: Kullanıcı `flutterfire configure` çalıştıracak

## Teknik Borç

1. **Freezed Migration**: Entity'leri freezed ile yeniden oluştur (immutability, copyWith, equality)
2. **Riverpod Providers**: Tüm ekranlar için state management ekle
3. **Repository Pattern**: Data katmanını tamamla (Firestore + Local DB)
4. **Use Cases**: Domain katmanında business logic'i use case'lere taşı
5. **Error Handling**: UI'da Result pattern ile error handling implement et
6. **Testing**: Unit, widget, integration testleri ekle
7. **Localization**: Hardcoded Japonca metinleri l10n sistemine geçir
8. **Font Files**: Inter font dosyalarını ekle
9. **Code Generation**: build_runner düzeltilince tüm generated dosyaları oluştur

## Performans İyileştirmeleri
- Henüz yok

## Güvenlik İyileştirmeleri
- Henüz yok

## Karar Geçmişi

### 2025-10-14: Proje Başlangıcı
- **Karar**: Faz 1 MVP odaklı başlangıç
- **Sebep**: Hızlı iterasyon, erken feedback
- **Etki**: AI özellikleri Faz 2'ye ertelendi

### 2025-10-14: API Key Stratejisi
- **Karar**: Kullanıcı kendi OpenAI key'ini sağlar
- **Sebep**: Maliyet kontrolü, kullanıcı özerkliği
- **Etki**: Settings ekranında key input gerekli

### 2025-10-14: Offline-First
- **Karar**: drift + Firestore offline persistence
- **Sebep**: Kesintisiz UX, mobil bağlantı sorunları
- **Etki**: Sync logic karmaşıklığı, conflict resolution gerekli

### 2025-10-14: UI Dili
- **Karar**: Japonca (ja)
- **Sebep**: Hedef kullanıcı kitlesi
- **Etki**: Tüm UI metinleri l10n ile yönetilecek

## Metrikler
- **Kod Satırı**: 0 (henüz başlamadı)
- **Test Coverage**: 0%
- **Build Durumu**: N/A
- **Bilinen Bug**: 0

## Zaman Çizelgesi (Tahmini)

### Hafta 1 (14-20 Ekim 2025)
- Proje kurulumu
- Core + Domain katmanları
- Auth modülü

### Hafta 2 (21-27 Ekim 2025)
- Data katmanı
- Dashboard + Tasks ekranları
- Lokalizasyon

### Hafta 3 (28 Ekim - 3 Kasım 2025)
- Schedule + Insights ekranları
- Focus Mode
- AI Assistant (placeholder)

### Hafta 4 (4-10 Kasım 2025)
- Testing
- Bug fixes
- Polish (animasyonlar, transitions)

### Faz 1 Tamamlanma: ~10 Kasım 2025

## Notlar
- Her feature branch'te PR açılacak
- Code review zorunlu
- Conventional commits kullanılacak
- CI/CD GitHub Actions ile kurulacak
