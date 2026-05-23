<p align="center">
  <img src="docs/screenshots/logo.png" width="120" alt="engame logo"/>
</p>

<h1 align="center">EnGame</h1>

<p align="center">
  <em>İngilizce öğrenmenin oyunlaşmış hali</em>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white" alt="Flutter"/>
  <img src="https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white" alt="Dart"/>
  <img src="https://img.shields.io/badge/SQLite-Local-003B57?logo=sqlite&logoColor=white" alt="SQLite"/>
  <img src="https://img.shields.io/badge/Material-3-757575?logo=materialdesign&logoColor=white" alt="Material 3"/>
  <img src="https://github.com/nijelouss/english_word_app/actions/workflows/build.yml/badge.svg" alt="CI"/>
</p>

> Üniversite dönem projesi olarak geliştirilen bu uygulama, İngilizce kelime öğrenmeyi oyunlaştırarak daha kalıcı hale getirmeyi hedefliyor. Sıkıcı ezber listelerinin yerine, bilimsel bir tekrarlama sistemi ve yapay zekâ destekli hikayeler koyuyoruz.

---

## Neden EnGame?

Bir kelimeyi bir kez görmek onu öğretmez. Beyin, bir bilgiyi uzun vadeli belleğe taşımak için o bilgiyle **doğru aralıklarla** tekrar karşılaşmak zorunda — buna **aralıklı tekrar (spaced repetition)** deniyor. EnGame, bu prensibi **Leitner Sistemi** ile hayata geçiriyor: her doğru bildiğinde kelime bir sonraki "kutuya" geçiyor ve daha uzun süre sonra tekrar karşına çıkıyor. Yanlış bilirsen başa dönüyor.

Öğrenmeyi biraz daha eğlenceli kılmak için Wordle oyunu ve AI hikaye üretici de eklendi — çünkü öğrendiğin kelimeleri bağlam içinde görmek, onları gerçekten içselleştirmenin en iyi yollarından biri.

---

## 🎬 Demo Videosu

<p align="center">
  <a href="https://youtu.be/-UkLL9lJN28" target="_blank">
    <img src="https://img.youtube.com/vi/-UkLL9lJN28/maxresdefault.jpg"
         alt="EnGame Demo Videosu"
         width="600"
         style="border-radius:8px"/>
  </a>
</p>

<p align="center">
  <a href="https://youtu.be/-UkLL9lJN28">▶ YouTube'da izle</a>
</p>

---

## Ekran Görüntüleri

| Giriş | Kayıt |
|:---:|:---:|
| ![Login](docs/screenshots/login.jpeg) | ![Register](docs/screenshots/register.jpeg) |

| Ana Menü | Kelime Ekleme | Ayarlar |
|:---:|:---:|:---:|
| ![Home](docs/screenshots/home.jpeg) | ![Add Word](docs/screenshots/add_word.jpeg) | ![Settings](docs/screenshots/settings.jpeg) |

| Günlük Sınav | Wordle | Analiz |
|:---:|:---:|:---:|
| ![Quiz](docs/screenshots/quiz.jpeg) | ![Wordle](docs/screenshots/wordle.jpeg) | ![Analysis](docs/screenshots/analysis.jpeg) |

| Hikaye — Kelime Seç | Hikaye — Sonuç |
|:---:|:---:|
| ![Word Selection](docs/screenshots/word_selection.jpeg) | ![Story Result](docs/screenshots/story_result.jpeg) |

---

## Özellikler

### Kullanıcı Yönetimi
Kayıt, giriş ve şifremi unuttum ekranları ile çok kullanıcılı yapı desteklenir. Parolalar SHA-256 ile hashlenerek SQLite'a kaydedilir.

### Kelime Yönetimi
Uygulama tamamen **yerel ve çevrimdışı** çalışır. Her kelime için İngilizce ad, Türkçe karşılığı, birden fazla örnek cümle ve bir görsel eklenebilir. Kelimeler cihaz üzerindeki SQLite veritabanına kaydedilir.

### Leitner Sistemi ile Akıllı Tekrar
Bir kelimeyi gerçekten öğrenmek için o kelimeyi **6 farklı zaman aralığında üst üste doğru bilmek** gerekir. Her doğru bilişten sonra bir sonraki sınav tarihi otomatik belirlenir; yanlış bilinen kelime 1. kutuya geri döner:

| Kutu | Doğru biliş | Bir sonraki tekrar |
|:----:|:-----------:|:-----------------:|
| 1 | 1. kez | 1 gün sonra |
| 2 | 2. kez | 1 hafta sonra |
| 3 | 3. kez | 1 ay sonra |
| 4 | 4. kez | 3 ay sonra |
| 5 | 5. kez | 6 ay sonra |
| 6 | 6. kez | 1 yıl sonra → **Öğrenildi ✓** |

### Günlük Sınav
Bugün tekrar zamanı gelen kelimeler otomatik olarak listelenir. Günlük toplam soru sayısı Ayarlar ekranından değiştirilebilir (varsayılan: 10). İki sınav modu vardır:

- **Klasik Mod** — Kelimeyi göster → "Bildim" veya "Bilemedim" işaretle
- **Çoktan Seçmeli Mod** — 4 şıktan doğru karşılığı seç (1 doğru + 3 rastgele yanlış)

Yanlış cevap verildiğinde doğru cevap kısaca vurgulanır, böylece kullanıcı öğrenme fırsatını kaçırmaz.

### Wordle Oyunu
Öğrenilen kelimelerden rastgele biri seçilir ve klasik Wordle formatında tahmin edilmeye çalışılır. Yeşil: doğru harf-doğru konum, sarı: doğru harf-yanlış konum.

### AI Hikaye Üretici (Word Chain)
Kelime listenden birkaç kelime seçip LLM'e gönderiyorsun; model bu kelimeleri kullanarak İngilizce kısa bir hikaye yazıyor, Türkçe'ye çeviriyor ve Pollinations.ai üzerinden hikayeye uygun bir görsel üretiyor. Üretilen görsel ve hikaye uygulama içinde kaydedilir; PDF olarak dışa aktarılıp paylaşılabilir.

### Analiz Ekranı
Grafikler aracılığıyla kelime öğrenme hızı, sınav başarı oranı ve Leitner kutularındaki dağılım görüntülenebilir. Rapor PDF olarak dışa aktarılabilir.

### Ayarlar
Günlük soru limiti, uygulama teması (açık/koyu/sistem) ve hesap yönetimi (şifre değiştirme, veri sıfırlama, hesap silme) bu ekrandan yapılır.

---

## Kullanıcı Hikayeleri (User Stories)

| Story | Konu |
|---|---|
| **Story 1** | Kullanıcı yönetimi — kayıt, giriş, şifremi unuttum |
| **Story 2** | Kelime ekleme — İngilizce/Türkçe, örnek cümleler, resim |
| **Story 3** | Sınav ve Leitner algoritması — 6 sefer tekrar sistemi |
| **Story 4** | Ayarlar — günlük kelime limiti, tema, hesap yönetimi |
| **Story 5** | Analiz raporu — grafikler ve PDF dışa aktarım |
| **Story 6** | Wordle — öğrenilen kelimelerle bulmaca oyunu |
| **Story 7** | Word Chain — LLM hikaye + AI görsel üretimi |

---

## Teknik Yapı

```
lib/
├── core/               # Tema, animasyonlar, global bileşenler
├── database/           # SQLite veritabanı katmanı (DatabaseHelper)
├── features/
│   └── word_chain/     # Hikaye üretimi (LLM + Pollinations)
│       ├── data/       # Servisler: GeminiService, ImageStorageService
│       ├── models/     # Story modeli
│       └── screens/    # Kelime seçimi, sonuç, geçmiş ekranları
├── game/               # Wordle engine (checkWordleGuess)
└── screens/
    ├── auth/           # Giriş, kayıt, şifremi unuttum
    ├── home/           # Ana menü
    ├── quiz/           # Günlük sınav
    ├── wordle/         # Wordle oyun ekranı
    ├── analysis/       # İstatistik grafikleri
    ├── word/           # Kelime ekleme
    └── settings/       # Ayarlar
```

**Kullanılan başlıca teknolojiler:**

| Paket | Kullanım amacı |
|---|---|
| `sqflite` | Yerel SQLite veritabanı |
| `groq_ai` | LLM ile hikaye üretimi |
| `fl_chart` | Analiz grafikleri |
| `pdf` + `printing` | Hikaye & analiz PDF dışa aktarma |
| `flutter_dotenv` | API anahtarı yönetimi |
| `crypto` | Parola hashing (SHA-256) |
| `shared_preferences` | Tema tercihi gibi kalıcı ayarlar |

---

## 📊 Kod Kalitesi — SonarCloud

Proje, her `main` branch push'unda otomatik olarak **SonarCloud** ile analiz edilmektedir. GitHub Actions pipeline; Flutter bağımlılıklarını kurar, testleri coverage raporuyla çalıştırır ve sonuçları SonarCloud'a iletir.

![SonarCloud Dashboard](docs/screenshots/sonarqube.png)

---

## Kurulum

**Gereksinimler:** Flutter SDK ≥ 3.11, Dart ≥ 3.0

```bash
# Repoyu klonla
git clone https://github.com/nijelouss/english_word_app.git
cd english_word_app

# Bağımlılıkları yükle
flutter pub get

# .env dosyasını oluştur ve API anahtarını ekle
echo "GROQ_API_KEY=senin_anahtarin" > .env

# Uygulamayı başlat
flutter run
```

> API anahtarı olmadan uygulama çalışır; yalnızca hikaye üretme özelliği devre dışı kalır.

---

## 👥 Ekip

| İsim | Öğrenci No | Rol | Katkı |
|---|:---:|---|---|
| Burak Arap | 242802071 | Backend + Koordinasyon | Veritabanı, Leitner sistemi, Wordle engine, hikaye backend, tema sistemi |
| Didem Deniz Demiralp | 242802044 | Frontend | Auth ekranları, ana menü, kelime ekleme UI |

Detaylı ekip beyanı için [ekip-beyani.md](docs/ekip-beyani.md) dosyasına bakınız.

---

## 📋 Proje Yönetimi

Proje **Scrum metodolojisi** ile **Trello board** üzerinden yönetildi.
Her User Story bir kart olarak işlendi, kartların altına acceptance criteria checklist'leri eklendi.

### Süreç Boyunca Board

![Trello - Süreç](docs/screenshots/trello1.png)

### Final Durum

![Trello - Final](docs/screenshots/trello3.png)

### Kart Detayı Örneği

![Trello - Kart Detayı](docs/screenshots/trello2.png)

---

## 📜 Lisans

Bu proje **eğitim amaçlıdır**. Üniversite dönem projesi kapsamında geliştirilmiştir.

Kullanılan üçüncü taraf paketlerin lisansları kendilerine aittir.

---

## 🙏 Teşekkür

- **Material Design 3** — Tema sistemi
- **Pollinations.ai** — Ücretsiz görsel API
- **Groq.ai** — Hikaye üretimi
- **fl_chart** — Grafik kütüphanesi
- **SonarCloud** — Statik kod analizi
- **Dersimiz hocasına** — Proje yönlendirmesi için
