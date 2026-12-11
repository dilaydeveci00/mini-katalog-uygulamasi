import '../sabitler/urun_yerellestirme.dart';

class UrunModeli {
  const UrunModeli({
    required this.id,
    required this.urunAdi,
    required this.kisaAciklama,
    required this.urunAciklamasi,
    required this.urunFiyati,
    this.paraBirimi = 'TRY',
    required this.urunResmi,
    required this.kategori,
    required this.stokDurumu,
    this.ozellikler = const {},
  });

  final int id;
  final String urunAdi;
  final String kisaAciklama;
  final String urunAciklamasi;
  final double urunFiyati;
  final String paraBirimi;
  final String urunResmi;
  final String kategori;
  final bool stokDurumu;
  final Map<String, String> ozellikler;

  String get bicimliFiyat => fiyatiBicimlendir(urunFiyati, paraBirimi: paraBirimi);

  static String fiyatiBicimlendir(double tutar, {String paraBirimi = 'TRY'}) {
    final bool tamSayiMi = tutar == tutar.roundToDouble();
    final String hamMetin = tamSayiMi
        ? tutar.toInt().toString()
        : tutar.toStringAsFixed(2);
    final bool turkLirasiMi = paraBirimi.toUpperCase() == 'TRY';
    final String ayrilmisMetin = _binlikAyiriciEkle(
      hamMetin,
      binlikAyirici: turkLirasiMi ? '.' : ',',
      ondalikAyirici: turkLirasiMi ? ',' : '.',
    );
    final String sembol = turkLirasiMi ? '₺' : '\$';
    return '$sembol$ayrilmisMetin';
  }

  factory UrunModeli.fromJson(Map<String, dynamic> json) {
    final bool turkceYerelKayitMi = json.containsKey('urunAdi') &&
        (json['paraBirimi']?.toString().toUpperCase() == 'TRY');

    final String ad =
        _metinOku(json, ['urunAdi', 'name', 'title'], 'İsimsiz Ürün');
    final String kisa = _metinOku(json, ['kisaAciklama', 'tagline'], '');
    final String aciklama = _metinOku(
      json,
      ['urunAciklamasi', 'description'],
      'Bu ürün için açıklama bulunmamaktadır.',
    );
    final double fiyat = _fiyatAyristir(json['urunFiyati'] ?? json['price']);
    final String birim = _metinOku(json, ['paraBirimi', 'currency'], 'USD');
    final String resim = _resimOku(json);
    final String okunanKategori = _metinOku(json, ['kategori', 'category'], '');
    final String sonKategori =
        okunanKategori.isNotEmpty ? okunanKategori : _kategoriBelirle(ad);
    final bool stok = _stokOku(json);
    final Map<String, String> okunanOzellikler = _ozellikleriOku(
      json['ozellikler'] ?? json['specs'],
    );

    final UrunModeli olusanUrun = UrunModeli(
      id: _tamSayiAyristir(json['id']),
      urunAdi: ad,
      kisaAciklama: kisa.isNotEmpty ? kisa : sonKategori,
      urunAciklamasi: aciklama,
      urunFiyati: fiyat,
      paraBirimi: birim,
      urunResmi: resim,
      kategori: sonKategori,
      stokDurumu: stok,
      ozellikler: okunanOzellikler,
    );

    if (turkceYerelKayitMi) {
      return olusanUrun;
    }
    return UrunYerellestirme.turkcelestir(olusanUrun);
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'urunAdi': urunAdi,
      'kisaAciklama': kisaAciklama,
      'urunAciklamasi': urunAciklamasi,
      'urunFiyati': urunFiyati,
      'paraBirimi': paraBirimi,
      'urunResmi': urunResmi,
      'kategori': kategori,
      'stokDurumu': stokDurumu,
      'ozellikler': ozellikler,
    };
  }

  static String _metinOku(
    Map<String, dynamic> json,
    List<String> anahtarlar,
    String varsayilan,
  ) {
    for (final String anahtar in anahtarlar) {
      final dynamic deger = json[anahtar];
      if (deger is String && deger.trim().isNotEmpty) {
        return deger.trim();
      }
    }
    return varsayilan;
  }

  static String _resimOku(Map<String, dynamic> json) {
    final dynamic tekilResim =
        json['urunResmi'] ?? json['image'] ?? json['thumbnail'];
    if (tekilResim is String && tekilResim.trim().isNotEmpty) {
      return tekilResim.trim();
    }
    final dynamic resimler = json['images'];
    if (resimler is List && resimler.isNotEmpty && resimler.first is String) {
      return (resimler.first as String).trim();
    }
    return '';
  }

  static int _tamSayiAyristir(dynamic deger) {
    if (deger is int) return deger;
    if (deger is double) return deger.toInt();
    if (deger is String) return int.tryParse(deger.trim()) ?? 0;
    return 0;
  }

  static double _fiyatAyristir(dynamic deger) {
    if (deger is double) return deger;
    if (deger is int) return deger.toDouble();
    if (deger is String) {
      final String temiz = deger
          .replaceAll('\$', '')
          .replaceAll('₺', '')
          .replaceAll(',', '')
          .replaceAll(' ', '')
          .trim();
      return double.tryParse(temiz) ?? 0.0;
    }
    return 0.0;
  }

  static bool _stokOku(Map<String, dynamic> json) {
    final dynamic stokDegeri = json['stokDurumu'] ?? json['inStock'];
    if (stokDegeri is bool) return stokDegeri;
    final dynamic stokAdedi = json['stock'];
    if (stokAdedi is int) return stokAdedi > 0;
    return true;
  }

  static Map<String, String> _ozellikleriOku(dynamic hamOzellikler) {
    if (hamOzellikler is! Map) return const {};
    final Map<String, String> sonuc = {};
    hamOzellikler.forEach((dynamic anahtar, dynamic deger) {
      if (anahtar != null && deger != null) {
        sonuc[anahtar.toString()] = deger.toString();
      }
    });
    return sonuc;
  }

  static String _kategoriBelirle(String urunAdi) {
    final String kucukAd = urunAdi.toLowerCase();
    if (kucukAd.contains('iphone')) return 'Telefonlar';
    if (kucukAd.contains('macbook') || kucukAd.contains('imac')) {
      return 'Bilgisayarlar';
    }
    if (kucukAd.contains('ipad')) return 'Tabletler';
    if (kucukAd.contains('watch') || kucukAd.contains('vision')) {
      return 'Giyilebilir';
    }
    if (kucukAd.contains('airpods') || kucukAd.contains('homepod')) {
      return 'Ses Sistemleri';
    }
    return 'Aksesuarlar';
  }

  static String _binlikAyiriciEkle(
    String sayiMetni, {
    required String binlikAyirici,
    required String ondalikAyirici,
  }) {
    final List<String> parcalar = sayiMetni.split('.');
    final String tamKisim = parcalar[0];
    final StringBuffer tampon = StringBuffer();
    for (int i = 0; i < tamKisim.length; i++) {
      final int sagdanKonum = tamKisim.length - i;
      tampon.write(tamKisim[i]);
      if (sagdanKonum > 1 && sagdanKonum % 3 == 1) {
        tampon.write(binlikAyirici);
      }
    }
    if (parcalar.length > 1) {
      return '${tampon.toString()}$ondalikAyirici${parcalar[1]}';
    }
    return tampon.toString();
  }
}
