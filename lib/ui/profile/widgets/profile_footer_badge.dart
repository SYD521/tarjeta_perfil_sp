// En Flutter, todo el código fuente de la aplicación vive dentro de la carpeta `lib/`.
// Para mantener el proyecto ordenado y fácil de mantener, separamos la pantalla principal de sus piezas reutilizables:

// Este widget muestra el bloque inferior (`ProfileFooterBadge`) con restricciones de ancho (`BoxConstraints`),
// un ícono de credencial y el texto del código y campus.

import 'package:flutter/material.dart';

class ProfileFooterBadge extends StatelessWidget {
  const ProfileFooterBadge({
    super.key,
    required this.codeText,
  });

  final String codeText;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 360),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFCBD5E1)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.badge_outlined,
              size: 18,
              color: Color(0xFF1E3A5F),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                codeText,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF334155),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
