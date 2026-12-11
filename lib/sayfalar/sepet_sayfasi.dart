import 'package:flutter/material.dart';
import '../modeller/sepet_urunu_modeli.dart';
import '../modeller/urun_modeli.dart';
import '../sabitler/uygulama_metinleri.dart';
import '../sabitler/uygulama_renkleri.dart';
import '../servisler/sepet_saglayici.dart';

class SepetSayfasi extends StatelessWidget {
  const SepetSayfasi({super.key});

  @override
  Widget build(BuildContext context) {
    final SepetSaglayici? sepet = SepetSaglayici.of(context);
    final List<SepetUrunuModeli> sepetListesi =
        sepet?.sepetListesi ?? const [];
    final double toplamTutar = sepet?.toplamTutar ?? 0;
    final int toplamAdet = sepet?.toplamUrunAdedi ?? 0;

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
          UygulamaMetinleri.sepet,
          style: TextStyle(
            color: UygulamaRenkleri.anaYazi,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          if (sepetListesi.isNotEmpty)
            TextButton(
              onPressed: () => sepet?.sepetiTemizle(),
              style: TextButton.styleFrom(
                foregroundColor: UygulamaRenkleri.hataKirmizi,
              ),
              child: const Text(
                'Temizle',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: sepetListesi.isEmpty
            ? _bosSepetEkrani(context)
            : Column(
                children: [
                  Expanded(
                    child: ListView.separated(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
                      itemCount: sepetListesi.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 12),
                      itemBuilder: (context, indeks) {
                        final SepetUrunuModeli kalem = sepetListesi[indeks];
                        return _sepetUrunKarti(context, kalem, sepet!);
                      },
                    ),
                  ),
                  _altOzetAlani(context, toplamAdet, toplamTutar, sepet!),
                ],
              ),
      ),
    );
  }

  Widget _bosSepetEkrani(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 92,
              height: 92,
              decoration: BoxDecoration(
                color: UygulamaRenkleri.yumusakVurguYuzey,
                borderRadius: BorderRadius.circular(28),
              ),
              child: const Icon(
                Icons.shopping_cart_outlined,
                size: 44,
                color: UygulamaRenkleri.vurguMavi,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              UygulamaMetinleri.sepetBos,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: UygulamaRenkleri.anaYazi,
                fontSize: 19,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              UygulamaMetinleri.sepetBosAciklama,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: UygulamaRenkleri.ikincilYazi,
                fontSize: 14,
                height: 1.45,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: UygulamaRenkleri.koyuButon,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 26,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                'Ürünleri Keşfet',
                style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 28),
            _simulasyonBilgiNotu(),
          ],
        ),
      ),
    );
  }

  Widget _sepetUrunKarti(
    BuildContext context,
    SepetUrunuModeli kalem,
    SepetSaglayici sepet,
  ) {
    final UrunModeli urun = kalem.urun;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: UygulamaRenkleri.kartArkaPlan,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: UygulamaRenkleri.kenarlikGri),
        boxShadow: [
          BoxShadow(
            color: UygulamaRenkleri.anaYazi.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Container(
              width: 78,
              height: 78,
              color: UygulamaRenkleri.yuzeyGri,
              child: _urunKucukGorsel(urun.urunResmi),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        urun.urunAdi,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: UygulamaRenkleri.anaYazi,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    InkWell(
                      onTap: () => sepet.sepettenCikar(urun.id),
                      borderRadius: BorderRadius.circular(8),
                      child: const Padding(
                        padding: EdgeInsets.all(4),
                        child: Icon(
                          Icons.delete_outline_rounded,
                          size: 20,
                          color: UygulamaRenkleri.hataKirmizi,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  urun.kategori,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: UygulamaRenkleri.ikincilYazi,
                    fontSize: 12.5,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          UrunModeli.fiyatiBicimlendir(
                            kalem.toplamFiyat,
                            paraBirimi: urun.paraBirimi,
                          ),
                          maxLines: 1,
                          style: const TextStyle(
                            color: UygulamaRenkleri.vurguMavi,
                            fontSize: 15.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    _adetKontrolButonlari(kalem, sepet),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _adetKontrolButonlari(
    SepetUrunuModeli kalem,
    SepetSaglayici sepet,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: UygulamaRenkleri.yuzeyGri,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: UygulamaRenkleri.kenarlikGri),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            onTap: () => sepet.sepetiGuncelle(kalem.urun.id, kalem.adet - 1),
            borderRadius: const BorderRadius.horizontal(
              left: Radius.circular(10),
            ),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 9, vertical: 6),
              child: Icon(
                Icons.remove_rounded,
                size: 16,
                color: UygulamaRenkleri.anaYazi,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              '${kalem.adet}',
              style: const TextStyle(
                color: UygulamaRenkleri.anaYazi,
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          InkWell(
            onTap: () => sepet.sepetiGuncelle(kalem.urun.id, kalem.adet + 1),
            borderRadius: const BorderRadius.horizontal(
              right: Radius.circular(10),
            ),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 9, vertical: 6),
              child: Icon(
                Icons.add_rounded,
                size: 16,
                color: UygulamaRenkleri.anaYazi,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _urunKucukGorsel(String resimYolu) {
    if (resimYolu.isEmpty) {
      return const Center(
        child: Icon(
          Icons.devices_other_rounded,
          size: 30,
          color: UygulamaRenkleri.ikincilYazi,
        ),
      );
    }
    if (!resimYolu.startsWith('http')) {
      return Image.asset(
        resimYolu,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => const Icon(
          Icons.devices_other_rounded,
          color: UygulamaRenkleri.ikincilYazi,
        ),
      );
    }
    return Image.network(
      resimYolu,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => const Icon(
        Icons.devices_other_rounded,
        color: UygulamaRenkleri.ikincilYazi,
      ),
    );
  }

  Widget _altOzetAlani(
    BuildContext context,
    int toplamAdet,
    double toplamTutar,
    SepetSaglayici sepet,
  ) {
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
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _simulasyonBilgiNotu(),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      UygulamaMetinleri.toplamTutar,
                      style: TextStyle(
                        color: UygulamaRenkleri.ikincilYazi,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      '$toplamAdet ürün',
                      style: const TextStyle(
                        color: UygulamaRenkleri.ikincilYazi,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerRight,
                  child: Text(
                    UrunModeli.fiyatiBicimlendir(toplamTutar),
                    style: const TextStyle(
                      color: UygulamaRenkleri.anaYazi,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () =>
                  _simulasyonOnayiGoster(context, toplamAdet, toplamTutar, sepet),
              style: ElevatedButton.styleFrom(
                backgroundColor: UygulamaRenkleri.koyuButon,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                UygulamaMetinleri.siparisiOnayla,
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _simulasyonBilgiNotu() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: UygulamaRenkleri.yuzeyGri,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Row(
        children: [
          Icon(
            Icons.info_outline_rounded,
            size: 16,
            color: UygulamaRenkleri.ikincilYazi,
          ),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              'Bu sepet eğitim amaçlı bir simülasyondur; gerçek ödeme işlemi yapılmaz.',
              style: TextStyle(
                color: UygulamaRenkleri.ikincilYazi,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _simulasyonOnayiGoster(
    BuildContext context,
    int toplamAdet,
    double toplamTutar,
    SepetSaglayici sepet,
  ) {
    showDialog<void>(
      context: context,
      builder: (BuildContext diyalogBaglami) {
        return AlertDialog(
          backgroundColor: UygulamaRenkleri.kartArkaPlan,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Row(
            children: [
              Icon(
                Icons.check_circle_outline_rounded,
                color: UygulamaRenkleri.basariYesil,
              ),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Simülasyon Tamamlandı',
                  style: TextStyle(
                    color: UygulamaRenkleri.anaYazi,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          content: Text(
            '$toplamAdet ürün için toplam ${UrunModeli.fiyatiBicimlendir(toplamTutar)} tutarındaki sepet simülasyonu başarıyla onaylandı.',
            style: const TextStyle(
              color: UygulamaRenkleri.ikincilYazi,
              fontSize: 14,
              height: 1.45,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(diyalogBaglami),
              child: const Text('Kapat'),
            ),
            ElevatedButton(
              onPressed: () {
                sepet.sepetiTemizle();
                Navigator.pop(diyalogBaglami);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: UygulamaRenkleri.koyuButon,
                foregroundColor: Colors.white,
                elevation: 0,
              ),
              child: const Text('Sepeti Temizle'),
            ),
          ],
        );
      },
    );
  }
}
