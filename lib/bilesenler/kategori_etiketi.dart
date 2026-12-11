import 'package:flutter/material.dart';
import '../sabitler/uygulama_renkleri.dart';

class KategoriEtiketi extends StatelessWidget {
  const KategoriEtiketi({
    super.key,
    required this.kategoriAdi,
    required this.seciliMi,
    required this.tiklandiginda,
  });

  final String kategoriAdi;
  final bool seciliMi;
  final VoidCallback tiklandiginda;

  IconData _kategoriIkonuGetir(String kategori) {
    switch (kategori) {
      case 'Telefonlar':
        return Icons.smartphone_rounded;
      case 'Bilgisayarlar':
        return Icons.laptop_mac_rounded;
      case 'Tabletler':
        return Icons.tablet_mac_rounded;
      case 'Giyilebilir':
        return Icons.watch_rounded;
      case 'Ses Sistemleri':
        return Icons.headphones_rounded;
      default:
        return Icons.grid_view_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: tiklandiginda,
      borderRadius: BorderRadius.circular(12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: seciliMi
              ? UygulamaRenkleri.koyuButon
              : UygulamaRenkleri.kartArkaPlan,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: seciliMi
                ? UygulamaRenkleri.koyuButon
                : UygulamaRenkleri.kenarlikGri,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              _kategoriIkonuGetir(kategoriAdi),
              size: 17,
              color: seciliMi ? Colors.white : UygulamaRenkleri.ikincilYazi,
            ),
            const SizedBox(width: 7),
            Text(
              kategoriAdi,
              style: TextStyle(
                color: seciliMi ? Colors.white : UygulamaRenkleri.anaYazi,
                fontSize: 13.5,
                fontWeight: seciliMi ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
