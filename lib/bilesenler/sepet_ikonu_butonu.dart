import 'package:flutter/material.dart';
import '../sabitler/uygulama_renkleri.dart';

class SepetIkonuButonu extends StatelessWidget {
  const SepetIkonuButonu({
    super.key,
    required this.sepetUrunSayisi,
    required this.tiklandiginda,
  });

  final int sepetUrunSayisi;
  final VoidCallback tiklandiginda;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: tiklandiginda,
      borderRadius: BorderRadius.circular(14),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: UygulamaRenkleri.kartArkaPlan,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: UygulamaRenkleri.kenarlikGri),
            ),
            child: const Icon(
              Icons.shopping_bag_outlined,
              color: UygulamaRenkleri.anaYazi,
              size: 22,
            ),
          ),
          if (sepetUrunSayisi > 0)
            Positioned(
              right: -4,
              top: -4,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
                decoration: BoxDecoration(
                  color: UygulamaRenkleri.koyuButon,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: UygulamaRenkleri.arkaPlan,
                    width: 1.5,
                  ),
                ),
                child: Text(
                  sepetUrunSayisi > 99 ? '99+' : '$sepetUrunSayisi',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
