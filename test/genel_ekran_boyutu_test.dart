import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog_uygulamasi/main.dart';
import 'package:mini_katalog_uygulamasi/modeller/urun_modeli.dart';
import 'package:mini_katalog_uygulamasi/sabitler/uygulama_metinleri.dart';
import 'package:mini_katalog_uygulamasi/servisler/urun_servisi.dart';

class _GenelTestServisi extends UrunServisi {
  const _GenelTestServisi();

  @override
  Future<UrunYuklemeSonucu> urunleriGetir() async {
    const List<UrunModeli> urunler = [
      UrunModeli(
        id: 1,
        urunAdi: 'iPhone 15 Pro',
        kisaAciklama: 'Titanyum kasa. Çok güçlü.',
        urunAciklamasi: 'A17 Pro işlemcili profesyonel akıllı telefon.',
        urunFiyati: 69999,
        paraBirimi: 'TRY',
        urunResmi: '',
        kategori: 'Telefonlar',
        stokDurumu: true,
        ozellikler: {
          'İşlemci': 'A17 Pro',
          'Malzeme': 'Titanyum',
          'Kamera': '48 MP Ana',
        },
      ),
      UrunModeli(
        id: 6,
        urunAdi: 'MacBook Pro 16"',
        kisaAciklama: 'Zirve performans.',
        urunAciklamasi: 'M3 Max işlemcili profesyonel dizüstü bilgisayar.',
        urunFiyati: 114999,
        paraBirimi: 'TRY',
        urunResmi: '',
        kategori: 'Bilgisayarlar',
        stokDurumu: true,
        ozellikler: {
          'İşlemci': 'M3 Max',
          'Ekran': 'Liquid Retina XDR',
          'Pil': '22 Saat',
        },
      ),
      UrunModeli(
        id: 20,
        urunAdi: 'HomePod Mini',
        kisaAciklama: 'Kompakt 360 derece ses.',
        urunAciklamasi: 'Odayı dolduran kompakt akıllı hoparlör.',
        urunFiyati: 4999,
        paraBirimi: 'TRY',
        urunResmi: '',
        kategori: 'Ses Sistemleri',
        stokDurumu: true,
        ozellikler: {
          'Boyut': '8.4 cm',
          'Ses': '360 Derece',
          'Renkler': '5 Renk',
        },
      ),
    ];
    return const UrunYuklemeSonucu(
      urunListesi: urunler,
      veriKaynagi: UrunVeriKaynagi.yerelJson,
    );
  }
}

void main() {
  final Map<String, Size> cihazBoyutlari = {
    'Kucuk Telefon (360x640)': const Size(360, 640),
    'Standart Telefon (412x915)': const Size(412, 915),
    'Tablet (800x1280)': const Size(800, 1280),
  };

  for (final MapEntry<String, Size> cihaz in cihazBoyutlari.entries) {
    testWidgets(
      'Tum 4 ekran akisi ${cihaz.key} boyutunda tasma olmadan calisir',
      (WidgetTester tester) async {
        tester.view.physicalSize = cihaz.value;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        await tester.pumpWidget(
          const MiniKatalogUygulamasi(urunServisi: _GenelTestServisi()),
        );
        await tester.pumpAndSettle();

        // 1. Ana Sayfa
        expect(find.text(UygulamaMetinleri.kesfetBaslik), findsOneWidget);
        expect(tester.takeException(), isNull);

        // 2. Urun Listesi
        await tester.ensureVisible(find.text('Tümünü Gör'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Tümünü Gör'));
        await tester.pumpAndSettle();
        expect(find.text(UygulamaMetinleri.tumUrunler), findsOneWidget);
        expect(find.text('3 ürün listeleniyor'), findsOneWidget);
        expect(tester.takeException(), isNull);

        // 3. Urun Detay (Route Arguments)
        await tester.ensureVisible(find.text('MacBook Pro 16"'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('MacBook Pro 16"'));
        await tester.pumpAndSettle();
        expect(find.text(UygulamaMetinleri.urunDetayi), findsOneWidget);
        expect(find.text('₺114.999'), findsOneWidget);
        expect(tester.takeException(), isNull);

        // Sepete ekle ve Sepet sayfasina gec
        await tester.tap(find.text(UygulamaMetinleri.sepeteEkle));
        await tester.pumpAndSettle();
        await tester.tap(find.byIcon(Icons.shopping_bag_outlined));
        await tester.pumpAndSettle();

        // 4. Sepet Sayfasi
        expect(find.text(UygulamaMetinleri.sepet), findsOneWidget);
        expect(find.text('MacBook Pro 16"'), findsOneWidget);
        expect(find.text('₺114.999'), findsNWidgets(2));
        expect(tester.takeException(), isNull);
      },
    );
  }
}
