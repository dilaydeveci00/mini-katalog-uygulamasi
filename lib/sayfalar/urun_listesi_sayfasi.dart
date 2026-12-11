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

class UrunListesiSayfasi extends StatefulWidget {
  const UrunListesiSayfasi({
    super.key,
    this.urunServisi = const UrunServisi(),
    this.sepetUrunSayisi = 0,
    this.baslangicKategorisi,
    this.baslangicAramaMetni,
  });

  final UrunServisi urunServisi;
  final int sepetUrunSayisi;
  final String? baslangicKategorisi;
  final String? baslangicAramaMetni;

  @override
  State<UrunListesiSayfasi> createState() => _UrunListesiSayfasiDurumu();
}

class _UrunListesiSayfasiDurumu extends State<UrunListesiSayfasi> {
  final TextEditingController _aramaDenetleyicisi = TextEditingController();

  List<UrunModeli> _tumUrunler = const [];
  List<String> _kategoriListesi = const [UygulamaMetinleri.tumu];
  String _seciliKategori = UygulamaMetinleri.tumu;
  String _aramaMetni = '';
  bool _yukleniyorMu = true;
  bool _baslangicParametreleriOkunduMu = false;
  String? _hataMesaji;
  String? _bilgiMesaji;

  @override
  void initState() {
    super.initState();
    if (widget.baslangicKategorisi != null &&
        widget.baslangicKategorisi!.isNotEmpty) {
      _seciliKategori = widget.baslangicKategorisi!;
    }
    if (widget.baslangicAramaMetni != null &&
        widget.baslangicAramaMetni!.isNotEmpty) {
      _aramaMetni = widget.baslangicAramaMetni!;
      _aramaDenetleyicisi.text = _aramaMetni;
    }
    _urunleriYukle();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_baslangicParametreleriOkunduMu) return;
    _baslangicParametreleriOkunduMu = true;

    final Object? rotaParametresi = ModalRoute.of(context)?.settings.arguments;
    if (rotaParametresi is Map<String, dynamic>) {
      final dynamic kategori = rotaParametresi['kategori'];
      final dynamic arama = rotaParametresi['aramaMetni'];
      if (kategori is String && kategori.isNotEmpty) {
        _seciliKategori = kategori;
      }
      if (arama is String && arama.isNotEmpty) {
        _aramaMetni = arama;
        _aramaDenetleyicisi.text = arama;
      }
    }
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
      final List<String> kategoriler =
          widget.urunServisi.kategorileriGetir(sonuc.urunListesi);
      setState(() {
        _tumUrunler = sonuc.urunListesi;
        _kategoriListesi = kategoriler;
        if (!kategoriler.contains(_seciliKategori)) {
          _seciliKategori = UygulamaMetinleri.tumu;
        }
        _bilgiMesaji = sonuc.bilgiMesaji;
        _yukleniyorMu = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _hataMesaji =
            'Ürün listesi yüklenirken bir hata oluştu. Lütfen tekrar deneyin.';
        _yukleniyorMu = false;
      });
    }
  }

  List<UrunModeli> _filtrelenmisUrunleriGetir() {
    return widget.urunServisi.urunleriFiltrele(
      urunListesi: _tumUrunler,
      seciliKategori: _seciliKategori,
      aramaMetni: _aramaMetni,
    );
  }

  void _filtreleriSifirla() {
    _aramaDenetleyicisi.clear();
    setState(() {
      _aramaMetni = '';
      _seciliKategori = UygulamaMetinleri.tumu;
    });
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
    final List<UrunModeli> filtrelenmisUrunler = _filtrelenmisUrunleriGetir();
    final bool filtreAktifMi = _aramaMetni.trim().isNotEmpty ||
        _seciliKategori != UygulamaMetinleri.tumu;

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
          UygulamaMetinleri.tumUrunler,
          style: TextStyle(
            color: UygulamaRenkleri.anaYazi,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: SepetIkonuButonu(
              sepetUrunSayisi:
                  SepetSaglayici.of(context)?.toplamUrunAdedi ??
                  widget.sepetUrunSayisi,
              tiklandiginda: _sepetiAc,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: AramaCubugu(
                denetleyici: _aramaDenetleyicisi,
                degistiginde: (String yeniDeger) {
                  setState(() {
                    _aramaMetni = yeniDeger;
                  });
                },
              ),
            ),
            SizedBox(
              height: 42,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _kategoriListesi.length,
                itemBuilder: (context, indeks) {
                  final String kategori = _kategoriListesi[indeks];
                  return Padding(
                    padding: EdgeInsets.only(
                      right: indeks == _kategoriListesi.length - 1 ? 0 : 10,
                    ),
                    child: KategoriEtiketi(
                      kategoriAdi: kategori,
                      seciliMi: _seciliKategori == kategori,
                      tiklandiginda: () {
                        setState(() {
                          _seciliKategori = kategori;
                        });
                      },
                    ),
                  );
                },
              ),
            ),
            if (_bilgiMesaji != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: _bilgiSeridi(_bilgiMesaji!),
              ),
            if (!_yukleniyorMu && _hataMesaji == null)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${filtrelenmisUrunler.length} ürün listeleniyor',
                      style: const TextStyle(
                        color: UygulamaRenkleri.ikincilYazi,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (filtreAktifMi)
                      GestureDetector(
                        onTap: _filtreleriSifirla,
                        child: const Text(
                          'Filtreyi Temizle',
                          style: TextStyle(
                            color: UygulamaRenkleri.vurguMavi,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            Expanded(
              child: _icerikAlaniOlustur(filtrelenmisUrunler, filtreAktifMi),
            ),
          ],
        ),
      ),
    );
  }

  Widget _icerikAlaniOlustur(
    List<UrunModeli> urunListesi,
    bool filtreAktifMi,
  ) {
    if (_yukleniyorMu) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(color: UygulamaRenkleri.koyuButon),
            SizedBox(height: 14),
            Text(
              'Ürünler yükleniyor...',
              style: TextStyle(
                color: UygulamaRenkleri.ikincilYazi,
                fontSize: 14,
              ),
            ),
          ],
        ),
      );
    }

    if (_hataMesaji != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: UygulamaRenkleri.kartArkaPlan,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: UygulamaRenkleri.kenarlikGri),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.error_outline_rounded,
                  size: 44,
                  color: UygulamaRenkleri.hataKirmizi,
                ),
                const SizedBox(height: 12),
                Text(
                  _hataMesaji!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: UygulamaRenkleri.anaYazi,
                    fontSize: 14.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _urunleriYukle,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: UygulamaRenkleri.koyuButon,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Tekrar Dene'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    if (urunListesi.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: UygulamaRenkleri.kartArkaPlan,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: UygulamaRenkleri.kenarlikGri),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.inventory_2_outlined,
                  size: 46,
                  color: UygulamaRenkleri.ikincilYazi,
                ),
                const SizedBox(height: 12),
                const Text(
                  'Gösterilecek ürün bulunamadı',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: UygulamaRenkleri.anaYazi,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Farklı bir arama kelimesi deneyebilir veya seçili filtreleri temizleyebilirsiniz.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: UygulamaRenkleri.ikincilYazi,
                    fontSize: 13.5,
                  ),
                ),
                if (filtreAktifMi) ...[
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _filtreleriSifirla,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: UygulamaRenkleri.koyuButon,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Filtreleri Sıfırla'),
                  ),
                ],
              ],
            ),
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _urunleriYukle,
      color: UygulamaRenkleri.koyuButon,
      child: LayoutBuilder(
        builder: (context, kisitlar) {
          final int sutunSayisi = kisitlar.maxWidth >= 820
              ? 4
              : kisitlar.maxWidth >= 560
                  ? 3
                  : 2;

          return GridView.builder(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 6, 20, 24),
            itemCount: urunListesi.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: sutunSayisi,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              mainAxisExtent: 238,
            ),
            itemBuilder: (context, indeks) {
              final UrunModeli urun = urunListesi[indeks];
              return UrunKarti(
                urun: urun,
                tiklandiginda: () => _urunDetayiniAc(urun),
              );
            },
          );
        },
      ),
    );
  }

  Widget _bilgiSeridi(String mesaj) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: UygulamaRenkleri.yumusakVurguYuzey,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: UygulamaRenkleri.kenarlikGri),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.info_outline_rounded,
            size: 18,
            color: UygulamaRenkleri.vurguMavi,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              mesaj,
              style: const TextStyle(
                color: UygulamaRenkleri.anaYazi,
                fontSize: 12.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
