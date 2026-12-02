import 'package:dw_barbershop/src/core/ui/barbershop_icons.dart';
import 'package:dw_barbershop/src/core/ui/constants.dart';
import 'package:flutter/material.dart';

/// Avatar redondo: mostra a foto, as iniciais do nome ou um ícone de pessoa.
class AvatarWidget extends StatelessWidget {
  const AvatarWidget({
    super.key,
    this.hideUploadingButton = false,
    this.name,
    this.imageUrl,
    this.size = 104,
  });

  final bool hideUploadingButton;
  final String? name;
  final String? imageUrl;
  final double size;

  /// Até duas iniciais ("Colab Teste" → "CT").
  static String initials(String name) {
    final parts =
        name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return '';
    final first = parts.first[0];
    final last = parts.length > 1 ? parts.last[0] : '';
    return (first + last).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final text = name == null ? '' : initials(name!);
    return SizedBox(
      height: size,
      width: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: ColorsConstants.browLight,
              border: Border.all(color: Colors.white, width: 3),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x1A000000),
                  blurRadius: 16,
                  offset: Offset(0, 6),
                ),
              ],
              image: imageUrl == null
                  ? null
                  : DecorationImage(
                      image: NetworkImage(imageUrl!), fit: BoxFit.cover),
            ),
            alignment: Alignment.center,
            child: imageUrl != null
                ? null
                : text.isEmpty
                    ? Icon(Icons.person_rounded,
                        size: size * 0.5, color: ColorsConstants.brow)
                    : Text(
                        text,
                        style: TextStyle(
                          color: ColorsConstants.brow,
                          fontWeight: FontWeight.w600,
                          fontSize: size * 0.34,
                        ),
                      ),
          ),
          if (!hideUploadingButton)
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: ColorsConstants.brow,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 3),
                ),
                child: const Icon(
                  BarbershopIcons.addEmployee,
                  size: 16,
                  color: Colors.white,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
