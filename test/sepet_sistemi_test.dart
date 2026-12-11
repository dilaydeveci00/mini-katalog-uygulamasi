import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog_uygulamasi/main.dart';
import 'package:mini_katalog_uygulamasi/modeller/urun_modeli.dart';
import 'package:mini_katalog_uygulamasi/sabitler/uygulama_metinleri.dart';
import 'package:mini_katalog_uygulamasi/servisler/urun_servisi.dart';

class _SepetTestServisi extends UrunServisi {
  const _SepetTestServisi();

  @override
  Future<UrunYuklemeSonucu> urunleriGetir() async {
    const List<UrunModeli> urunler = [
      UrunModeli(
        id: 1,
        urunAdi: 'iPhone 15 Pro',
        kisaAciklama: 'Titanyum kasa',
        urunAciklamasi: 'A17 Pro işlemcili akıllı telefon.',
        urunFiyati: 69999,
        paraBirimi: 'TRY',
        urunResmi: '',
        kategori: 'Telefonlar',
        stokDurumu: true,
      ),
      UrunModeli(
        id: 20,
        urunAdi: 'HomePod Mini',
        kisaAciklama: '360 derece ses',
        urunAciklamasi: 'Kompakt akıllı hoparlör.',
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
  testWidgets(
    'Sepete ekleme, adet guncelleme, cikarma, toplam tutar ve bos sepet calisir',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        const MiniKatalogUygulamasi(urunServisi: _SepetTestServisi()),
      );
      await tester.pumpAndSettle();

      // Bos sepet kontrolu
      await tester.tap(find.byIcon(Icons.shopping_bag_outlined));
      await tester.pumpAndSettle();
      expect(find.text(UygulamaMetinleri.sepetBos), findsOneWidget);

      // Urunleri kesfet butonuyla geri don
      await tester.tap(find.text('Ürünleri Keşfet'));
      await tester.pumpAndSettle();

      // Urun detayina git ve ayni urunu 2 kez sepete ekle
      await tester.ensureVisible(find.text('iPhone 15 Pro'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('iPhone 15 Pro'));
      await tester.pumpAndSettle();

      await tester.tap(find.text(UygulamaMetinleri.sepeteEkle));
      await tester.pumpAndSettle();
      expect(find.text('1'), findsOneWidget);

      await tester.tap(find.text(UygulamaMetinleri.sepeteEkle));
      await tester.pumpAndSettle();
      expect(find.text('2'), findsOneWidget);

      // Sepet ekranina git
      await tester.tap(find.byIcon(Icons.shopping_bag_outlined));
      await tester.pumpAndSettle();

      expect(find.text('iPhone 15 Pro'), findsOneWidget);
      expect(find.text('2'), findsOneWidget);
      expect(find.text('2 ürün'), findsOneWidget);
      expect(find.text('₺139.998'), findsNWidgets(2));

      // Adet artir (+ -> 3)
      await tester.tap(find.byIcon(Icons.add_rounded));
      await tester.pumpAndSettle();
      expect(find.text('3'), findsOneWidget);
      expect(find.text('3 ürün'), findsOneWidget);
      expect(find.text('₺209.997'), findsNWidgets(2));

      // Adet azalt (- -> 2)
      await tester.tap(find.byIcon(Icons.remove_rounded));
      await tester.pumpAndSettle();
      expect(find.text('2'), findsOneWidget);
      expect(find.text('₺139.998'), findsNWidgets(2));

      // Urunu sepetten cikar
      await tester.tap(find.byIcon(Icons.delete_outline_rounded));
      await tester.pumpAndSettle();
      expect(find.text(UygulamaMetinleri.sepetBos), findsOneWidget);
    },
  );
}
