import 'package:flutter/material.dart';
import 'modeller/sepet_urunu_modeli.dart';
import 'modeller/urun_modeli.dart';
import 'sabitler/rota_sabitleri.dart';
import 'sabitler/uygulama_metinleri.dart';
import 'sabitler/uygulama_renkleri.dart';
import 'sayfalar/ana_sayfa.dart';
import 'sayfalar/sepet_sayfasi.dart';
import 'sayfalar/urun_detay_sayfasi.dart';
import 'sayfalar/urun_listesi_sayfasi.dart';
import 'servisler/sepet_saglayici.dart';
import 'servisler/urun_servisi.dart';

void main() {
  runApp(const MiniKatalogUygulamasi());
}

class MiniKatalogUygulamasi extends StatefulWidget {
  const MiniKatalogUygulamasi({
    super.key,
    this.urunServisi = const UrunServisi(),
  });

  final UrunServisi urunServisi;

  @override
  State<MiniKatalogUygulamasi> createState() => _MiniKatalogUygulamasiDurumu();
}

class _MiniKatalogUygulamasiDurumu extends State<MiniKatalogUygulamasi> {
  List<SepetUrunuModeli> _sepetListesi = const [];

  void sepeteEkle(UrunModeli seciliUrun) {
    setState(() {
      final int mevcutIndeks = _sepetListesi.indexWhere(
        (SepetUrunuModeli kalem) => kalem.urun.id == seciliUrun.id,
      );

      if (mevcutIndeks >= 0) {
        final List<SepetUrunuModeli> yeniListe = List.of(_sepetListesi);
        final SepetUrunuModeli mevcutKalem = yeniListe[mevcutIndeks];
        yeniListe[mevcutIndeks] = mevcutKalem.kopyala(
          adet: mevcutKalem.adet + 1,
        );
        _sepetListesi = List.unmodifiable(yeniListe);
      } else {
        _sepetListesi = List.unmodifiable([
          ..._sepetListesi,
          SepetUrunuModeli(urun: seciliUrun, adet: 1),
        ]);
      }
    });
  }

  void sepettenCikar(int urunId) {
    setState(() {
      _sepetListesi = List.unmodifiable(
        _sepetListesi
            .where((SepetUrunuModeli kalem) => kalem.urun.id != urunId)
            .toList(),
      );
    });
  }

  void sepetiGuncelle(int urunId, int yeniAdet) {
    if (yeniAdet <= 0) {
      sepettenCikar(urunId);
      return;
    }

    setState(() {
      _sepetListesi = List.unmodifiable(
        _sepetListesi.map((SepetUrunuModeli kalem) {
          if (kalem.urun.id == urunId) {
            return kalem.kopyala(adet: yeniAdet);
          }
          return kalem;
        }).toList(),
      );
    });
  }

  void sepetiTemizle() {
    setState(() {
      _sepetListesi = const [];
    });
  }

  Route<dynamic> _rotaOlustur(RouteSettings rotaAyarlari) {
    switch (rotaAyarlari.name) {
      case RotaSabitleri.urunListesi:
        return MaterialPageRoute<void>(
          settings: rotaAyarlari,
          builder: (_) => UrunListesiSayfasi(urunServisi: widget.urunServisi),
        );
      case RotaSabitleri.urunDetay:
        return MaterialPageRoute<void>(
          settings: rotaAyarlari,
          builder: (_) => const UrunDetaySayfasi(),
        );
      case RotaSabitleri.sepet:
        return MaterialPageRoute<void>(
          settings: rotaAyarlari,
          builder: (_) => const SepetSayfasi(),
        );
      case RotaSabitleri.anaSayfa:
      default:
        return MaterialPageRoute<void>(
          settings: rotaAyarlari,
          builder: (_) => AnaSayfa(urunServisi: widget.urunServisi),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SepetSaglayici(
      sepetListesi: _sepetListesi,
      sepeteEkle: sepeteEkle,
      sepettenCikar: sepettenCikar,
      sepetiGuncelle: sepetiGuncelle,
      sepetiTemizle: sepetiTemizle,
      child: MaterialApp(
        title: UygulamaMetinleri.uygulamaAdi,
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: UygulamaRenkleri.arkaPlan,
          colorScheme: ColorScheme.fromSeed(
            seedColor: UygulamaRenkleri.vurguMavi,
            surface: UygulamaRenkleri.arkaPlan,
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: UygulamaRenkleri.arkaPlan,
            foregroundColor: UygulamaRenkleri.anaYazi,
            elevation: 0,
            scrolledUnderElevation: 0,
          ),
        ),
        initialRoute: RotaSabitleri.anaSayfa,
        onGenerateRoute: _rotaOlustur,
      ),
    );
  }
}
