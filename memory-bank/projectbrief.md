# FieldNote - Proje Özeti

## Vizyon
"Düşünmeden planlayan" üretkenlik asistanı - Görev yönetimi, kişisel alışkanlık analizi ve takvim otomasyonunu birleştiren akıllı mobil uygulama.

## Temel Problem
Kullanıcılar görevlerini kaydediyor ancak üç kritik boşluk var:
1. **Farkındalık**: Ne, ne zaman, ne kadar sürer?
2. **Otomasyon**: Takvime yerleştirme, çakışma çözme
3. **Yansıma**: Ne işe yaradı, neyi geliştirmeli?

## Çözüm Yaklaşımı
"Zihni boşalt, sistemi eğit" - Görevleri sezgisel ekle, sistem geçmişten öğrenip otomatik önerilerde bulunsun, gün bittiğinde ölçülebilir geribildirim sağlasın.

## Hedef Kullanıcılar
- **Freelancer**: Proje/müşteri bazlı planlama, teslim tarihleri
- **Ekip lideri/PM**: Odak blokları, toplantı dengesi, haftalık kapasite
- **Öğrenci**: Ders/ödev planları, tekrar döngüleri
- **Bireysel**: Alışkanlık oluşturma, yaşam yönetimi

## Ayırt Edici Özellikler
1. **Habit Graph**: Görev davranış grafı ile rutin keşfi
2. **Adaptive Scheduler**: Akıllı planlayıcı ile otomatik zamanlama
3. **NLP Task Entry**: Doğal dille görev girişi ("yarın 10'da sunum hazırla")
4. **Performance Analytics**: Gün/hafta performans puanı ve mikro koçluk

## Teknoloji Stack
- **Frontend**: Flutter (Riverpod + Clean Architecture)
- **Backend**: Firebase (Auth, Firestore, Functions, FCM)
- **AI**: OpenAI GPT (NLP, habit analysis, scheduling)
- **Opsiyonel**: Google Calendar, Notion/Slack entegrasyonu

## Geliştirme Fazları

### Faz 1 - MVP (Şu An)
- ✅ Auth (Email/Password)
- ✅ Görev CRUD (offline-first)
- ✅ Basit NLP parse (local, sonra OpenAI)
- ✅ Temel dashboard
- ✅ Japonca UI

### Faz 2 - AI & Automation
- AI entegrasyonu (OpenAI)
- Adaptive Scheduler
- Focus Mode
- Daily Insights

### Faz 3 - Integrations
- Google Calendar sync
- Advanced analytics
- Team collaboration features

## Kısıtlar ve Kararlar
- **Dil**: UI Japonca, kod İngilizce, dökümanlar Türkçe
- **Platform**: Önce mobil (Android/iOS), sonra web
- **Offline-first**: Local cache + background sync zorunlu
- **API Keys**: Kullanıcı kendi anahtarlarını sağlayacak (OpenAI, Google)
- **Tasarım**: Figma tasarımlarına sadık kalınacak

## Başarı Metrikleri (KPI)
- Haftalık aktif kullanıcı (WAU)
- "Planla" özelliği kullanım oranı
- Focus oturum sayısı
- Tamamlama oranı
- AI öneri kabul/ret oranı
- NPS skoru
