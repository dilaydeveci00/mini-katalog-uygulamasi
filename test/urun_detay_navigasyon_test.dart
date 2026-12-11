import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog_uygulamasi/modeller/urun_modeli.dart';
import 'package:mini_katalog_uygulamasi/sabitler/uygulama_metinleri.dart';
import 'package:mini_katalog_uygulamasi/sayfalar/urun_detay_sayfasi.dart';
import 'package:mini_katalog_uygulamasi/sayfalar/urun_listesi_sayfasi.dart';
import 'package:mini_katalog_uygulamasi/servisler/urun_servisi.dart';

class _NavigasyonTestServisi extends UrunServisi {
  const _NavigasyonTestServisi();

  @override
  Future<UrunYuklemeSonucu> urunleriGetir() async {
    const List<UrunModeli> urunler = [
      UrunModeli(
        id: 1,
        urunAdi: 'iPhone 15 Pro',
        kisaAciklama: 'Titanyum tasarım',
        urunAciklamasi: 'A17 Pro işlemcili akıllı telefon açıklaması.',
        urunFiyati: 69999,
        paraBirimi: 'TRY',
        urunResmi: '',
        kategori: 'Telefonlar',
        stokDurumu: true,
        ozellikler: {'chip': 'A17 Pro', 'material': 'Titanyum'},
      ),
      UrunModeli(
        id: 20,
        urunAdi: 'HomePod Mini',
        kisaAciklama: '360 derece ses',
        urunAciklamasi: 'Kompakt akıllı hoparlör açıklaması.',
        urunFiyati: 4999,
        paraBirimi: 'TRY',
        urunResmi: '',
        kategori: 'Ses Sistemleri',
        stokDurumu: true,
        ozellikler: {'size': '8.4 cm', 'audio': '360 Derece'},
      ),
    ];
    return const UrunYuklemeSonucu(
      urunListesi: urunler,
      veriKaynagi: UrunVeriKaynagi.yerelJson,
    );
  }
}

void main() {
  testWidgets(
    'Urun listesinden secilen urun Route Arguments ile detay sayfasina tasinir ve geri donulur',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: UrunListesiSayfasi(
            urunServisi: _NavigasyonTestServisi(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // 1. urune dokun -> iPhone 15 Pro detayi acilir
      await tester.tap(find.text('iPhone 15 Pro'));
      await tester.pumpAndSettle();

      expect(find.text(UygulamaMetinleri.urunDetayi), findsOneWidget);
      expect(find.text('iPhone 15 Pro'), findsOneWidget);
      expect(find.text('₺69.999'), findsOneWidget);
      expect(find.text('Telefonlar'), findsOneWidget);
      expect(
        find.text('A17 Pro işlemcili akıllı telefon açıklaması.'),
        findsOneWidget,
      );
      expect(find.text('İŞLEMCİ'), findsOneWidget);
      expect(find.text('A17 Pro'), findsOneWidget);
      expect(find.text(UygulamaMetinleri.sepeteEkle), findsOneWidget);

      // Geri don (Navigator.pop)
      await tester.tap(find.byTooltip('Geri'));
      await tester.pumpAndSettle();
      expect(find.text(UygulamaMetinleri.tumUrunler), findsOneWidget);

      // 2. urune dokun -> HomePod Mini detayi acilir
      await tester.tap(find.text('HomePod Mini'));
      await tester.pumpAndSettle();

      expect(find.text('HomePod Mini'), findsOneWidget);
      expect(find.text('₺4.999'), findsOneWidget);
      expect(find.text('Ses Sistemleri'), findsOneWidget);
      expect(find.text('Kompakt akıllı hoparlör açıklaması.'), findsOneWidget);
      expect(find.text('BOYUT'), findsOneWidget);
      expect(find.text('8.4 cm'), findsOneWidget);
    },
  );

  testWidgets('Route Arguments olmadan acilan detay sayfasi guvenli mesaj gosterir', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: UrunDetaySayfasi()));
    await tester.pumpAndSettle();

    expect(find.text('Ürün bilgisi bulunamadı.'), findsOneWidget);
    expect(find.text('Geri Dön'), findsOneWidget);
  });
}
