# Öğrenci Beyanı

Bu belge, **EnGame** projesinin hocaya teslim öncesi resmi öğrenci 
beyanıdır. İki ana bölümden oluşur:

1. **İsterler Beyanı** — Hocanın belirlediği modüllerin gerçekleştirilme 
   durumu (proje gereksinim dökümanına göre)
2. **Ekip Üyeleri ve Katkıları** — Her ekip üyesinin somut katkısı

---

## 1. İsterler Beyanı

Aşağıdaki tablo, proje gereksinim dökümanında talep edilen modüllerin 
uygulamada gerçekleştirilip gerçekleştirilmediğini gösterir.

| İsterler Gerçekleştirildi | Öğrenci Beyanı |
|---|---|
| Kullanıcı Kayıt Modülü hazırladığınız yazılımda var mı? | **Evet** |
| Kelime ekleme modülü yazılımda var mı? | **Evet** |
| Kelime sorgulama modülü (test modülü) hazırladığınız yazılımda var mı? | **Evet** |
| Kelime sıklığı değiştirme Modülü hazırladığınız yazılımda var mı? | **Evet** |
| Analiz Rapor Modülü hazırladığınız yazılımda var mı? | **Evet** |
| Bulmaca Modülü (Wordle) | **Evet** |
| LLM Modülü (Word Chain) | **Evet** |

### Bonus

| Özellik | Durum |
|---|---|
| APK uzantısı ile mobil uygulama (+5 puan) | **Evet** ✅ |

### Opsiyonel olarak eklenen özellikler

Hocanın puansız olarak önerdiği opsiyonel özelliklerden uygulamaya 
eklenenler:

| Opsiyonel Özellik | Durum |
|---|---|
| Anlık Doğru ve Hatalı Soruları Görme | **Evet** ✅ |
| Soruların Şıkları Rastgele Değişsin | **Evet** ✅ |
| Her kelime için AI ile görsel oluşturulabilsin (Story 7'de uygulandı) | **Evet** ✅ |

---

## 2. Ekip Üyeleri ve Katkıları

### Burak Arap — Backend & Sistem Geliştirici

**Sorumluluk alanı:** Veritabanı tasarımı, Leitner algoritması, 
Wordle engine, AI entegrasyonları, tema sistemi, proje koordinasyonu.

**Yapılan çalışmalar:**

- **Veritabanı (SQLite)**
  - 5 tablolu şema tasarımı (Users, Folders, Words, WordSamples, Stories)
  - DatabaseHelper Singleton sınıfı (tüm CRUD operasyonları)
  - Migration sistemi (v1 → v5)

- **Güvenlik**
  - SHA-256 şifre hash'leme (crypto paketi)
  - Güvenlik sorusu sistemi ile şifre sıfırlama
  - Eski şifre doğrulamalı şifre değiştirme

- **Algoritmalar**
  - Leitner Sistemi (6 seviye, aralıklı tekrar)
  - Wordle Engine (duplicate letter logic destekli)
  - Deterministik quiz sıralama

- **AI Entegrasyonu (Story 7)**
  - Google Gemini API entegrasyonu (metin üretimi)
  - Pollinations.ai görsel üretimi servisi
  - Demo modu fallback

- **UI / Tema Sistemi**
  - Material 3 + Indigo seed color
  - Light + Dark mode (otomatik sistem ayarına uyum)
  - Poppins font (google_fonts)
  - SlideFadePageRoute, AnimatedPressButton
  - EngameLogo widget, Splash screen, App icon

- **Ekranlar**
  - Quiz ekranı (Klasik + Çoktan Seçmeli mod)
  - Wordle ekranı
  - Analiz ekranı (bar chart, line chart, PDF rapor)
  - Ayarlar ekranı (Hesap / Öğrenme / Uygulama bölümleri)
  - Şifremi Unuttum ekranı
  - Story 7 / AI Hikaye ekranları (Kelime Seçimi, Hikaye Sonuç, Geçmiş)

- **Koordinasyon**
  - Mimari kararlar ve bug tespiti
  - Kod review ve test
  - README + Wiki dökümantasyonu

---

### Didem Deniz Demiralp — Frontend Geliştirici

**Sorumluluk alanı:** Auth ekranları, ana menü, kelime ekleme, 
proje yönetim aracı, tasarım kararları.

**Yapılan çalışmalar:**

- **Auth Ekranları**
  - Login ekranı (form, validasyon, SnackBar feedback)
  - Register ekranı (form yapısı, güvenlik sorusu dropdown'ı)

- **Ana Menü**
  - Home ekranı (6 kartlı grid menü tasarımı)
  - Logout akışı

- **Kelime Yönetimi**
  - Kelime Ekleme ekranı (form alanları, regex validasyonu)
  - İlk taslak UI tasarımı

- **Proje Yönetimi**
  - Trello board kurulumu (kolon yapısı, kart şablonları)
  - Sprint planlama kartları

- **Tasarım Kararları**
  - Renk paleti seçimi
  - Genel UI/UX değerlendirmeleri

- **Test ve Geri Bildirim**
  - Kendi yazdığı ekranların manuel test edilmesi
  - Kullanıcı deneyimi açısından geri bildirim

---

## 3. Ortak Çalışmalar

- User Story analizleri ve sprint planlama
- Trello üzerinden iş takibi
- Kod review ve test süreçleri
- Bug raporlama ve çözüm tartışmaları
- Sunum hazırlığı ve demo videosu çekimi
- Teslim süreci

---

## 4. Çalışma Yöntemi

- **Metodoloji:** Scrum
- **Proje takip aracı:** Trello
- **Versiyon kontrol:** Git + GitHub
- **İletişim:** Yüz yüze + WhatsApp + ortak Trello board

İş bölümü esnek tutulmuş, ihtiyaca göre üyeler birbirine destek olmuştur.