import 'package:material_ui/material_ui.dart';
import 'package:vibe/core/app_colors_core.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: ColoredBox(
        color: AppColorsCore.background,

        child: ListView(
          padding: const EdgeInsets.all(16),

          children: [
            const SizedBox(height: 16),

            // Profile Picture
            const Center(
              child: CircleAvatar(
                radius: 40,
                backgroundColor: AppColorsCore.button,
                child: Icon(
                  Icons.person,
                  size: 40,
                  color: AppColorsCore.textDark,
                ),
              ),
            ),

            const SizedBox(height: 10),

            // User Information
            const Text(
              'User Name\nKathmandu, Bagmati\nBio',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: AppColorsCore.textDark,
              ),
            ),

            const SizedBox(height: 16),

            // My Vibe Section
            _section(
              'My Vibe  86%',
              [
                const LinearProgressIndicator(
                  value: 0.86,
                  color: AppColorsCore.accent,
                  backgroundColor: AppColorsCore.background,
                ),

                const SizedBox(height: 10),

                Center(
                  child: _chip('Retake Vibe Test'),
                ),
              ],
            ),

            // Looking For Section
            _section(
              'Looking for',
              [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _chip('Study Partner'),
                    _chip('Friendship'),
                  ],
                ),
              ],
            ),

            // Interests Section
            _section(
              'My Interests',
              [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _chip('✓ Pop'),
                    _chip('✓ Kpop'),
                    _chip('✓ Photography'),
                    _chip('✓ Hiking'),
                  ],
                ),
              ],
            ),

            // Profile Options
            _option('Edit Profile'),
            _option('Edit Interests'),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Section Widget
  Widget _section(String title, List<Widget> children) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: AppColorsCore.field,
        borderRadius: BorderRadius.circular(16),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColorsCore.textDark,
            ),
          ),

          const SizedBox(height: 10),

          ...children,
        ],
      ),
    );
  }

  // Chip Widget
  Widget _chip(String text) {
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
        text,
        style: const TextStyle(
          fontSize: 12,
          color: AppColorsCore.textDark,
        ),
      ),
    );
  }

  // Profile Option Widget
  Widget _option(String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 14,
      ),

      decoration: BoxDecoration(
        color: AppColorsCore.field,
        borderRadius: BorderRadius.circular(24),
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: AppColorsCore.textDark,
            ),
          ),

          const Icon(
            Icons.arrow_forward,
            color: AppColorsCore.textDark,
          ),
        ],
      ),
    );
  }
}
