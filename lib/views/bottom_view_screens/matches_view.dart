import 'package:material_ui/material_ui.dart';
import 'package:vibe/core/app_colors_core.dart';
import 'package:vibe/widgets/match_card_widget.dart';

class MatchesView extends StatelessWidget {
  const MatchesView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: ColoredBox(
        color: AppColorsCore.background,

        child: ListView(
          padding: const EdgeInsets.all(16),

          children: const [
            // Page Header
            Row(
              children: [
                Icon(
                  Icons.arrow_back,
                  color: AppColorsCore.textDark,
                ),

                SizedBox(width: 10),

                Text(
                  'Matches',
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: AppColorsCore.textDark,
                  ),
                ),
              ],
            ),

            SizedBox(height: 24),

            // Section Heading
            Text(
              'YOUR CONNECTIONS',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: AppColorsCore.textDark,
              ),
            ),

            SizedBox(height: 12),

            // Match Card 1
            MatchCardWidget(
              name: 'Sarah',
              age: 21,
              matchPercentage: 86,
              interests: [
                'Photography',
                'Anime',
                'Hiking',
              ],
            ),

            // Match Card 2
            MatchCardWidget(
              name: 'Alex',
              age: 22,
              matchPercentage: 79,
              interests: [
                'Music',
                'Travel',
                'Movies',
              ],
            ),

            // Match Card 3
            MatchCardWidget(
              name: 'Emily',
              age: 20,
              matchPercentage: 75,
              interests: [
                'Art',
                'Reading',
                'Photography',
              ],
            ),

            // Match Card 4
            MatchCardWidget(
              name: 'Daniel',
              age: 23,
              matchPercentage: 72,
              interests: [
                'Gaming',
                'Music',
                'Sports',
              ],
            ),
          ],
        ),
      ),
    );
  }
}
