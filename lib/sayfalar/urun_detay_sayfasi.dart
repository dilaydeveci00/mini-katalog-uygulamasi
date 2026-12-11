import 'package:flutter/material.dart';
import '../bilesenler/sepet_ikonu_butonu.dart';
import '../modeller/urun_modeli.dart';
import '../sabitler/rota_sabitleri.dart';
import '../sabitler/uygulama_metinleri.dart';
import '../sabitler/uygulama_renkleri.dart';
import '../servisler/sepet_saglayici.dart';

class UrunDetaySayfasi extends StatelessWidget {
  const UrunDetaySayfasi({
    super.key,
    this.urun,
    this.sepetUrunSayisi = 0,
    this.sepeteEkle,
  });

  final UrunModeli? urun;
  final int sepetUrunSayisi;
  final ValueChanged<UrunModeli>? sepeteEkle;

  UrunModeli? _seciliUrunuAl(BuildContext context) {
    if (urun != null) return urun;
    final Object? rotaParametresi = ModalRoute.of(context)?.settings.arguments;
    if (rotaParametresi is UrunModeli) {
      return rotaParametresi;
    }
    return null;
  }

  String _ozellikBasliginiTurkcelestir(String hamAnahtar) {
    switch (hamAnahtar.trim().toLowerCase()) {
      case 'chip':
      case 'processor':
      case 'cpu':
        return 'İŞLEMCİ';
      case 'material':
      case 'build':
        return 'MALZEME';
      case 'camera':
        return 'KAMERA';
      case 'display':
      case 'screen':
        return 'EKRAN';
      case 'battery':
        return 'PİL';
      case 'size':
      case 'dimensions':
        return 'BOYUT';
      case 'audio':
      case 'sound':
        return 'SES';
      case 'colors':
      case 'color':
        return 'RENKLER';
      case 'storage':
      case 'memory':
        return 'DEPOLAMA';
      case 'weight':
        return 'AĞIRLIK';
      case 'connectivity':
        return 'BAĞLANTI';
      case 'water_resistance':
      case 'water resistance':
        return 'SUYA DAYANIKLILIK';
      case 'anc':
        return 'GÜRÜLTÜ ENGELLEME';
      default:
        return hamAnahtar.replaceAll('_', ' ').toUpperCase();
    }
  }

  @override
  Widget build(BuildContext context) {
    final UrunModeli? seciliUrun = _seciliUrunuAl(context);

    if (seciliUrun == null) {
      return Scaffold(
        backgroundColor: UygulamaRenkleri.arkaPlan,
        appBar: AppBar(
          backgroundColor: UygulamaRenkleri.arkaPlan,
          leading: IconButton(
            tooltip: 'Geri',
            icon: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: UygulamaRenkleri.anaYazi,
              size: 20,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text(UygulamaMetinleri.urunDetayi),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.info_outline_rounded,
                  size: 48,
                  color: UygulamaRenkleri.ikincilYazi,
                ),
                const SizedBox(height: 12),
                const Text(
                  'Ürün bilgisi bulunamadı.',
                  style: TextStyle(
                    color: UygulamaRenkleri.anaYazi,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: UygulamaRenkleri.koyuButon,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Geri Dön'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final Map<String, String> gosterilecekOzellikler =
        seciliUrun.ozellikler.isNotEmpty
            ? seciliUrun.ozellikler
            : {
                'Kategori': seciliUrun.kategori,
                'Stok': seciliUrun.stokDurumu ? 'Mevcut' : 'Tükendi',
              };

    return Scaffold(
      backgroundColor: UygulamaRenkleri.arkaPlan,
      appBar: AppBar(
        backgroundColor: UygulamaRenkleri.arkaPlan,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          tooltip: 'Geri',
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: UygulamaRenkleri.anaYazi,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          UygulamaMetinleri.urunDetayi,
          style: TextStyle(
            color: UygulamaRenkleri.anaYazi,
            fontSize: 19,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: SepetIkonuButonu(
              sepetUrunSayisi:
                  SepetSaglayici.of(context)?.toplamUrunAdedi ?? sepetUrunSayisi,
              tiklandiginda: () {
                ScaffoldMessenger.of(context).hideCurrentSnackBar();
                Navigator.pushNamed(context, RotaSabitleri.sepet);
              },
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buyukUrunGorseli(seciliUrun),
              const SizedBox(height: 20),
              _kategoriVeStokSatiri(seciliUrun),
              const SizedBox(height: 12),
              Text(
                seciliUrun.urunAdi,
                style: const TextStyle(
                  color: UygulamaRenkleri.anaYazi,
                  fontSize: 25,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                seciliUrun.kisaAciklama,
                style: const TextStyle(
                  color: UygulamaRenkleri.ikincilYazi,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 22),
              const Text(
                UygulamaMetinleri.aciklama,
                style: TextStyle(
                  color: UygulamaRenkleri.anaYazi,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: UygulamaRenkleri.kartArkaPlan,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: UygulamaRenkleri.kenarlikGri),
                ),
                child: Text(
                  seciliUrun.urunAciklamasi,
                  style: const TextStyle(
                    color: UygulamaRenkleri.ikincilYazi,
                    fontSize: 14,
                    height: 1.55,
                  ),
                ),
              ),
              const SizedBox(height: 22),
              const Text(
                UygulamaMetinleri.ozellikler,
                style: TextStyle(
                  color: UygulamaRenkleri.anaYazi,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              _ozelliklerAlani(gosterilecekOzellikler),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _altSepeteEkleCubugu(context, seciliUrun),
    );
  }

  Widget _buyukUrunGorseli(UrunModeli seciliUrun) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: UygulamaRenkleri.kartArkaPlan,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: UygulamaRenkleri.kenarlikGri),
        boxShadow: [
          BoxShadow(
            color: UygulamaRenkleri.anaYazi.withValues(alpha: 0.04),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      padding: const EdgeInsets.all(10),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: AspectRatio(
          aspectRatio: 1.08,
          child: Container(
            color: UygulamaRenkleri.yuzeyGri,
            child: _gorselOlustur(seciliUrun.urunResmi),
          ),
        ),
      ),
    );
  }

  Widget _gorselOlustur(String resimYolu) {
    if (resimYolu.isEmpty) {
      return _yedekGorselIkonu();
    }
    if (!resimYolu.startsWith('http')) {
      return Image.asset(
        resimYolu,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => _yedekGorselIkonu(),
      );
    }
    return Image.network(
      resimYolu,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, yuklemeDurumu) {
        if (yuklemeDurumu == null) return child;
        return const Center(
          child: CircularProgressIndicator(color: UygulamaRenkleri.koyuButon),
        );
      },
      errorBuilder: (_, _, _) => _yedekGorselIkonu(),
    );
  }

  Widget _yedekGorselIkonu() {
    return const Center(
      child: Icon(
        Icons.devices_other_rounded,
        size: 64,
        color: UygulamaRenkleri.ikincilYazi,
      ),
    );
  }

  Widget _kategoriVeStokSatiri(UrunModeli seciliUrun) {
    return Wrap(
      spacing: 10,
      runSpacing: 8,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: UygulamaRenkleri.yumusakVurguYuzey,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            seciliUrun.kategori,
            style: const TextStyle(
              color: UygulamaRenkleri.vurguMavi,
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: (seciliUrun.stokDurumu
                    ? UygulamaRenkleri.basariYesil
                    : UygulamaRenkleri.hataKirmizi)
                .withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                seciliUrun.stokDurumu
                    ? Icons.check_circle_outline_rounded
                    : Icons.cancel_outlined,
                size: 14,
                color: seciliUrun.stokDurumu
                    ? UygulamaRenkleri.basariYesil
                    : UygulamaRenkleri.hataKirmizi,
              ),
              const SizedBox(width: 5),
              Text(
                seciliUrun.stokDurumu ? 'Stokta Var' : 'Stokta Yok',
                style: TextStyle(
                  color: seciliUrun.stokDurumu
                      ? UygulamaRenkleri.basariYesil
                      : UygulamaRenkleri.hataKirmizi,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _ozelliklerAlani(Map<String, String> ozellikler) {
    final List<MapEntry<String, String>> girdiler = ozellikler.entries.toList();

    return LayoutBuilder(
      builder: (context, kisitlar) {
        final double kutuGenisligi = girdiler.length <= 2
            ? (kisitlar.maxWidth - 10) / 2
            : (kisitlar.maxWidth - 20) / 3;

        return Wrap(
          spacing: 10,
          runSpacing: 10,
          children: girdiler.map((MapEntry<String, String> girdi) {
            return Container(
              width: kutuGenisligi.clamp(100, kisitlar.maxWidth),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              decoration: BoxDecoration(
                color: UygulamaRenkleri.kartArkaPlan,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: UygulamaRenkleri.kenarlikGri),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _ozellikBasliginiTurkcelestir(girdi.key),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: UygulamaRenkleri.ikincilYazi,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.4,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    girdi.value,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: UygulamaRenkleri.anaYazi,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        );
      },
    );
  }

  Widget _altSepeteEkleCubugu(BuildContext context, UrunModeli seciliUrun) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 18),
      decoration: BoxDecoration(
        color: UygulamaRenkleri.kartArkaPlan,
        border: const Border(
          top: BorderSide(color: UygulamaRenkleri.kenarlikGri),
        ),
        boxShadow: [
          BoxShadow(
            color: UygulamaRenkleri.anaYazi.withValues(alpha: 0.05),
            blurRadius: 14,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Flexible(
              flex: 4,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Fiyat',
                    style: TextStyle(
                      color: UygulamaRenkleri.ikincilYazi,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 2),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      seciliUrun.bicimliFiyat,
                      style: const TextStyle(
                        color: UygulamaRenkleri.vurguMavi,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              flex: 6,
              child: ElevatedButton(
                onPressed: seciliUrun.stokDurumu
                    ? () {
                        final SepetSaglayici? sepet =
                            SepetSaglayici.of(context);
                        if (sepet != null) {
                          sepet.sepeteEkle(seciliUrun);
                        } else {
                          sepeteEkle?.call(seciliUrun);
                        }
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              content: Text(
                                '${seciliUrun.urunAdi} sepete eklendi.',
                              ),
                              behavior: SnackBarBehavior.floating,
                              backgroundColor: UygulamaRenkleri.koyuButon,
                              duration: const Duration(seconds: 2),
                              action: SnackBarAction(
                                label: 'Sepete Git',
                                textColor: Colors.white,
                                onPressed: () {
                                  ScaffoldMessenger.of(
                                    context,
                                  ).hideCurrentSnackBar();
                                  Navigator.pushNamed(
                                    context,
                                    RotaSabitleri.sepet,
                                  );
                                },
                              ),
                            ),
                          );
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: UygulamaRenkleri.koyuButon,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 15,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.add_shopping_cart_rounded, size: 19),
                      SizedBox(width: 8),
                      Text(
                        UygulamaMetinleri.sepeteEkle,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
