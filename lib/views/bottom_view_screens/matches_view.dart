import 'package:material_ui/material_ui.dart';
import 'package:vibe/theme/app_colors_core.dart';
import 'package:vibe/theme/app_text_styles.dart';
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
                SizedBox(width: 10),
              ],
            ),

            SizedBox(height: 24),

            // Section Heading
            Text(
              'YOUR CONNECTIONS',
              style: AppTextStyles.title,
            ),

            SizedBox(height: 25),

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
