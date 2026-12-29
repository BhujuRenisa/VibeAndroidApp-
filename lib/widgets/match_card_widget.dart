import 'package:material_ui/material_ui.dart';
import 'package:vibe/theme/app_colors_core.dart';
import 'package:vibe/theme/app_text_styles.dart';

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
                  style: AppTextStyles.title,
                ),

                const SizedBox(height: 4),

                // Interests
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: interests.map((interest) {
                    return Text(
                      interest,
                      style: AppTextStyles.description,
                    );
                  }).toList(),
                ),

                const SizedBox(height: 8),

                Text(
                  'View Profile',
                  style: AppTextStyles.description.copyWith(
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
            style: AppTextStyles.title.copyWith(
              color: AppColorsCore.accent,
            ),
          ),
        ],
      ),
    );
  }
}
