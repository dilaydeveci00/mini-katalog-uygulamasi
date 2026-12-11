import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog_uygulamasi/modeller/sepet_urunu_modeli.dart';
import 'package:mini_katalog_uygulamasi/modeller/urun_modeli.dart';
import 'package:mini_katalog_uygulamasi/servisler/urun_servisi.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('UrunModeli ve UrunServisi testleri', () {
    test('WantAPI JSON formati Turkce icerik ve TL fiyata dogru donusur', () {
      final Map<String, dynamic> ornekJson = {
        'id': 6,
        'name': 'MacBook Pro 16"',
        'tagline': 'Mind-blowing. Head-turning.',
        'description': 'English description.',
        'price': '\$2,499',
        'currency': 'USD',
        'image': 'https://wantapi.com/assets/images/macbook.png',
        'specs': {
          'chip': 'M3 Max',
          'display': 'Liquid Retina XDR',
        },
      };

      final UrunModeli urun = UrunModeli.fromJson(ornekJson);

      expect(urun.id, 6);
      expect(urun.urunAdi, 'MacBook Pro 16"');
      expect(urun.kisaAciklama, contains('Profesyoneller'));
      expect(urun.urunFiyati, 114999.0);
      expect(urun.paraBirimi, 'TRY');
      expect(urun.bicimliFiyat, '₺114.999');
      expect(urun.kategori, 'Bilgisayarlar');
      expect(urun.stokDurumu, isTrue);
      expect(urun.ozellikler['İşlemci'], 'M3 Max');
    });

    test('toJson ve fromJson donusumu veri kaybi olmadan calisir', () {
      const UrunModeli orijinal = UrunModeli(
        id: 20,
        urunAdi: 'HomePod Mini',
        kisaAciklama: '360 derece ses',
        urunAciklamasi: 'Kompakt akıllı hoparlör.',
        urunFiyati: 4999.0,
        paraBirimi: 'TRY',
        urunResmi: 'https://wantapi.com/assets/images/homepod_mini.png',
        kategori: 'Ses Sistemleri',
        stokDurumu: true,
        ozellikler: {'Boyut': '8.4 cm'},
      );

      final Map<String, dynamic> jsonHaritasi = orijinal.toJson();
      final UrunModeli yeniden = UrunModeli.fromJson(jsonHaritasi);

      expect(yeniden.id, orijinal.id);
      expect(yeniden.urunAdi, orijinal.urunAdi);
      expect(yeniden.urunFiyati, orijinal.urunFiyati);
      expect(yeniden.bicimliFiyat, '₺4.999');
      expect(yeniden.kategori, orijinal.kategori);
      expect(yeniden.stokDurumu, orijinal.stokDurumu);
      expect(yeniden.ozellikler['Boyut'], '8.4 cm');
    });

    test('Yerel JSON asset verisi okunur, aranir ve filtrelenir', () async {
      const UrunServisi servis = UrunServisi();
      final List<UrunModeli> yerelUrunler = await servis.yerelUrunleriGetir();

      expect(yerelUrunler.length, 6);
      expect(yerelUrunler.first.paraBirimi, 'TRY');
      expect(yerelUrunler.first.bicimliFiyat, '₺69.999');
      expect(servis.kategorileriGetir(yerelUrunler), contains('Telefonlar'));

      final List<UrunModeli> aramaSonucu =
          servis.urunAra(yerelUrunler, 'HomePod');
      expect(aramaSonucu.length, 1);
      expect(aramaSonucu.first.urunAdi, 'HomePod Mini');

      final List<UrunModeli> filtreSonucu = servis.urunleriFiltrele(
        urunListesi: yerelUrunler,
        seciliKategori: 'Ses Sistemleri',
      );
      expect(filtreSonucu.length, 2);
    });

    test('SepetUrunuModeli toplam fiyati dogru hesaplar', () {
      const UrunModeli urun = UrunModeli(
        id: 1,
        urunAdi: 'iPhone 15 Pro',
        kisaAciklama: 'Titanyum',
        urunAciklamasi: 'Açıklama',
        urunFiyati: 69999.0,
        paraBirimi: 'TRY',
        urunResmi: '',
        kategori: 'Telefonlar',
        stokDurumu: true,
      );

      const SepetUrunuModeli sepetKalemi = SepetUrunuModeli(
        urun: urun,
        adet: 2,
      );
      expect(sepetKalemi.toplamFiyat, 139998.0);
    });
  });
}
