// En Flutter, todo el código fuente de la aplicación vive dentro de la carpeta `lib/`.
// Para mantener el proyecto ordenado y fácil de mantener, separamos la pantalla principal de sus piezas reutilizables:

// Este widget muestra la identidad del estudiante (`ProfileIdentitySection`): nombre completo, carrera,
// insignia de estado ("7mo Semestre - Activo"), línea divisoria y descripción breve.

import 'package:flutter/material.dart';

class ProfileIdentitySection extends StatelessWidget {
  const ProfileIdentitySection({
    super.key,
    required this.fullName,
    required this.career,
    required this.statusLabel,
    required this.description,
  });

  final String fullName;
  final String career;
  final String statusLabel;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          fullName,
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1A2233),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          career,
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Color(0xFF3A5A8C),
          ),
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          decoration: BoxDecoration(
            color: const Color(0xFFE6F4EA),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFB7DFC2)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.verified_rounded,
                size: 15,
                color: Color(0xFF1E7E34),
              ),
              const SizedBox(width: 6),
              Text(
                statusLabel,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1E7E34),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Container(
          height: 1,
          width: double.infinity,
          decoration: const BoxDecoration(
            color: Color(0xFFE2E8F0),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          description,
          textAlign: TextAlign.center,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 13,
            height: 1.4,
            color: Color(0xFF4A5568),
          ),
        ),
      ],
    );
  }
}
