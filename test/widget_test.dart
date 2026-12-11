import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog_uygulamasi/modeller/urun_modeli.dart';
import 'package:mini_katalog_uygulamasi/sabitler/uygulama_metinleri.dart';
import 'package:mini_katalog_uygulamasi/sayfalar/ana_sayfa.dart';
import 'package:mini_katalog_uygulamasi/servisler/urun_servisi.dart';

class _SahteUrunServisi extends UrunServisi {
  const _SahteUrunServisi();

  @override
  Future<UrunYuklemeSonucu> urunleriGetir() async {
    const List<UrunModeli> ornekUrunler = [
      UrunModeli(
        id: 1,
        urunAdi: 'iPhone 15 Pro',
        kisaAciklama: 'Titanyum tasarım',
        urunAciklamasi: 'Açıklama',
        urunFiyati: 69999,
        paraBirimi: 'TRY',
        urunResmi: '',
        kategori: 'Telefonlar',
        stokDurumu: true,
      ),
      UrunModeli(
        id: 2,
        urunAdi: 'HomePod Mini',
        kisaAciklama: '360 derece ses',
        urunAciklamasi: 'Açıklama',
        urunFiyati: 4999,
        paraBirimi: 'TRY',
        urunResmi: '',
        kategori: 'Ses Sistemleri',
        stokDurumu: true,
      ),
    ];
    return const UrunYuklemeSonucu(
      urunListesi: ornekUrunler,
      veriKaynagi: UrunVeriKaynagi.yerelJson,
    );
  }
}

void main() {
  final Map<String, Size> ekranBoyutlari = {
    'Kucuk Telefon (360x640)': const Size(360, 640),
    'Standart Telefon (412x915)': const Size(412, 915),
    'Tablet (800x1280)': const Size(800, 1280),
  };

  for (final MapEntry<String, Size> boyut in ekranBoyutlari.entries) {
    testWidgets('AnaSayfa ${boyut.key} boyutunda tasmadan goruntulenir', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = boyut.value;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const MaterialApp(
          home: AnaSayfa(
            urunServisi: _SahteUrunServisi(),
            sepetUrunSayisi: 2,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text(UygulamaMetinleri.kesfetBaslik), findsOneWidget);
      expect(find.text(UygulamaMetinleri.kategoriler), findsOneWidget);
      expect(find.text(UygulamaMetinleri.oneCikanUrunler), findsOneWidget);
      expect(find.text('iPhone 15 Pro'), findsOneWidget);
      expect(find.text('2'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
