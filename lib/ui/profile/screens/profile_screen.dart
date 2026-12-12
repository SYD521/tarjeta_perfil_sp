// esta es la pantalla principal
// le pusimos de nombre ProfileScreen porque es el perfil del estudiante
// los widgets de abajo estan separados por categorias para que sea mas facil entender
// los widgets estan en la carpeta widgets

// Este widget contiene la pantalla principal (`ProfileScreen`). Define el `Scaffold`, la barra superior (`AppBar`) y
// ensambla todas las secciones de la tarjeta centrada en pantalla.

import 'package:flutter/material.dart';
import '../widgets/profile_footer_badge.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_identity_section.dart';
import '../widgets/profile_metrics_row.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEEF2F6),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E3A5F),
        foregroundColor: Colors.white,
        centerTitle: true,
        leading: const Icon(Icons.arrow_back),
        title: const Text(
          'Perfil Académico',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.display_settings),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 420),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFDCE3EC)),
            ),
            child: const Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ProfileHeader(
                  bannerColor: Color(0xFF1E3A5F),
                  avatarBackgroundColor: Color(0xFFE8EFF7),
                  avatarIconColor: Color(0xFF1E3A5F),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(20, 12, 20, 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ProfileIdentitySection(
                        fullName: 'Samara E. Puga Pijal',
                        career: 'Estudiante de Desarrollo en Software',
                        statusLabel: '5to Semestre - Activo',
                        description:
                            'Apasionada por el desarrollo móvil con Flutter y la arquitectura de software. Encargada de los procesos comerciales en Prodispro.',
                      ),
                      SizedBox(height: 16),
                      ProfileMetricsRow(),
                      SizedBox(height: 16),
                      ProfileFooterBadge(
                        codeText: 'Código: 2026-880430 • Campus Central ITSI',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
