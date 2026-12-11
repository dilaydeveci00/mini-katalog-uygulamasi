# Mini Katalog Uygulaması

**Mini Katalog Uygulaması**, kullanıcıların teknoloji ürünlerini kategorilere göre inceleyebildiği, ürün arayabildiği, ürün detaylarını görüntüleyebildiği ve simülasyon amaçlı sepete ekleyebildiği Flutter ile geliştirilmiş bir Android mobil katalog uygulamasıdır.

Bu proje, Flutter mobil uygulama geliştirme eğitim programının final projesi olarak **ekstra üçüncü parti paket kullanılmadan** yalnızca Flutter SDK ve Dart standart kütüphaneleri ile geliştirilmiştir.

---

## Kullanılan Teknolojiler

- **Flutter SDK** (`material.dart` / Material Design 3)
- **Dart SDK** (`dart:io`, `dart:convert`, `flutter/services.dart`)
- **Visual Studio Code**
- **Android Studio & Android Emulator** (Pixel 8 – Android 15 / API 35)
- **Veri Kaynakları (Eğitim & Demo Amaçlı):**
  - Ürün API'si: `https://wantapi.com/products.php`
  - Banner Görseli: `https://wantapi.com/assets/banner.png`
  - Çevrimdışı / Hata Durumu Yedeği: `assets/data/urunler.json` ve `assets/images/banner.png`

> **Not:** Eğitim yönergesi gereği `pub.dev` üzerinden ekstra üçüncü parti paket yüklenmemiştir.

---

## Kullanılan Flutter ve Dart Sürümü

- **Flutter:** `3.50.3` (`stable` kanalı)
- **Dart:** `3.14.3`
- **Android SDK:** `36.0.0` (Hedef Emülatör: Android 15 / API 35)

---

## Proje Özellikleri

- **Ana Sayfa (`AnaSayfa`):** Uygulama başlığı, kampanya banner görseli, arama çubuğu, yatay kategori filtreleri, öne çıkan ürünler vitrini, tüm ürünlere erişim bağlantıları ve canlı adet rozetli sepet ikonu.
- **Ürün Listesi (`UrunListesiSayfasi`):** Ekran boyutuna duyarlı `GridView.builder` kart tasarımı, canlı metin araması, kategori filtreleme, sonuç sayacı, yükleniyor / hata / boş liste ekranları ve aşağı çekerek yenileme.
- **Ürün Detayı (`UrunDetaySayfasi`):** `Navigator.push`, `Navigator.pop`, `MaterialPageRoute` ve `Route Arguments` ile seçili ürün bilgilerinin aktarımı; büyük ürün görseli, kategori ve stok rozeti, Türkçe ürün açıklaması, Türkçe teknik özellik kartları ve **Sepete Ekle** aksiyonu.
- **Sepet Simülasyonu (`SepetSayfasi`):** `StatefulWidget` ve `setState` tabanlı durum yönetimi; aynı ürün eklendiğinde miktar artırma, `+` / `-` ile adet güncelleme, sepetten çıkarma, dinamik toplam tutar hesabı, boş sepet görünümü ve eğitim amaçlı simülasyon onay diyaloğu.
- **Tamamen Türkçe Kod ve Arayüz:** Sınıf, fonksiyon, metot ve değişken isimleri Türkçe; tüm ürün açıklamaları ve güncel Türk Lirası (`₺`) fiyatları Türkçe arayüzle uyumludur.
- **Soft Pastel Tema ve Özel Uygulama İkonu:** Göz yormayan sıcak krem ve yumuşak slate-mavi tasarım dili ile projeye özel Android uygulama başlatıcı ikonu.
- **Otomatik Testler:** Veri modeli, arama/filtreleme, navigasyon, sepet durumu ve çoklu cihaz boyutu (`360x640`, `412x915`, `800x1280`) testleri (`15/15` başarılı).

---

## Proje Klasör Yapısı

```text
mini_katalog_uygulamasi/
├── assets/
│   ├── data/
│   │   └── urunler.json                 # Çevrimdışı yedek JSON ürün verisi
│   └── images/
│       ├── banner.png                   # Yerel banner görseli yedeği
│       └── uygulama_ikonu.png           # Özel uygulama ikonu kaynağı
├── lib/
│   ├── main.dart                        # Giriş noktası, tema, rotalar ve sepet state'i
│   ├── sabitler/
│   │   ├── rota_sabitleri.dart          # Named Routes sayfa yolları
│   │   ├── uygulama_metinleri.dart      # Türkçe arayüz metinleri ve API adresleri
│   │   ├── uygulama_renkleri.dart       # Soft pastel renk paleti sabitleri
│   │   └── urun_yerellestirme.dart      # API ürünleri için Türkçe içerik ve TL fiyat eşlemesi
│   ├── modeller/
│   │   ├── urun_modeli.dart             # UrunModeli (fromJson / toJson)
│   │   └── sepet_urunu_modeli.dart      # SepetUrunuModeli
│   ├── servisler/
│   │   ├── urun_servisi.dart            # Canlı API ve yerel JSON veri okuma servisi
│   │   └── sepet_saglayici.dart         # Sepet state paylaşım katmanı (InheritedWidget)
│   ├── bilesenler/
│   │   ├── arama_cubugu.dart            # Yeniden kullanılabilir arama çubuğu
│   │   ├── kategori_etiketi.dart        # İkonlu kategori filtreleme çipi
│   │   ├── sepet_ikonu_butonu.dart      # Canlı adet rozetli sepet ikonu
│   │   └── urun_karti.dart              # GridView için ürün kartı bileşeni
│   └── sayfalar/
│       ├── ana_sayfa.dart               # Ana Sayfa ekranı
│       ├── urun_listesi_sayfasi.dart    # Ürün Listesi ekranı
│       ├── urun_detay_sayfasi.dart      # Ürün Detay ekranı
│       └── sepet_sayfasi.dart           # Sepet ekranı (Dolu ve boş durum)
├── screenshots/                         # Android Emulator ekran görüntüleri
├── test/                                # Birim ve widget testleri
├── pubspec.yaml                         # Proje bağımlılıkları ve asset tanımları
└── README.md                            # Proje dokümantasyonu
```

---

## Kurulum Adımları

1. **Projeyi bilgisayarınıza klonlayın:**
   ```bash
   git clone https://github.com/<kullanici-adiniz>/mini-katalog-uygulamasi.git
   cd mini-katalog-uygulamasi
   ```

2. **Flutter kurulumunu doğrulayın:**
   ```bash
   flutter doctor
   ```

3. **Proje bağımlılıklarını indirin:**
   ```bash
   flutter pub get
   ```

---

## Uygulamanın Çalıştırılması

1. Android Studio **Virtual Device Manager** üzerinden bir Android Emulator başlatın (veya USB hata ayıklama açık bir Android cihaz bağlayın).
2. Bağlı cihazı doğrulayın:
   ```bash
   flutter devices
   ```
3. Uygulamayı çalıştırın:
   ```bash
   flutter run
   ```
4. İsteğe bağlı olarak otomatik testleri çalıştırmak için:
   ```bash
   flutter test
   ```

---

## Uygulama Ekran Görüntüleri

| Ana Sayfa | Ürün Listesi | Ürün Detayı | Sepet |
| :---: | :---: | :---: | :---: |
| ![Ana Sayfa](screenshots/ana_sayfa.png) | ![Ürün Listesi](screenshots/urun_listesi.png) | ![Ürün Detayı](screenshots/urun_detay.png) | ![Sepet](screenshots/sepet.png) |
