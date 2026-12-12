// En Flutter, todo el código fuente de la aplicación vive dentro de la carpeta `lib/`.
// Para mantener el proyecto ordenado y fácil de mantener, separamos la pantalla principal de sus piezas reutilizables:

// Organiza en fila horizontal (ProfileMetricsRow) los tres indicadores académicos usando `Row` y `Expanded`.

import 'package:flutter/material.dart';

import 'profile_metric_item.dart';

class ProfileMetricsRow extends StatelessWidget {
  const ProfileMetricsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
          child: ProfileMetricItem(
            icon: Icons.school_outlined,
            value: '9.4 / 10',
            label: 'Promedio',
          ),
        ),
        SizedBox(width: 8),
        Expanded(
          child: ProfileMetricItem(
            icon: Icons.code_rounded,
            value: '12 Proyectos',
            label: 'Entregados',
          ),
        ),
        SizedBox(width: 8),
        Expanded(
          child: ProfileMetricItem(
            icon: Icons.schedule_rounded,
            value: '320 Horas',
            label: 'Prácticas',
          ),
        ),
      ],
    );
  }
}
