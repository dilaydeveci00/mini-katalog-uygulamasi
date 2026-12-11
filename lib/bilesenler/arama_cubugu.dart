import 'package:flutter/material.dart';
import '../sabitler/uygulama_metinleri.dart';
import '../sabitler/uygulama_renkleri.dart';

class AramaCubugu extends StatelessWidget {
  const AramaCubugu({
    super.key,
    required this.denetleyici,
    required this.degistiginde,
    this.gonderildiginde,
    this.temizlendiginde,
    this.ipucuMetni = UygulamaMetinleri.aramaIpucu,
  });

  final TextEditingController denetleyici;
  final ValueChanged<String> degistiginde;
  final ValueChanged<String>? gonderildiginde;
  final VoidCallback? temizlendiginde;
  final String ipucuMetni;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: UygulamaRenkleri.kartArkaPlan,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: UygulamaRenkleri.kenarlikGri),
      ),
      child: TextField(
        controller: denetleyici,
        onChanged: degistiginde,
        onSubmitted: gonderildiginde,
        textInputAction: TextInputAction.search,
        style: const TextStyle(
          color: UygulamaRenkleri.anaYazi,
          fontSize: 15,
        ),
        decoration: InputDecoration(
          hintText: ipucuMetni,
          hintStyle: const TextStyle(
            color: UygulamaRenkleri.ikincilYazi,
            fontSize: 15,
          ),
          prefixIcon: const Icon(
            Icons.search_rounded,
            color: UygulamaRenkleri.ikincilYazi,
            size: 22,
          ),
          suffixIcon: denetleyici.text.isNotEmpty
              ? IconButton(
                  tooltip: 'Aramayı temizle',
                  icon: const Icon(
                    Icons.close_rounded,
                    color: UygulamaRenkleri.ikincilYazi,
                    size: 20,
                  ),
                  onPressed: () {
                    denetleyici.clear();
                    degistiginde('');
                    temizlendiginde?.call();
                  },
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 13,
          ),
        ),
      ),
    );
  }
}
