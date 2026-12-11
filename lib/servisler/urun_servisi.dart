import 'dart:convert';
import 'dart:io';
import 'package:flutter/services.dart';
import '../modeller/urun_modeli.dart';
import '../sabitler/uygulama_metinleri.dart';

enum UrunVeriKaynagi {
  canliApi,
  yerelJson,
}

class UrunYuklemeSonucu {
  const UrunYuklemeSonucu({
    required this.urunListesi,
    required this.veriKaynagi,
    this.bilgiMesaji,
  });

  final List<UrunModeli> urunListesi;
  final UrunVeriKaynagi veriKaynagi;
  final String? bilgiMesaji;
}

class UrunServisi {
  const UrunServisi();

  Future<UrunYuklemeSonucu> urunleriGetir() async {
    try {
      final List<UrunModeli> apiUrunleri = await apiUrunleriniGetir();
      if (apiUrunleri.isNotEmpty) {
        return UrunYuklemeSonucu(
          urunListesi: apiUrunleri,
          veriKaynagi: UrunVeriKaynagi.canliApi,
        );
      }
    } catch (_) {
      // Canli API'ye ulasilamazsa yerel JSON yedegine gecilir.
    }

    final List<UrunModeli> yerelUrunler = await yerelUrunleriGetir();
    return UrunYuklemeSonucu(
      urunListesi: yerelUrunler,
      veriKaynagi: UrunVeriKaynagi.yerelJson,
      bilgiMesaji:
          'İnternet bağlantısı veya API erişimi sağlanamadı. Yerel katalog verileri gösteriliyor.',
    );
  }

  Future<List<UrunModeli>> apiUrunleriniGetir({
    String apiAdresi = UygulamaMetinleri.urunApiAdresi,
  }) async {
    final HttpClient istemci = HttpClient();
    istemci.connectionTimeout = const Duration(seconds: 10);

    try {
      final HttpClientRequest istek = await istemci.getUrl(Uri.parse(apiAdresi));
      istek.headers.set(HttpHeaders.acceptHeader, 'application/json');
      final HttpClientResponse yanit = await istek.close().timeout(
            const Duration(seconds: 12),
          );

      if (yanit.statusCode != HttpStatus.ok) {
        throw HttpException('API yanıt kodu: ${yanit.statusCode}');
      }

      final String govde = await yanit.transform(utf8.decoder).join();
      return jsonMetnindenUrunleriCozumle(govde);
    } finally {
      istemci.close(force: true);
    }
  }

  Future<List<UrunModeli>> yerelUrunleriGetir() async {
    final String jsonMetni = await rootBundle.loadString(
      UygulamaMetinleri.yerelUrunJsonYolu,
    );
    return jsonMetnindenUrunleriCozumle(jsonMetni);
  }

  List<UrunModeli> jsonMetnindenUrunleriCozumle(String jsonMetni) {
    final dynamic cozumlenmis = jsonDecode(jsonMetni);
    List<dynamic> hamListe = const [];

    if (cozumlenmis is List) {
      hamListe = cozumlenmis;
    } else if (cozumlenmis is Map<String, dynamic>) {
      final dynamic veriAlani =
          cozumlenmis['data'] ?? cozumlenmis['products'] ?? cozumlenmis['urunler'];
      if (veriAlani is List) {
        hamListe = veriAlani;
      }
    }

    return hamListe
        .whereType<Map<String, dynamic>>()
        .map(UrunModeli.fromJson)
        .toList();
  }

  List<String> kategorileriGetir(List<UrunModeli> urunListesi) {
    final Set<String> benzersizKategoriler = <String>{};
    for (final UrunModeli urun in urunListesi) {
      benzersizKategoriler.add(urun.kategori);
    }
    return [UygulamaMetinleri.tumu, ...benzersizKategoriler];
  }

  List<UrunModeli> urunAra(List<UrunModeli> urunListesi, String aramaMetni) {
    final String temizArama = aramaMetni.trim().toLowerCase();
    if (temizArama.isEmpty) {
      return urunListesi;
    }
    return urunListesi.where((UrunModeli urun) {
      return urun.urunAdi.toLowerCase().contains(temizArama) ||
          urun.kisaAciklama.toLowerCase().contains(temizArama) ||
          urun.kategori.toLowerCase().contains(temizArama);
    }).toList();
  }

  List<UrunModeli> urunleriFiltrele({
    required List<UrunModeli> urunListesi,
    String? seciliKategori,
    String aramaMetni = '',
  }) {
    List<UrunModeli> filtrelenmis = urunListesi;

    if (seciliKategori != null &&
        seciliKategori.isNotEmpty &&
        seciliKategori != UygulamaMetinleri.tumu) {
      filtrelenmis = filtrelenmis
          .where((UrunModeli urun) => urun.kategori == seciliKategori)
          .toList();
    }

    return urunAra(filtrelenmis, aramaMetni);
  }
}
