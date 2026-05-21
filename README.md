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
</p>

> Üniversite dönem projesi olarak geliştirilen bu uygulama, İngilizce kelime öğrenmeyi oyunlaştırarak daha kalıcı hale getirmeyi hedefliyor. Sıkıcı ezber listelerinin yerine, bilimsel bir tekrarlama sistemi ve yapay zekâ destekli hikayeler koyuyoruz.

---

## Neden EnGame?

Bir kelimeyi bir kez görmek onu öğretmez. Beyin, bir bilgiyi uzun vadeli belleğe taşımak için o bilgiyle **doğru aralıklarla** tekrar karşılaşmak zorunda — buna **aralıklı tekrar (spaced repetition)** deniyor. EnGame, bu prensibi **Leitner Sistemi** ile hayata geçiriyor: her doğru bildiğinde kelime bir sonraki "kutuya" geçiyor ve daha uzun süre sonra tekrar karşına çıkıyor. Yanlış bilirsen başa dönüyor.

Öğrenmeyi biraz daha eğlenceli kılmak için Wordle oyunu ve AI hikaye üretici de eklendi — çünkü öğrendiğin kelimeleri bağlam içinde görmek, onları gerçekten içselleştirmenin en iyi yollarından biri.

---

## Ekran Görüntüleri

| Giriş | Ana Menü | Günlük Sınav |
|:---:|:---:|:---:|
| ![Login](docs/screenshots/login.png) | ![Home](docs/screenshots/home.png) | ![Quiz](docs/screenshots/quiz.png) |

| Wordle | AI Hikaye | Analiz |
|:---:|:---:|:---:|
| ![Wordle](docs/screenshots/wordle.png) | ![Story](docs/screenshots/story.png) | ![Analysis](docs/screenshots/analysis.png) |

---

## Özellikler

### Kelime Yönetimi
Uygulama tamamen **yerel ve çevrimdışı** çalışır. Kelimeler cihaz üzerindeki SQLite veritabanına kaydedilir. Her kelime için Türkçe karşılık, örnek cümle ve görsel eklenebilir.

### Leitner Sistemi ile Akıllı Tekrar
Kelimeler 6 kutulu bir sistemde ilerlenir. Her başarılı bilişten sonra bir sonraki sınav tarihi otomatik belirlenir:

| Kutu | Başarılı biliş sayısı | Bir sonraki tekrar |
|:----:|:---------------------:|:-----------------:|
| 1 | 1. kez | 1 gün sonra |
| 2 | 2. kez | 1 hafta sonra |
| 3 | 3. kez | 1 ay sonra |
| 4 | 4. kez | 3 ay sonra |
| 5 | 5. kez | 6 ay sonra |
| 6 | 6. kez | Öğrenildi ✓ |

Yanlış bilinen kelimeler 1. kutuya geri döner.

### Günlük Sınav
Bugün tekrar zamanı gelen kelimeler otomatik olarak listelenir. İki sınav modu vardır:

- **Klasik Mod** — Kelimeyi göster → "Bildim" veya "Bilemedim" işaretle
- **Çoktan Seçmeli Mod** — 4 şıktan doğru karşılığı seç (1 doğru + 3 rastgele yanlış)

Yanlış cevap verildiğinde doğru cevap kısaca vurgulanır, böylece kullanıcı öğrenme fırsatını kaçırmaz. Günlük yeni kelime limiti Ayarlar ekranından değiştirilebilir (varsayılan: 10).

### Wordle Oyunu
Öğrendiğin kelimelerden rastgele biri seçilir ve klasik Wordle formatında tahmin etmeye çalışırsın. Standart Wordle kuralları geçerlidir: yeşil doğru harf-doğru konum, sarı doğru harf-yanlış konum.

### AI Hikaye Üretici
Kelime listenden birkaç kelime seçip Google Gemini'ye gönderiyorsun; Gemini bu kelimeleri kullanarak İngilizce kısa bir hikaye yazıyor, Türkçe'ye çeviriyor ve Pollinations.ai üzerinden hikayeye uygun bir görsel üretiyor. Sonucu PDF olarak kaydedip paylaşabilirsin.

### Analiz Ekranı
Grafikler aracılığıyla hangi kelimeleri ne hızda öğrendiğini, sınav başarı oranını ve Leitner kutularındaki dağılımını görebilirsin.

---

## Kullanıcı Hikayeleri (User Stories)

Proje 7 User Story üzerine kurulmuştur:

| Story | Konu | Puan |
|---|---|:---:|
| **Story 1** | Kullanıcı yönetimi (kayıt, giriş, şifremi unuttum) | 5p |
| **Story 2** | Kelime ekleme (text + örnek cümle + resim) | 5p |
| **Story 3** | Sınav ve Leitner algoritması (klasik + çoktan seçmeli) | 10p |
| **Story 4** | Ayarlar (günlük limit, tema, hesap yönetimi) | 5p |
| **Story 5** | Analiz raporu (grafikler + PDF dışa aktarım) | 5p |
| **Story 6** | Wordle oyunu (öğrenilen kelimelerle) | 15p |
| **Story 7** | AI Hikaye üretici (Gemini + Pollinations.ai) | 5p |

Her Story için detaylı açıklama [Wiki](../../wiki) sayfalarındadır.

---

## Teknik Yapı

```
lib/
├── core/               # Tema, animasyonlar, global bileşenler
├── database/           # SQLite veritabanı katmanı (DatabaseHelper)
├── features/
│   └── word_chain/     # Hikaye üretimi (Gemini + Pollinations)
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
| `google_generative_ai` | Gemini ile hikaye üretimi |
| `fl_chart` | Analiz grafikleri |
| `pdf` + `printing` | Hikaye PDF dışa aktarma |
| `flutter_dotenv` | API anahtarı yönetimi |
| `crypto` | Parola hashing (SHA-256) |
| `shared_preferences` | Tema tercihi gibi kalıcı ayarlar |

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
echo "GEMINI_API_KEY=senin_anahtarin" > .env

# Uygulamayı başlat
flutter run
```

> Gemini API anahtarı olmadan uygulama çalışır; yalnızca hikaye üretme özelliği devre dışı kalır.

---

## 🎬 Demo Videosu

 `docs/demo_video.mp4` lokal olarak izlenebilir.

---

## 👥 Ekip

| İsim | Rol | Katkı |
|---|---|---|
| Burak Arap 242802071| Backend + Koordinasyon | Veritabanı, Leitner sistemi, Wordle engine, hikaye backend, tema sistemi |
| Didem Deniz Demiralp | Frontend | Auth ekranları, ana menü, kelime ekleme UI |

Detaylı ekip beyanı için [ekip-beyani.md](docs/ekip-beyani.md) dosyasına bakınız.

---

## 📊 Proje Yönetimi

Proje **Scrum metodolojisi** ile **Trello board** üzerinden yönetildi. 
Her User Story bir kart olarak işlendi, kartların altına 
acceptance criteria checklist'leri eklendi.

### Süreç Boyunca Board

Proje ortasındaki ilerleme durumu — bazı story'ler Done'a taşınırken 
bazıları hala yapılma aşamasında:

![Trello - Süreç](docs/screenshots/trello1.png)

### Final Durum

Tüm story'lerin tamamlandığı final görünüm:

![Trello - Final](docs/screenshots/trello3.png)

### Kart Detayı Örneği

Story bazlı kartların içinde açıklama, etiket ve checklist yapısı:

![Trello - Kart Detayı](docs/screenshots/trello2.png)

Detaylı süreç ve sprint planı için [Wiki](../../wiki) sayfalarına bakınız.

---

## 📜 Lisans

Bu proje **eğitim amaçlıdır**. Üniversite dönem projesi kapsamında geliştirilmiştir.

Kullanılan üçüncü taraf paketlerin lisansları kendilerine aittir.

---

## 🙏 Teşekkür

- **Material Design 3** — Tema sistemi
- **Pollinations.ai** — Ücretsiz görsel API
- **Google Gemini** — Hikaye üretimi
- **fl_chart** — Grafik kütüphanesi
- **Dersimiz hocasına** — Proje yönlendirmesi için
