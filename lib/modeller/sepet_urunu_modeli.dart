import 'urun_modeli.dart';

class SepetUrunuModeli {
  const SepetUrunuModeli({
    required this.urun,
    this.adet = 1,
  });

  final UrunModeli urun;
  final int adet;

  double get toplamFiyat => urun.urunFiyati * adet;

  SepetUrunuModeli kopyala({int? adet}) {
    return SepetUrunuModeli(
      urun: urun,
      adet: adet ?? this.adet,
    );
  }
}
