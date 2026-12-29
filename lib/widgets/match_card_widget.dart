import 'package:material_ui/material_ui.dart';
import 'package:vibe/core/app_colors_core.dart';

class MatchCardWidget extends StatelessWidget {
  const MatchCardWidget({
    super.key,
    required this.name,
    required this.age,
    required this.matchPercentage,
    required this.interests,
  });

  final String name;
  final int age;
  final int matchPercentage;
  final List<String> interests;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColorsCore.field,
        borderRadius: BorderRadius.circular(16),
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Profile Picture
          const CircleAvatar(
            radius: 28,
            backgroundColor: AppColorsCore.button,
            child: Icon(
              Icons.person,
              color: AppColorsCore.textDark,
            ),
          ),

          const SizedBox(width: 12),

          // Match Information
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$name, $age',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColorsCore.textDark,
                  ),
                ),

                const SizedBox(height: 4),

                // Interests
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: interests.map((interest) {
                    return Text(
                      interest,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColorsCore.textGrey,
                      ),
                    );
                  }).toList(),
                ),

                const SizedBox(height: 8),

                const Text(
                  'View Profile',
                  style: TextStyle(
                    color: AppColorsCore.accent,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          // Match Percentage
          Text(
            '$matchPercentage%',
            style: const TextStyle(
              color: AppColorsCore.accent,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }
}
