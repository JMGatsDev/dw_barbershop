import 'package:dw_barbershop/src/core/ui/constants.dart';
import 'package:flutter/material.dart';

/// Título e explicação curta no topo dos formulários.
class FormIntro extends StatelessWidget {
  const FormIntro({super.key, required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: ColorsConstants.textDark,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 14,
              color: ColorsConstants.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
