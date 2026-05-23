<p align="center">
  <img src="screenshots/logo.png" width="80" alt="engame logo"/>
</p>

<h1 align="center">EnGame — Ekip Beyanı</h1>

<p align="center">
  <em>Hocaya teslim öncesi resmi öğrenci beyanı</em>
</p>

---

## 👥 1. Ekip Bilgileri

| İsim | Öğrenci No | Rol |
|---|:---:|---|
| Burak Arap | 242802071 | Backend + Koordinasyon |
| Didem Deniz Demiralp | 242802044 | Frontend |

---

## ✅ 2. İsterler Beyanı

| Gerçekleştirilen İster | Durum |
|---|:---:|
| Kullanıcı Kayıt Modülü | ✅ Evet |
| Kelime Ekleme Modülü | ✅ Evet |
| Kelime Sorgulama Modülü (Test / Quiz) | ✅ Evet |
| Kelime Sıklığı Değiştirme Modülü | ✅ Evet |
| Analiz Rapor Modülü | ✅ Evet |
| Bulmaca Modülü (Wordle) | ✅ Evet |
| LLM Modülü (Word Chain) | ✅ Evet |

### 🎁 Bonus

| Özellik | Durum |
|---|:---:|
| APK uzantısı ile mobil uygulama | ✅ Evet |

### ➕ Opsiyonel Eklenen Özellikler

| Opsiyonel Özellik | Durum |
|---|:---:|
| Anlık doğru/hatalı soruları görme | ✅ Evet |
| Soru şıklarının rastgele değişmesi | ✅ Evet |
| Her kelime için AI görsel üretimi (Story 7) | ✅ Evet |

---

## 👨‍💻 3. Ekip Üyeleri ve Katkıları

### Burak Arap — 242802071 — Backend & Sistem Geliştirici

**Sorumluluk alanı:** Veritabanı tasarımı, Leitner algoritması, Wordle engine, AI entegrasyonları, tema sistemi, proje koordinasyonu.

#### 🗄️ Veritabanı (SQLite)
- 5 tablolu şema tasarımı (Users, Folders, Words, WordSamples, Stories)
- `DatabaseHelper` Singleton sınıfı — tüm CRUD operasyonları
- Migration sistemi (v1 → v5)

#### 🔐 Güvenlik
- SHA-256 şifre hash'leme (`crypto` paketi)
- Güvenlik sorusu sistemi ile şifre sıfırlama
- Eski şifre doğrulamalı şifre değiştirme

#### 🧠 Algoritmalar
- Leitner Sistemi (6 seviye, aralıklı tekrar)
- Wordle Engine (duplicate letter logic destekli)
- Deterministik quiz sıralama

#### 🤖 AI Entegrasyonu (Story 7)
- Groq API entegrasyonu (metin üretimi)
- Pollinations.ai görsel üretimi servisi
- Demo modu fallback

#### 🎨 UI / Tema Sistemi
- Material 3 + Indigo seed color
- Light + Dark mode (otomatik sistem ayarına uyum)
- Poppins font, `SlideFadePageRoute`, `AnimatedPressButton`
- `EngameLogo` widget, Splash screen, App icon

#### 📱 Ekranlar
- Quiz ekranı (Klasik + Çoktan Seçmeli mod)
- Wordle ekranı
- Analiz ekranı (bar chart, line chart, PDF rapor)
- Ayarlar ekranı (Hesap / Öğrenme / Uygulama bölümleri)
- Şifremi Unuttum ekranı
- Story 7 / AI Hikaye ekranları (Kelime Seçimi, Hikaye Sonuç, Geçmiş)

#### 🗂️ Koordinasyon
- Mimari kararlar ve bug tespiti
- Kod review ve test
- README + ekip beyanı dökümantasyonu

---

### Didem Deniz Demiralp — 242802044 — Frontend Geliştirici

**Sorumluluk alanı:** Auth ekranları, ana menü, kelime ekleme, proje yönetim aracı, tasarım kararları.

#### 🔑 Auth Ekranları
- Login ekranı (form, validasyon, SnackBar feedback)
- Register ekranı (form yapısı, güvenlik sorusu dropdown'ı)

#### 🏠 Ana Menü
- Home ekranı (6 kartlı grid menü tasarımı)
- Logout akışı

#### 📝 Kelime Yönetimi
- Kelime Ekleme ekranı (form alanları, regex validasyonu)
- İlk taslak UI tasarımı

#### 📋 Proje Yönetimi
- Trello board kurulumu (kolon yapısı, kart şablonları)
- Sprint planlama kartları

#### 🎨 Tasarım Kararları
- Renk paleti seçimi
- Genel UI/UX değerlendirmeleri

#### 🧪 Test ve Geri Bildirim
- Kendi yazdığı ekranların manuel test edilmesi
- Kullanıcı deneyimi açısından geri bildirim

---

## 🤝 4. Ortak Çalışmalar

- User Story analizleri ve sprint planlama
- Trello üzerinden iş takibi
- Kod review ve test süreçleri
- Bug raporlama ve çözüm tartışmaları
- Demo videosu çekimi ve teslim süreci

---

## ⚙️ 5. Çalışma Yöntemi

| Alan | Araç / Yöntem |
|---|---|
| Metodoloji | Scrum |
| Proje takip | Trello |
| Versiyon kontrol | Git + GitHub |
| CI/CD | GitHub Actions + SonarCloud |
| İletişim | Yüz yüze + WhatsApp + Trello |
