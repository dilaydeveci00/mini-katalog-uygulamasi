import 'package:flutter/material.dart';
import '../modeller/sepet_urunu_modeli.dart';
import '../modeller/urun_modeli.dart';

class SepetSaglayici extends InheritedWidget {
  const SepetSaglayici({
    super.key,
    required this.sepetListesi,
    required this.sepeteEkle,
    required this.sepettenCikar,
    required this.sepetiGuncelle,
    required this.sepetiTemizle,
    required super.child,
  });

  final List<SepetUrunuModeli> sepetListesi;
  final ValueChanged<UrunModeli> sepeteEkle;
  final ValueChanged<int> sepettenCikar;
  final void Function(int urunId, int yeniAdet) sepetiGuncelle;
  final VoidCallback sepetiTemizle;

  int get toplamUrunAdedi {
    int toplam = 0;
    for (final SepetUrunuModeli kalem in sepetListesi) {
      toplam += kalem.adet;
    }
    return toplam;
  }

  double get toplamTutar {
    double toplam = 0;
    for (final SepetUrunuModeli kalem in sepetListesi) {
      toplam += kalem.toplamFiyat;
    }
    return toplam;
  }

  static SepetSaglayici? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<SepetSaglayici>();
  }

  @override
  bool updateShouldNotify(SepetSaglayici oldWidget) {
    return sepetListesi != oldWidget.sepetListesi;
  }
}
