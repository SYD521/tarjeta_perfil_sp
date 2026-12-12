// En Flutter, todo el código fuente de la aplicación vive dentro de la carpeta `lib/`.
// Para mantener el proyecto ordenado y fácil de mantener, separamos la pantalla principal de sus piezas reutilizables:

// este widget dibuja el encabezado superpuesto (`ProfileHeader`) usando un `Stack` para colocar un círculo
// con un ícono académico encima de un rectángulo de fondo.

import 'package:flutter/material.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.bannerColor,
    required this.avatarBackgroundColor,
    required this.avatarIconColor,
  });

  final Color bannerColor;
  final Color avatarBackgroundColor;
  final Color avatarIconColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 132,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Container(
            height: 96,
            width: double.infinity,
            decoration: BoxDecoration(
              color: bannerColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            child: Container(
              width: 76,
              height: 76,
              decoration: BoxDecoration(
                color: avatarBackgroundColor,
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white,
                  width: 4,
                ),
              ),
              child: Center(
                child: Icon(
                  Icons.school_rounded,
                  size: 36,
                  color: avatarIconColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
