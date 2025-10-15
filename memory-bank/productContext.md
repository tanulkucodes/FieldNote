# Product Context - FieldNote

## Neden Bu Proje Var?
Mevcut görev yönetimi uygulamaları pasif listeler sunar - kullanıcı ne zaman, nasıl yapacağını kendisi düşünmek zorunda. FieldNote, **proaktif bir asistan** olarak:
- Görevleri otomatik planlar
- Kullanıcının çalışma alışkanlıklarını öğrenir
- Enerji seviyesine göre görev önerir
- Performansı ölçer ve iyileştirme önerileri sunar

## Çözülen Problemler

### 1. Bilişsel Yük
**Problem**: "Bu görevi ne zaman yapmalıyım?" kararı zihinsel enerji harcar.
**Çözüm**: Adaptive Scheduler otomatik slot önerir, kullanıcı sadece onaylar.

### 2. Gerçekçi Olmayan Planlar
**Problem**: Kullanıcılar süreleri yanlış tahmin eder, aşırı yüklenir.
**Çözüm**: AI geçmiş verilere göre gerçekçi süre tahmini yapar.

### 3. Farkındalık Eksikliği
**Problem**: "Bugün neden verimsiz geçti?" sorusuna yanıt yok.
**Çözüm**: Günlük performans analizi ve koçluk önerileri.

### 4. Rutin Keşfi
**Problem**: Kullanıcı kendi verimli zamanlarını bilmiyor.
**Çözüm**: Habit Graph ile "sen sabah 9-11 arası en verimlisin" gibi içgörüler.

## Nasıl Çalışır?

### Temel İş Akışı
```
1. Kullanıcı görevi ekler (metin/ses)
   ↓
2. NLP parse eder (tarih, saat, süre, etiket)
   ↓
3. AI süre/öncelik önerir
   ↓
4. Adaptive Scheduler takvime yerleştirir
   ↓
5. Focus Mode ile görev yapılır
   ↓
6. Günlük rapor ve iyileştirme önerileri
```

### Özellik Detayları

#### A) Görev Yönetimi
- **Hızlı Ekleme**: "Yarın 10:00 müşteri demo 45dk #sales" → parse edilir
- **Alt Görevler**: Büyük görevler parçalanır
- **Tekrarlayan Görevler**: RRULE desteği (her Pazartesi, ayın ilk Cuma vb.)
- **Etiketler & Projeler**: Bağlam bazlı gruplama

#### B) AI Alışkanlık Analizi
- **Habit Clustering**: Benzer görevleri gruplar (örn. "yazı işleri", "toplantılar")
- **Zaman Pencereleri**: "Derin çalışma: 09:30-11:30" gibi verimli slotlar
- **Enerji Profili**: Sabah/öğleden sonra/akşam enerji seviyeleri
- **Bağlam Anahtarlama**: Çok sık görev değiştirme uyarısı

#### C) Adaptive Scheduler
- **Kısıtlar**: Deadline, süre, öncelik, enerji, toplantılar, çalışma saatleri
- **Otomatik Yerleştirme**: Boşluklara akıllı slot önerileri
- **Çakışma Çözümü**: Örtüşen görevleri otomatik kaydırır
- **Sürükle-Bırak**: Manuel ayar için esnek UI

#### D) Focus Mode
- **Pomodoro/Flow**: 25dk veya 90dk oturumlar
- **Bildirim Susturma**: Odak sırasında tüm bildirimler kapalı
- **Hızlı Notlar**: Odak sırasında aklına gelen şeyleri kaydet
- **Enerji Takibi**: Düşük enerji algılanırsa kolay görev öner

#### E) Günlük/Haftalık Raporlama
- **Focus Score**: 0-100 arası odak kalitesi
- **Completion Rate**: Tamamlama oranı
- **Overdue Debt**: Gecikmiş görev borcu
- **Context Switch**: Bağlam atlama sayısı
- **AI Koçluk**: "Yarın sabah yazı işlerine odaklan" gibi öneriler

#### F) AI Asistan Chat
- **Görev Beyin Fırtınası**: "Blog yazısı nasıl parçalanır?"
- **Planlama Yardımı**: "Bu hafta nasıl planlamalıyım?"
- **E-posta Taslakları**: "Müşteriye teslim gecikmesi maili yaz"
- **Sistem Araçları**: task.create, schedule.proposeSlots gibi fonksiyonlar

## Kullanıcı Deneyimi Hedefleri

### Hız
- Görev ekleme < 5 saniye
- Haftalık planlama < 30 saniye
- Uygulama açılışı < 2 saniye (offline cache)

### Basitlik
- Minimal UI, beyaz alan bol
- Tek tuşla kritik aksiyonlar ("Haftayı Planla")
- Doğal dil, form doldurmak yok

### Güvenilirlik
- Offline-first, internet kesilse çalışır
- Veri kaybı yok (local + cloud sync)
- Tutarlı performans (60fps animasyonlar)

### Kişiselleştirme
- AI zamanla kullanıcıyı tanır
- Öneriler giderek daha isabetli olur
- Kullanıcı her zaman override edebilir (AI asistan, diktatör değil)

## Tasarım Prensipleri

### Görsel Dil
- **Minimal**: Gereksiz süsleme yok, fonksiyon öncelikli
- **Kontrast**: Açık/koyu tema, WCAG AA uyumlu
- **Renk Psikolojisi**:
  - Emerald (başarı/odak)
  - Amber (uyarı)
  - Crimson (hata/acil)
  - Nötr gri palet (baz)

### Tipografi
- **Font**: Inter/Manrope
- **Başlık**: Semibold, 18-24pt
- **Gövde**: Regular, 14-16pt
- **Satır Yüksekliği**: ≥ 1.4 (okunabilirlik)

### Mikro Etkileşimler
- Görev ekle → chip animasyonu
- Plan önerisi → pulse efekti
- Focus başlat → scale animasyonu
- Tamamlama → confetti (opsiyonel)

### Erişilebilirlik
- WCAG AA uyumlu
- Dinamik font boyutu
- TalkBack/VoiceOver desteği
- Hareket azaltma modu

## Rekabet Avantajı
| Özellik | FieldNote | Todoist | Notion | TickTick |
|---------|-----------|---------|--------|----------|
| AI Planlama | ✅ | ❌ | ❌ | Kısmi |
| Alışkanlık Analizi | ✅ | ❌ | ❌ | ❌ |
| Doğal Dil | ✅ | Kısmi | ❌ | Kısmi |
| Offline-First | ✅ | Kısmi | ❌ | ✅ |
| Focus Mode | ✅ | ❌ | ❌ | ✅ |
| Performans Analizi | ✅ | Kısmi | ❌ | Kısmi |

## Gelecek Vizyonu (Roadmap)
- **Q1 2026**: Team collaboration (paylaşımlı projeler)
- **Q2 2026**: Wearables entegrasyonu (Apple Watch)
- **Q3 2026**: Web versiyonu
- **Q4 2026**: AI Mentor Mode (uzun dönem koçluk)
