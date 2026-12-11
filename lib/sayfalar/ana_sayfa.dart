import 'package:flutter/material.dart';
import '../bilesenler/arama_cubugu.dart';
import '../bilesenler/kategori_etiketi.dart';
import '../bilesenler/sepet_ikonu_butonu.dart';
import '../bilesenler/urun_karti.dart';
import '../modeller/urun_modeli.dart';
import '../sabitler/rota_sabitleri.dart';
import '../sabitler/uygulama_metinleri.dart';
import '../sabitler/uygulama_renkleri.dart';
import '../servisler/sepet_saglayici.dart';
import '../servisler/urun_servisi.dart';
import 'urun_detay_sayfasi.dart';

class AnaSayfa extends StatefulWidget {
  const AnaSayfa({
    super.key,
    this.urunServisi = const UrunServisi(),
    this.sepetUrunSayisi = 0,
  });

  final UrunServisi urunServisi;
  final int sepetUrunSayisi;

  @override
  State<AnaSayfa> createState() => _AnaSayfaDurumu();
}

class _AnaSayfaDurumu extends State<AnaSayfa> {
  final TextEditingController _aramaDenetleyicisi = TextEditingController();

  List<UrunModeli> _tumUrunler = const [];
  List<String> _kategoriListesi = const [UygulamaMetinleri.tumu];
  String _seciliKategori = UygulamaMetinleri.tumu;
  String _aramaMetni = '';
  bool _yukleniyorMu = true;
  String? _hataMesaji;
  String? _bilgiMesaji;

  @override
  void initState() {
    super.initState();
    _urunleriYukle();
  }

  @override
  void dispose() {
    _aramaDenetleyicisi.dispose();
    super.dispose();
  }

  Future<void> _urunleriYukle() async {
    setState(() {
      _yukleniyorMu = true;
      _hataMesaji = null;
    });

    try {
      final UrunYuklemeSonucu sonuc = await widget.urunServisi.urunleriGetir();
      if (!mounted) return;
      setState(() {
        _tumUrunler = sonuc.urunListesi;
        _kategoriListesi =
            widget.urunServisi.kategorileriGetir(sonuc.urunListesi);
        _bilgiMesaji = sonuc.bilgiMesaji;
        _yukleniyorMu = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _hataMesaji = 'Ürünler yüklenirken bir sorun oluştu.';
        _yukleniyorMu = false;
      });
    }
  }

  List<UrunModeli> _oneCikanUrunleriGetir() {
    final List<UrunModeli> filtrelenmis = widget.urunServisi.urunleriFiltrele(
      urunListesi: _tumUrunler,
      seciliKategori: _seciliKategori,
      aramaMetni: _aramaMetni,
    );
    if (filtrelenmis.length <= 6) {
      return filtrelenmis;
    }
    return filtrelenmis.take(6).toList();
  }

  void _urunListesiniAc({String? baslangicKategorisi, String? baslangicArama}) {
    Navigator.pushNamed(
      context,
      RotaSabitleri.urunListesi,
      arguments: {
        'kategori': baslangicKategorisi ?? _seciliKategori,
        'aramaMetni': baslangicArama ?? _aramaMetni,
      },
    );
  }

  void _urunDetayiniAc(UrunModeli seciliUrun) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        settings: RouteSettings(
          name: RotaSabitleri.urunDetay,
          arguments: seciliUrun,
        ),
        builder: (_) => UrunDetaySayfasi(
          sepetUrunSayisi: widget.sepetUrunSayisi,
        ),
      ),
    );
  }

  void _sepetiAc() {
    Navigator.pushNamed(context, RotaSabitleri.sepet);
  }

  @override
  Widget build(BuildContext context) {
    final List<UrunModeli> oneCikanlar = _oneCikanUrunleriGetir();

    return Scaffold(
      backgroundColor: UygulamaRenkleri.arkaPlan,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _urunleriYukle,
          color: UygulamaRenkleri.koyuButon,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _ustBaslikAlani(),
                const SizedBox(height: 18),
                AramaCubugu(
                  denetleyici: _aramaDenetleyicisi,
                  degistiginde: (String yeniDeger) {
                    setState(() {
                      _aramaMetni = yeniDeger;
                    });
                  },
                  gonderildiginde: (String aranan) {
                    _urunListesiniAc(baslangicArama: aranan);
                  },
                ),
                const SizedBox(height: 18),
                _bannerAlani(),
                if (_bilgiMesaji != null) ...[
                  const SizedBox(height: 12),
                  _bilgiSeridi(_bilgiMesaji!),
                ],
                const SizedBox(height: 22),
                _kategorilerBolumu(),
                const SizedBox(height: 24),
                _oneCikanlarBaslikSatiri(),
                const SizedBox(height: 14),
                _oneCikanlarIcerigi(oneCikanlar),
                const SizedBox(height: 24),
                _tumUrunlereErisimKarti(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _ustBaslikAlani() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                UygulamaMetinleri.kesfetBaslik,
                style: TextStyle(
                  color: UygulamaRenkleri.anaYazi,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
              ),
              SizedBox(height: 4),
              Text(
                UygulamaMetinleri.kesfetAltBaslik,
                style: TextStyle(
                  color: UygulamaRenkleri.ikincilYazi,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        SepetIkonuButonu(
          sepetUrunSayisi:
              SepetSaglayici.of(context)?.toplamUrunAdedi ??
              widget.sepetUrunSayisi,
          tiklandiginda: _sepetiAc,
        ),
      ],
    );
  }

  Widget _bannerAlani() {
    return GestureDetector(
      onTap: () => _urunListesiniAc(baslangicKategorisi: UygulamaMetinleri.tumu),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: UygulamaRenkleri.kenarlikGri),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(17),
          child: AspectRatio(
            aspectRatio: 2118 / 474,
            child: Image.network(
              UygulamaMetinleri.bannerGorselAdresi,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Image.asset(
                UygulamaMetinleri.yerelBannerYolu,
                fit: BoxFit.cover,
              ),
              loadingBuilder: (context, child, yuklemeDurumu) {
                if (yuklemeDurumu == null) return child;
                return Image.asset(
                  UygulamaMetinleri.yerelBannerYolu,
                  fit: BoxFit.cover,
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _bilgiSeridi(String mesaj) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: UygulamaRenkleri.yuzeyGri,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: UygulamaRenkleri.kenarlikGri),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.info_outline_rounded,
            size: 18,
            color: UygulamaRenkleri.ikincilYazi,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              mesaj,
              style: const TextStyle(
                color: UygulamaRenkleri.ikincilYazi,
                fontSize: 12.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _kategorilerBolumu() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          UygulamaMetinleri.kategoriler,
          style: TextStyle(
            color: UygulamaRenkleri.anaYazi,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 42,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _kategoriListesi.length,
            separatorBuilder: (_, _) => const SizedBox(width: 10),
            itemBuilder: (context, indeks) {
              final String kategori = _kategoriListesi[indeks];
              return KategoriEtiketi(
                kategoriAdi: kategori,
                seciliMi: _seciliKategori == kategori,
                tiklandiginda: () {
                  setState(() {
                    _seciliKategori = kategori;
                  });
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _oneCikanlarBaslikSatiri() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Expanded(
          child: Text(
            UygulamaMetinleri.oneCikanUrunler,
            style: TextStyle(
              color: UygulamaRenkleri.anaYazi,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        TextButton(
          onPressed: () => _urunListesiniAc(),
          style: TextButton.styleFrom(
            foregroundColor: UygulamaRenkleri.vurguMavi,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Tümünü Gör',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),
              SizedBox(width: 4),
              Icon(Icons.arrow_forward_ios_rounded, size: 13),
            ],
          ),
        ),
      ],
    );
  }

  Widget _oneCikanlarIcerigi(List<UrunModeli> oneCikanlar) {
    if (_yukleniyorMu) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 40),
        child: Center(
          child: CircularProgressIndicator(color: UygulamaRenkleri.koyuButon),
        ),
      );
    }

    if (_hataMesaji != null) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: UygulamaRenkleri.yuzeyGri,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            const Icon(
              Icons.wifi_off_rounded,
              size: 36,
              color: UygulamaRenkleri.ikincilYazi,
            ),
            const SizedBox(height: 10),
            Text(
              _hataMesaji!,
              textAlign: TextAlign.center,
              style: const TextStyle(color: UygulamaRenkleri.anaYazi),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _urunleriYukle,
              style: ElevatedButton.styleFrom(
                backgroundColor: UygulamaRenkleri.koyuButon,
                foregroundColor: Colors.white,
              ),
              child: const Text('Tekrar Dene'),
            ),
          ],
        ),
      );
    }

    if (oneCikanlar.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: UygulamaRenkleri.yuzeyGri,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Column(
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 36,
              color: UygulamaRenkleri.ikincilYazi,
            ),
            SizedBox(height: 8),
            Text(
              'Aramanızla eşleşen ürün bulunamadı.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: UygulamaRenkleri.anaYazi,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, kisitlar) {
        final int sutunSayisi = kisitlar.maxWidth >= 820
            ? 4
            : kisitlar.maxWidth >= 560
                ? 3
                : 2;

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: oneCikanlar.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: sutunSayisi,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            mainAxisExtent: 238,
          ),
          itemBuilder: (context, indeks) {
            final UrunModeli urun = oneCikanlar[indeks];
            return UrunKarti(
              urun: urun,
              tiklandiginda: () => _urunDetayiniAc(urun),
            );
          },
        );
      },
    );
  }

  Widget _tumUrunlereErisimKarti() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: UygulamaRenkleri.yumusakVurguYuzey,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: UygulamaRenkleri.kenarlikGri),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Tüm Kataloğu İncele',
                  style: TextStyle(
                    color: UygulamaRenkleri.anaYazi,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${_tumUrunler.length} ürün arasından filtreleme ve arama yapın.',
                  style: const TextStyle(
                    color: UygulamaRenkleri.ikincilYazi,
                    fontSize: 12.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          ElevatedButton(
            onPressed: () =>
                _urunListesiniAc(baslangicKategorisi: UygulamaMetinleri.tumu),
            style: ElevatedButton.styleFrom(
              backgroundColor: UygulamaRenkleri.koyuButon,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              UygulamaMetinleri.tumUrunler,
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}
