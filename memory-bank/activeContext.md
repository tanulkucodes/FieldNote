# Active Context - FieldNote

## Şu Anki Durum
**Tarih**: 2025-10-15
**Faz**: MVP Faz 1 - UI Implementation Tamamlandı

## Son Yapılanlar
1. ✅ Memory Bank yapısı oluşturuldu (6 core dosya)
2. ✅ Flutter projesi oluşturuldu (Clean Architecture + Riverpod)
3. ✅ Core katmanı tamamlandı (error handling, constants, extensions)
4. ✅ Domain entities oluşturuldu (Task, Project, User, DailyMetric, Event)
5. ✅ Tema sistemi kuruldu (light/dark, Figma renk paleti)
6. ✅ 5 ana ekran tamamlandı (Dashboard, Tasks, Schedule, Insights, Focus, Chat)
7. ✅ Navigation yapısı kuruldu (BottomNavigationBar)
8. ✅ Firebase yapılandırma dosyaları hazırlandı
9. ✅ README ve dökümanlar oluşturuldu

## Şu An Üzerinde Çalışılan
- Uygulama test ediliyor (Windows platformunda çalışıyor)
- Sonraki adımlar için plan yapılıyor

## Sonraki Adımlar

### Kısa Vadeli (Hemen Yapılacak)
1. **Font Dosyaları**: Inter font'ları indir ve assets/fonts/ klasörüne ekle
2. **Firebase Bağlantısı**: Kullanıcı `flutterfire configure` çalıştıracak
3. **Riverpod Providers**: State management ekle (başlangıç olarak Dashboard)
4. **Functional UI**: Butonlara işlevsellik ekle (quick add, focus timer vb.)

### Orta Vadeli (Bu Hafta)
1. **Auth Modülü**: Login/Register ekranları + Firebase Auth
2. **Task CRUD**: Firestore ile görev ekleme/düzenleme/silme
3. **Local Storage**: Drift ile offline cache kurulumu
4. **NLP Parser**: Basit regex ile görev parse (örn: "yarın 10:00 demo 60dk #sales")

### Uzun Vadeli (Gelecek Haftalar)
1. **OpenAI Integration**: API key management + NLP/habit analysis
2. **Adaptive Scheduler**: Akıllı zamanlama algoritması
3. **Focus Timer**: Countdown logic + bildirimler
4. **Daily Metrics**: Otomatik performans hesaplama

## Aktif Kararlar

### API Key Yönetimi
- **Karar**: Kullanıcı kendi OpenAI API key'ini sağlayacak
- **Sebep**: Maliyet kontrolü ve kullanıcı özerkliği
- **Implementasyon**: Settings ekranından key girişi, secure storage'da saklama

### Google Calendar Entegrasyonu
- **Karar**: Faz 2'ye ertelendi
- **Sebep**: MVP'de öncelik görev yönetimi ve temel AI özellikleri
- **Alternatif**: Şimdilik sadece uygulama içi takvim

### Offline-First Stratejisi
- **Karar**: drift (sqflite) + Firestore offline persistence
- **Sebep**: Kesintisiz kullanıcı deneyimi
- **Sync**: Background WorkManager/BGTaskScheduler

### UI Dili
- **Karar**: Japonca (ja)
- **Implementasyon**: flutter_localizations + l10n.yaml
- **Fallback**: İngilizce (gelecekte)

## Önemli Paternler

### State Management
- **Riverpod 2.5+** kullanılacak
- Feature-scoped providers
- AsyncNotifier ile async state
- Provider composition ile derived state

### Error Handling
- **Result<T>** pattern (Success/Failure)
- UI'da AsyncValue.when ile error display
- Logger ile structured logging

### Navigation
- **GoRouter** ile declarative routing
- Auth guard (login redirect)
- Deep linking desteği

## Önemli Kararlar ve Çözümler

### Build Runner Sorunu
- **Problem**: analyzer_plugin 0.12.0 ile analyzer 7.6.0 uyumsuz
- **Çözüm**: Entity'ler şimdilik basit class olarak oluşturuldu
- **Gelecek**: Flutter SDK güncellenince freezed migration yapılacak

### Firebase Stratejisi
- **Karar**: Yapılandırma dosyaları hazır, kullanıcı kendi projesini bağlayacak
- **Sebep**: Her kullanıcının kendi Firebase projesi olmalı (maliyet, izolasyon)
- **Adımlar**: `firebase login` → `firebase init` → `flutterfire configure`

### API Key Yönetimi
- **Karar**: OpenAI key kullanıcı tarafından sağlanacak (settings ekranından)
- **Güvenlik**: flutter_secure_storage ile şifrelenmiş saklama
- **Alternatif**: Cloud Functions proxy (gelecekte opsiyonel)

## Öğrenilenler

### Figma Tasarım Analizi
Ekran görüntülerinden çıkarılan UI gereksinimleri:

**1. Dashboard (Ana Ekran)**
- Bugün Tamamlanan: 0 (yeşil check icon)
- Planlanmış: 2 (mavi clock icon)
- Odak Skoru: 87/100 (mor target icon, progress bar)
- Odak Süresi: 3h (turuncu trend icon)
- Hızlı Görev Ekle: Doğal dil input alanı
- Günün İçgörüleri: AI önerileri kartı

**2. Görev Listesi**
- Görev kartları: Başlık, açıklama, süre, deadline, etiketler
- Renkli etiketler (chip style)
- Checkbox ile tamamlama
- Planlanmamış Görevler bölümü

**3. Odak Modu**
- Süre seçici: 15dk, 25dk, 45dk, 90dk (butonlar)
- Slider ile custom süre
- Başla butonu (büyük, vurgulu)
- Bildirim uyarısı metni

**4. Takvim Görünümü**
- Haftalık görünüm (Sal-Pzt)
- Saat dilimleri (8:00-19:00)
- Haftalık Takvim / Haftayı Planla toggle
- Boş slotlar için placeholder mesajı

**5. İçgörüler (Analytics)**
- Bugünün Performansı: Skor + açıklama
- Verimli Zaman Pencereleri: Zaman aralıkları + yüzde + etiketler
- Haftalık Trend: Çizgi grafik
- Odak Süreleri: Bar chart (günlük)

**6. AI Asistan**
- Chat interface
- Bot mesajı: Karşılama + öneriler
- Input alanı: "Bir soru sorun veya yardım isteyin..."
- Send butonu

### Renk Paleti (Tasarımdan)
- **Yeşil** (Emerald): Başarı, tamamlama (#10B981)
- **Mavi** (Sky): Planlama, takvim (#0EA5E9)
- **Mor** (Purple): Odak, hedef (#A855F7)
- **Turuncu** (Orange): Trend, uyarı (#F97316)
- **Kırmızı** (Red): Deadline, acil (#EF4444)
- **Gri** (Neutral): Baz renk (#6B7280, #F3F4F6)

### Tipografi
- **Başlıklar**: Semibold, 18-20pt
- **Gövde**: Regular, 14-16pt
- **Küçük metin**: 12pt (etiketler, timestamp)

## Teknik Kısıtlar

### Flutter Versiyonu
- Minimum: 3.24.0
- Dart: 3.5.0

### Platform Hedefleri
- Android: API 24+ (Android 7.0)
- iOS: 13.0+

### Firebase Limitler
- Firestore: 1 write/second per document
- Functions: 60 saniye timeout
- FCM: 500 notifications/day (free tier)

## Bilinen Sorunlar
- Henüz yok (proje başlangıcı)

## Notlar
- Tüm kod İngilizce yazılacak (değişken, fonksiyon isimleri)
- UI metinleri Japonca (l10n)
- Dökümanlar Türkçe (memory bank)
- Git commit mesajları İngilizce (conventional commits)

## Referanslar
- [Flutter Clean Architecture](https://resocoder.com/flutter-clean-architecture-tdd/)
- [Riverpod Documentation](https://riverpod.dev)
- [Firebase Flutter Setup](https://firebase.google.com/docs/flutter/setup)
- [Material Design 3](https://m3.material.io/)
