import 'package:flutter/material.dart';
import '../modeller/urun_modeli.dart';
import '../sabitler/uygulama_renkleri.dart';

class UrunKarti extends StatelessWidget {
  const UrunKarti({
    super.key,
    required this.urun,
    required this.tiklandiginda,
  });

  final UrunModeli urun;
  final VoidCallback tiklandiginda;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: UygulamaRenkleri.kartArkaPlan,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: tiklandiginda,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: UygulamaRenkleri.kenarlikGri),
            boxShadow: [
              BoxShadow(
                color: UygulamaRenkleri.anaYazi.withValues(alpha: 0.03),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    width: double.infinity,
                    color: UygulamaRenkleri.yuzeyGri,
                    child: _urunGorseliOlustur(),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                urun.urunAdi,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: UygulamaRenkleri.anaYazi,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                urun.kisaAciklama,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: UygulamaRenkleri.ikincilYazi,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        urun.bicimliFiyat,
                        maxLines: 1,
                        style: const TextStyle(
                          color: UygulamaRenkleri.vurguMavi,
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: UygulamaRenkleri.yumusakVurguYuzey,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'İncele',
                      style: TextStyle(
                        color: UygulamaRenkleri.vurguMavi,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _urunGorseliOlustur() {
    if (urun.urunResmi.isEmpty) {
      return _yedekUrunIkonu();
    }

    if (!urun.urunResmi.startsWith('http')) {
      return Image.asset(
        urun.urunResmi,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => _yedekUrunIkonu(),
      );
    }

    return Image.network(
      urun.urunResmi,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, yuklemeDurumu) {
        if (yuklemeDurumu == null) return child;
        return const Center(
          child: SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        );
      },
      errorBuilder: (_, _, _) => _yedekUrunIkonu(),
    );
  }

  Widget _yedekUrunIkonu() {
    return const Center(
      child: Icon(
        Icons.devices_other_rounded,
        size: 40,
        color: UygulamaRenkleri.ikincilYazi,
      ),
    );
  }
}
