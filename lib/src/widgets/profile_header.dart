import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

class ProfileHeader extends StatelessWidget {
  final String name;
  final String email;
  final String level;

  const ProfileHeader({
    super.key,
    required this.name,
    required this.email,
    required this.level,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 310, // <--- AUMENTADO para arreglar el problema visual
      decoration: const BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(3),
            decoration: const BoxDecoration(
                color: AppColors.background, shape: BoxShape.circle),
            child: const CircleAvatar(
              radius: 45,
              backgroundImage: NetworkImage("https://i.pravatar.cc/150?img=11"),
            ),
          ),
          const SizedBox(height: 10),
          Text(name,
              style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textLight)),
          Text(email,
              style: const TextStyle(fontSize: 14, color: AppColors.textLight)),
          const SizedBox(height: 15),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.accent,
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                    color: AppColors.shadowLight,
                    blurRadius: 4,
                    offset: Offset(0, 2))
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.workspace_premium,
                    size: 18, color: AppColors.textPrimary),
                const SizedBox(width: 5),
                Text(level,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: AppColors.textPrimary)),
              ],
            ),
          ),
          const SizedBox(height: 25), // Espacio extra abajo
        ],
      ),
    );
  }
}
