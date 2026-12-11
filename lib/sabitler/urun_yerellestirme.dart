import '../modeller/urun_modeli.dart';

class YerelUrunVerisi {
  const YerelUrunVerisi({
    this.urunAdi,
    required this.kisaAciklama,
    required this.urunAciklamasi,
    required this.tlFiyat,
    required this.ozellikler,
  });

  final String? urunAdi;
  final String kisaAciklama;
  final String urunAciklamasi;
  final double tlFiyat;
  final Map<String, String> ozellikler;
}

class UrunYerellestirme {
  UrunYerellestirme._();

  static const double varsayilanDolarKuru = 42.0;

  static const Map<int, YerelUrunVerisi> _urunHaritasi = {
    1: YerelUrunVerisi(
      kisaAciklama: 'Titanyum kasa. Çok güçlü. Çok hafif. Çok Pro.',
      urunAciklamasi:
          'iPhone 15 Pro, uzay sınıfı titanyum tasarımıyla hem daha hafif hem de son derece dayanıklıdır. Yeni nesil A17 Pro işlemcisi sayesinde yüksek grafik performansı ve verimlilik sunar. Özelleştirilebilir Eylem Düğmesi ve 48 MP ana kamera sistemi ile her ışıkta profesyonel çekimler yapabilirsiniz.',
      tlFiyat: 69999,
      ozellikler: {
        'İşlemci': 'A17 Pro',
        'Malzeme': 'Titanyum',
        'Kamera': '48 MP Ana',
      },
    ),
    2: YerelUrunVerisi(
      kisaAciklama: 'Yeni kamera. Yeni tasarım. Renkli şıklık.',
      urunAciklamasi:
          'iPhone 15, renklendirilmiş arka camı ve yuvarlatılmış alüminyum kasasıyla modern bir görünüm sunar. Dinamik Ada özelliği bildirimleri ve canlı etkinlikleri kolayca takip etmenizi sağlar. 48 MP ana kamera, A16 Bionic çip ve USB-C bağlantısı ile günlük kullanımda yüksek performans verir.',
      tlFiyat: 54999,
      ozellikler: {
        'İşlemci': 'A16 Bionic',
        'Malzeme': 'Alüminyum',
        'Kamera': '48 MP Ana',
      },
    ),
    3: YerelUrunVerisi(
      kisaAciklama: 'Büyük ekran. Gün boyu süren güçlü pil ömrü.',
      urunAciklamasi:
          'iPhone 15 Plus, geniş 6.7 inç Super Retina XDR ekranı ile video izleme, oyun ve günlük işler için ferah bir deneyim sunar. Yüksek pil kapasitesi gün boyu kesintisiz kullanım sağlarken A16 Bionic işlemcisi ve gelişmiş kamera sistemiyle her anı net biçimde yakalar.',
      tlFiyat: 61999,
      ozellikler: {
        'İşlemci': 'A16 Bionic',
        'Ekran': '6.7 inç',
        'Pil': 'Gün Boyu',
      },
    ),
    4: YerelUrunVerisi(
      kisaAciklama: 'Dengeli performans ve şık tasarım bir arada.',
      urunAciklamasi:
          'iPhone 14, parlak 6.1 inç OLED ekranı, hızlı A15 Bionic işlemcisi ve düşük ışıkta etkileyici sonuçlar veren çift kamera sistemiyle güvenilir bir akıllı telefon deneyimi sunar. Dayanıklı Ceramic Shield ön yüzeyi ve suya dayanıklı yapısıyla uzun ömürlüdür.',
      tlFiyat: 46999,
      ozellikler: {
        'İşlemci': 'A15 Bionic',
        'Ekran': '6.1 inç',
        'Kamera': 'Çift Kamera',
      },
    ),
    5: YerelUrunVerisi(
      kisaAciklama: 'Kompakt boyut, yüksek hız ve klasik kullanım.',
      urunAciklamasi:
          'iPhone SE, tek elle rahatça kullanılabilen 4.7 inç kompakt tasarımının içinde güçlü A15 Bionic işlemciyi barındırır. Hızlı ve güvenli Touch ID parmak izi okuyucusu, 5G desteği ve akıcı performansıyla pratik bir akıllı telefon arayanlar için idealdir.',
      tlFiyat: 28999,
      ozellikler: {
        'İşlemci': 'A15 Bionic',
        'Ekran': '4.7 inç',
        'Güvenlik': 'Touch ID',
      },
    ),
    6: YerelUrunVerisi(
      kisaAciklama: 'Zirve performans. Profesyoneller için tasarlandı.',
      urunAciklamasi:
          'MacBook Pro 16 inç, M3 Max çipi ile yazılım geliştirme, 3B tasarım ve yüksek çözünürlüklü video kurgu işlemlerini zahmetsizce gerçekleştirir. Liquid Retina XDR ekranı olağanüstü kontrast sunarken 22 saate varan pil ömrüyle her yerde üretken kalmanızı sağlar.',
      tlFiyat: 114999,
      ozellikler: {
        'İşlemci': 'M3 Max',
        'Ekran': 'Liquid Retina XDR',
        'Pil': '22 Saat',
      },
    ),
    7: YerelUrunVerisi(
      kisaAciklama: 'Taşınabilir gövdede üst düzey Pro gücü.',
      urunAciklamasi:
          'MacBook Pro 14 inç, M3 Pro işlemcisi ve canlı 14.2 inç Liquid Retina XDR ekranıyla taşınabilirlik ile profesyonel gücü bir araya getirir. HDMI, SDXC kart yuvası ve Thunderbolt bağlantı noktaları sayesinde ekstra adaptöre ihtiyaç duymadan çalışabilirsiniz.',
      tlFiyat: 79999,
      ozellikler: {
        'İşlemci': 'M3 Pro',
        'Ekran': '14.2 inç',
        'Bağlantılar': 'HDMI, SDXC',
      },
    ),
    8: YerelUrunVerisi(
      kisaAciklama: 'İnanılmaz ince, sessiz ve geniş ekranlı.',
      urunAciklamasi:
          'MacBook Air 15 inç, fansız tasarımı sayesinde tamamen sessiz çalışır ve ince gövdesiyle kolayca taşınır. M2 işlemcisinin yüksek enerji verimliliği ve geniş ekranı, çoklu pencere ile çalışan öğrenciler ve profesyoneller için konforlu bir ortam sunar.',
      tlFiyat: 59999,
      ozellikler: {
        'İşlemci': 'M2',
        'Ağırlık': '1.51 kg',
        'Tasarım': 'Fansız Sessiz',
      },
    ),
    9: YerelUrunVerisi(
      kisaAciklama: 'Hafif, hızlı ve her yere taşımaya hazır.',
      urunAciklamasi:
          'MacBook Air 13 inç, ultra hafif alüminyum gövdesi, 13.6 inç Liquid Retina ekranı ve 18 saate kadar pil ömrüyle gün boyu yanınızdan ayırmayacağınız bir dizüstü bilgisayardır. M2 çipi sayesinde tüm günlük ve yaratıcı uygulamalarda akıcı performans sunar.',
      tlFiyat: 49999,
      ozellikler: {
        'İşlemci': 'M2',
        'Pil': '18 Saat',
        'Ekran': '13.6 inç',
      },
    ),
    10: YerelUrunVerisi(
      kisaAciklama: 'İnce hepsi bir arada masaüstü bilgisayar.',
      urunAciklamasi:
          'iMac, yalnızca 11.5 mm inceliğindeki zarif gövdesi ve 24 inç 4.5K Retina ekranıyla çalışma masanıza modern bir görünüm kazandırır. M3 işlemcisi, stüdyo kalitesinde mikrofonları ve 7 canlı renk seçeneği ile ev ve ofis kullanımı için mükemmeldir.',
      tlFiyat: 62999,
      ozellikler: {
        'İşlemci': 'M3',
        'Ekran': '24 inç 4.5K Retina',
        'Renkler': '7 Canlı Renk',
      },
    ),
    11: YerelUrunVerisi(
      kisaAciklama: 'Profesyonel yaratıcılık için en güçlü tablet.',
      urunAciklamasi:
          'iPad Pro 12.9 inç, M2 çipi ve olağanüstü parlaklık sunan XDR ekranıyla çizim, tasarım ve not alma deneyimini bir üst seviyeye taşır. Apple Pencil dokunmadan algılama özelliği ile hassas kontrol ve yüksek akıcılık sağlar.',
      tlFiyat: 52999,
      ozellikler: {
        'İşlemci': 'M2',
        'Ekran': 'Liquid Retina XDR',
        'Kalem': 'Hassas Algılama',
      },
    ),
    12: YerelUrunVerisi(
      kisaAciklama: 'Hafif, renkli ve her iş için yüksek performanslı.',
      urunAciklamasi:
          'iPad Air, güçlü M1 işlemcisi, 10.9 inç Liquid Retina ekranı ve yüksek hızlı 5G bağlantı desteği ile hem eğitim hem eğlence için dengeli bir tablet sunar. İnce ve hafif yapısı sayesinde çantanızda kolayca taşıyabilirsiniz.',
      tlFiyat: 27999,
      ozellikler: {
        'İşlemci': 'M1',
        'Ekran': '10.9 inç',
        'Bağlantı': '5G',
      },
    ),
    13: YerelUrunVerisi(
      kisaAciklama: 'Avuç içine sığan mega performans.',
      urunAciklamasi:
          'iPad Mini, 8.3 inç tam ekran tasarımı ve A15 Bionic işlemcisiyle kitap okuma, hızlı not alma ve mobil oyunlar için son derece pratiktir. 12 MP geniş açılı kamerası ve USB-C desteği ile kompakt boyutta eksiksiz özellikler sunar.',
      tlFiyat: 22999,
      ozellikler: {
        'İşlemci': 'A15 Bionic',
        'Ekran': '8.3 inç',
        'Kamera': '12 MP Geniş',
      },
    ),
    14: YerelUrunVerisi(
      kisaAciklama: 'Zorlu koşullar için dayanıklı titanyum akıllı saat.',
      urunAciklamasi:
          'Apple Watch Ultra 2, havacılık sınıfı titanyum kasası, 3000 nit ultra parlak ekranı ve çift frekanslı hassas GPS teknolojisiyle açık hava sporları ve günlük kullanım için geliştirilmiştir. Uzun pil ömrü ve gelişmiş sağlık sensörleriyle daima yanınızda.',
      tlFiyat: 42999,
      ozellikler: {
        'Kasa': 'Titanyum',
        'Parlaklık': '3000 Nit',
        'GPS': 'Çift Frekanslı',
      },
    ),
    15: YerelUrunVerisi(
      kisaAciklama: 'Daha akıllı, daha parlak ve daha güçlü.',
      urunAciklamasi:
          'Apple Watch Series 9, yeni S9 SiP işlemcisi sayesinde çok daha hızlı yanıt verir ve ekrana dokunmadan Çift Dokunuş hareketiyle kolay kontrol sağlar. Gelişmiş sağlık, uyku ve egzersiz takibi özellikleriyle günlük yaşamınızı kolaylaştırır.',
      tlFiyat: 18999,
      ozellikler: {
        'İşlemci': 'S9 SiP',
        'Özellik': 'Çift Dokunuş',
        'Çevre': 'Karbon Nötr',
      },
    ),
    16: YerelUrunVerisi(
      kisaAciklama: 'Uzamsal bilişim çağına hoş geldiniz.',
      urunAciklamasi:
          'Apple Vision Pro, dijital içerikleri fiziksel çevrenizle kusursuz biçimde birleştiren yenilikçi bir uzamsal bilgisayardır. Ultra yüksek çözünürlüklü Micro-OLED ekranları ve göz, el, ses hareketleriyle kontrol edilen visionOS deneyimi sunar.',
      tlFiyat: 149999,
      ozellikler: {
        'Sistem': 'visionOS',
        'Ekran': 'Micro-OLED',
        'Kontrol': 'Göz, El ve Ses',
      },
    ),
    17: YerelUrunVerisi(
      urunAdi: 'AirPods Pro (2. Nesil)',
      kisaAciklama: 'Uyarlanabilir ses ve güçlü gürültü engelleme.',
      urunAciklamasi:
          'AirPods Pro (2. Nesil), H2 ses çipi ile dış ortam gürültüsünü etkili biçimde azaltır ve kişiselleştirilmiş uzamsal ses deneyimi sunar. USB-C şarj kutusu, ter ve suya dayanıklı yapısı ile gün boyu konforlu kullanım sağlar.',
      tlFiyat: 10999,
      ozellikler: {
        'İşlemci': 'H2 Çip',
        'Ses': 'Uzamsal Ses',
        'Kutu': 'USB-C Şarj',
      },
    ),
    18: YerelUrunVerisi(
      kisaAciklama: 'Yüksek kaliteli kulak üstü stüdyo ses deneyimi.',
      urunAciklamasi:
          'AirPods Max, özel dinamik sürücüsü ve nefes alabilen örgü kafa bandı tasarımı ile yüksek çözünürlüklü ses kalitesini konforla buluşturur. Aktif gürültü engelleme ve şeffaf mod arasında tek dokunuşla geçiş yapabilirsiniz.',
      tlFiyat: 24999,
      ozellikler: {
        'Sürücü': 'Dinamik',
        'Gürültü': 'Aktif Engelleme',
        'Malzeme': 'Örgü Kafa Bandı',
      },
    ),
    19: YerelUrunVerisi(
      kisaAciklama: 'Odayı dolduran derin ve zengin akıllı ses.',
      urunAciklamasi:
          'HomePod, bulunduğu odanın akustiğini otomatik olarak algılayıp sesi ortama göre optimize eden gelişmiş bir akıllı hoparlördür. Güçlü bas performansı, net tizleri ve akıllı ev merkezi desteği ile evinizdeki ses deneyimini zenginleştirir.',
      tlFiyat: 14999,
      ozellikler: {
        'Ses': 'Akıllı Akustik',
        'Ev': 'Akıllı Ev Merkezi',
        'Algılama': 'Oda Algılama',
      },
    ),
    20: YerelUrunVerisi(
      kisaAciklama: 'Kompakt boyut, 360 derece etkileyici ses.',
      urunAciklamasi:
          'HomePod Mini, yalnızca 8.4 cm yüksekliğindeki şık ve kompakt tasarımına rağmen tüm odayı dolduran 360 derece ses performansı sunar. Birden fazla odaya yerleştirilerek senkronize müzik keyfi ve akıllı ev kontrolü sağlar.',
      tlFiyat: 4999,
      ozellikler: {
        'Boyut': '8.4 cm',
        'Ses': '360 Derece',
        'Renkler': '5 Renk',
      },
    ),
  };

  static UrunModeli turkcelestir(UrunModeli hamUrun) {
    final YerelUrunVerisi? eslesen = _urunHaritasi[hamUrun.id];
    if (eslesen != null) {
      return UrunModeli(
        id: hamUrun.id,
        urunAdi: eslesen.urunAdi ?? hamUrun.urunAdi,
        kisaAciklama: eslesen.kisaAciklama,
        urunAciklamasi: eslesen.urunAciklamasi,
        urunFiyati: eslesen.tlFiyat,
        paraBirimi: 'TRY',
        urunResmi: hamUrun.urunResmi,
        kategori: hamUrun.kategori,
        stokDurumu: hamUrun.stokDurumu,
        ozellikler: eslesen.ozellikler,
      );
    }

    final bool dolarMi = hamUrun.paraBirimi.toUpperCase() != 'TRY';
    final double tlFiyat = dolarMi
        ? (hamUrun.urunFiyati * varsayilanDolarKuru).roundToDouble()
        : hamUrun.urunFiyati;

    return UrunModeli(
      id: hamUrun.id,
      urunAdi: hamUrun.urunAdi,
      kisaAciklama: hamUrun.kisaAciklama,
      urunAciklamasi: hamUrun.urunAciklamasi,
      urunFiyati: tlFiyat,
      paraBirimi: 'TRY',
      urunResmi: hamUrun.urunResmi,
      kategori: hamUrun.kategori,
      stokDurumu: hamUrun.stokDurumu,
      ozellikler: hamUrun.ozellikler,
    );
  }
}
