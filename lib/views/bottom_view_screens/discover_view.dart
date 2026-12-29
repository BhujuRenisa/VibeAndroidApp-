import 'package:material_ui/material_ui.dart';
import 'package:vibe/core/app_colors_core.dart';
import 'package:vibe/widgets/profile_card_widget.dart';

class DiscoverView extends StatelessWidget {
  const DiscoverView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: ColoredBox(
        color: AppColorsCore.background,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Header
            const Row(
              children: [
                Expanded(
                  child: Text(
                    'Discover',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                      color: AppColorsCore.textDark,
                    ),
                  ),
                ),
                Icon(Icons.search),
                SizedBox(width: 12),
                Icon(Icons.tune),
                SizedBox(width: 12),
                Icon(Icons.notifications),
              ],
            ),

            const SizedBox(height: 16),

            // Greeting
            const Text(
              'Good Morning, User',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: AppColorsCore.textDark,
              ),
            ),

            const Text(
              'Find People who match your vibe',
              style: TextStyle(
                color: AppColorsCore.textGrey,
              ),
            ),

            const SizedBox(height: 12),

            // Recommendation Filters
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _chip('✓ Recommended'),
                _chip('Highest Match'),
                _chip('Nearby'),
              ],
            ),

            const SizedBox(height: 12),

            // Shake to Discover
            Container(
              padding: const EdgeInsets.all(12),
              decoration: _box(),
              child: const Row(
                children: [
                  Icon(
                    Icons.vibration,
                    color: AppColorsCore.accent,
                  ),
                  SizedBox(width: 10),

                  Expanded(
                    child: Text(
                      'Can’t decide? Shake your phone!\n'
                      'Get an instant surprise vibe match',
                      style: TextStyle(fontSize: 12),
                    ),
                  ),

                  Text(
                    'Shake',
                    style: TextStyle(
                      color: AppColorsCore.accent,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Recommended Profile 1
            const ProfileCardWidget(
              name: 'Sarah',
              age: 21,
              matchPercentage: 86,
              location: 'Kathmandu',
              bio:
                  'Book lover who enjoys discovering new music, '
                  'hidden rooftop bookshops, and pottery.',
              interests: [
                'Photography',
                'Anime',
                'Pop',
                'Hiking',
              ],
            ),

            const SizedBox(height: 12),

            // Recommended Profile 2
            const ProfileCardWidget(
              name: 'Alex',
              age: 22,
              matchPercentage: 79,
              location: 'Pokhara',
              bio:
                  'Music enthusiast who loves travelling '
                  'and exploring new places.',
              interests: [
                'Music',
                'Travel',
                'Photography',
              ],
            ),

            const SizedBox(height: 12),

            // Recommended Profile 3
            const ProfileCardWidget(
              name: 'Emily',
              age: 20,
              matchPercentage: 75,
              location: 'Bhaktapur',
              bio:
                  'Creative soul who enjoys painting, '
                  'reading books, and watching movies.',
              interests: [
                'Art',
                'Reading',
                'Movies',
              ],
            ),

            const SizedBox(height: 20),

            // Action Buttons (UI only)
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CircleAvatar(
                  backgroundColor: AppColorsCore.field,
                  child: Icon(
                    Icons.close,
                    color: AppColorsCore.textDark,
                  ),
                ),

                CircleAvatar(
                  backgroundColor: AppColorsCore.field,
                  child: Icon(
                    Icons.star,
                    color: AppColorsCore.accent,
                  ),
                ),

                CircleAvatar(
                  backgroundColor: AppColorsCore.button,
                  child: Icon(
                    Icons.favorite,
                    color: AppColorsCore.textDark,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Common Box Decoration
  BoxDecoration _box() {
    return BoxDecoration(
      color: AppColorsCore.field,
      borderRadius: BorderRadius.circular(16),
    );
  }

  // Common Chip Widget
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
        style: const TextStyle(fontSize: 12),
      ),
    );
  }
}
