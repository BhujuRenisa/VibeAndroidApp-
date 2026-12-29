import 'package:material_ui/material_ui.dart';
import 'package:vibe/theme/app_colors_core.dart';
import 'package:vibe/theme/app_text_styles.dart';

class ProfileCardWidget extends StatelessWidget {
  const ProfileCardWidget({
    super.key,
    required this.name,
    required this.age,
    required this.matchPercentage,
    required this.location,
    required this.bio,
    required this.interests,
  });

  final String name;
  final int age;
  final int matchPercentage;
  final String location;
  final String bio;
  final List<String> interests;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColorsCore.field,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Profile Picture
          Container(
            height: 170,
            width: double.infinity,
            alignment: Alignment.center,
            color: AppColorsCore.button,
            child: const Icon(
              Icons.person,
              size: 80,
              color: AppColorsCore.textDark,
            ),
          ),

          const SizedBox(height: 10),

          // Name and Match Percentage
          Text(
            '$name, $age • $matchPercentage% Vibe Match',
            style: AppTextStyles.title,
          ),

          // Location
          Text(
            location,
            style: AppTextStyles.description,
          ),

          const SizedBox(height: 8),

          // Bio
          Text(
            bio,
            style: AppTextStyles.body,
          ),

          const SizedBox(height: 10),

          // Shared Interests
          const Text(
            'Shared Interests',
            style: AppTextStyles.title,
          ),

          const SizedBox(height: 8),

          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: interests.map((interest) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: AppColorsCore.button,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '✓ $interest',
                  style: AppTextStyles.description.copyWith(
                    color: AppColorsCore.textDark,
                  ),
                ),
              );
            }).toList(),
          ),

          // View Full Profile
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(
                'View Full Profile',
                style: AppTextStyles.description.copyWith(
                  color: AppColorsCore.accent,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
