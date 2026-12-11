import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog_uygulamasi/modeller/urun_modeli.dart';
import 'package:mini_katalog_uygulamasi/sayfalar/urun_listesi_sayfasi.dart';
import 'package:mini_katalog_uygulamasi/servisler/urun_servisi.dart';

class _TestUrunListesiServisi extends UrunServisi {
  const _TestUrunListesiServisi({this.hataVer = false});

  final bool hataVer;

  @override
  Future<UrunYuklemeSonucu> urunleriGetir() async {
    if (hataVer) {
      throw Exception('Test hatasi');
    }
    const List<UrunModeli> urunler = [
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
        urunAdi: 'MacBook Air 15"',
        kisaAciklama: 'İnce ve güçlü',
        urunAciklamasi: 'Açıklama',
        urunFiyati: 59999,
        paraBirimi: 'TRY',
        urunResmi: '',
        kategori: 'Bilgisayarlar',
        stokDurumu: true,
      ),
      UrunModeli(
        id: 3,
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
      urunListesi: urunler,
      veriKaynagi: UrunVeriKaynagi.yerelJson,
    );
  }
}

void main() {
  testWidgets('UrunListesiSayfasi urunleri listeler, arar ve filtreler', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: UrunListesiSayfasi(
          urunServisi: _TestUrunListesiServisi(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('3 ürün listeleniyor'), findsOneWidget);
    expect(find.text('iPhone 15 Pro'), findsOneWidget);
    expect(find.text('MacBook Air 15"'), findsOneWidget);
    expect(find.text('HomePod Mini'), findsOneWidget);
    expect(find.text('İncele'), findsNWidgets(3));

    // Kategori filtreleme
    await tester.tap(find.text('Telefonlar'));
    await tester.pumpAndSettle();

    expect(find.text('1 ürün listeleniyor'), findsOneWidget);
    expect(find.text('iPhone 15 Pro'), findsOneWidget);
    expect(find.text('HomePod Mini'), findsNothing);

    // Filtreyi temizle
    await tester.tap(find.text('Filtreyi Temizle'));
    await tester.pumpAndSettle();
    expect(find.text('3 ürün listeleniyor'), findsOneWidget);

    // Arama ile bos liste durumu
    await tester.enterText(find.byType(TextField), 'BulunmayanUrunXYZ');
    await tester.pumpAndSettle();

    expect(find.text('Gösterilecek ürün bulunamadı'), findsOneWidget);
    expect(find.text('Filtreleri Sıfırla'), findsOneWidget);

    // Filtreleri sifirla butonu
    await tester.tap(find.text('Filtreleri Sıfırla'));
    await tester.pumpAndSettle();
    expect(find.text('3 ürün listeleniyor'), findsOneWidget);
  });

  testWidgets('UrunListesiSayfasi hata durumunda bilgilendirme gosterir', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: UrunListesiSayfasi(
          urunServisi: _TestUrunListesiServisi(hataVer: true),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Tekrar Dene'), findsOneWidget);
  });
}
