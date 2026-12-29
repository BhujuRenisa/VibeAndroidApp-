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
          padding: const EdgeInsets.all(20),
          children: [
            const Center(
              child: CircleAvatar(
                radius: 55,
                backgroundColor: AppColorsCore.button,
                child: Icon(
                  Icons.person,
                  size: 60,
                  color: AppColorsCore.textDark,
                ),
              ),
            ),

            const SizedBox(height: 14),

            const Center(
              child: Text(
                'Tiffinay, 22',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: AppColorsCore.textDark,
                ),
              ),
            ),

            const SizedBox(height: 6),

            const Center(
              child: Text(
                'Looking to meet new people and make connections.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: AppColorsCore.textGrey,
                ),
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'My Interests',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColorsCore.textDark,
              ),
            ),

            const SizedBox(height: 12),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _interest('Music'),
                _interest('Movies'),
                _interest('Travel'),
                _interest('Photography'),
                _interest('Reading'),
              ],
            ),

            const SizedBox(height: 25),

            const Text(
              'Personal Information',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColorsCore.textDark,
              ),
            ),

            const SizedBox(height: 12),

            _info('Name', 'Tiffinay'),
            _info('Age', '22'),
            _info('Location', 'Kathmandu'),
          ],
        ),
      ),
    );
  }

  Widget _interest(String interest) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 9,
      ),
      decoration: BoxDecoration(
        color: AppColorsCore.button,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        interest,
        style: const TextStyle(
          color: AppColorsCore.textDark,
          fontSize: 13,
        ),
      ),
    );
  }

  Widget _info(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Text(
              title,
              style: const TextStyle(
                color: AppColorsCore.textGrey,
                fontSize: 14,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: AppColorsCore.textDark,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
