import 'package:material_ui/material_ui.dart';
import 'package:vibe/core/app_colors_core.dart';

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
          Container(
            height: 170,
            width: double.infinity,
            alignment: Alignment.center,
            color: AppColorsCore.button,
            child: const Icon(Icons.person, size: 80),
          ),

          const SizedBox(height: 10),

          Text(
            '$name, $age • $matchPercentage% Vibe Match',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          Text(location),

          const SizedBox(height: 8),

          Text(bio),

          const SizedBox(height: 10),

          const Text(
            'Shared Interests',
            style: TextStyle(fontWeight: FontWeight.bold),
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
                  style: const TextStyle(fontSize: 12),
                ),
              );
            }).toList(),
          ),

          const Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: EdgeInsets.only(top: 12),
              child: Text(
                'View Full Profile',
                style: TextStyle(color: AppColorsCore.accent),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
