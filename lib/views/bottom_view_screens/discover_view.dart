import 'package:material_ui/material_ui.dart';
import 'package:vibe/core/app_colors_core.dart';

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
            // Text('Find your Vibe',
            // style: TextStyle(
            //   fontSize: 23,
            //   fontWeight: FontWeight.bold,
            //   color: AppColorsCore.textDark,
            // ),
            // ),
            const SizedBox(height: 6),

            const Text(
              'Find your Vibe',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: AppColorsCore.textDark,
              ),
            ),
            const SizedBox(height: 6),

            const Text(
              'Discover people who share your interests.',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppColorsCore.textGrey,
              ),
            ),
            const SizedBox(height: 20),

            const Text(
              'Recommended for you',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColorsCore.textDark,
              ),
            ),
            const SizedBox(height: 12),
            _userCard(
              'Sarah, 22',
              '85% Match',
              'Music lover , Coffee enthusiast',
              'Music, Movies, Travelling',
              'S',
            ),
            const SizedBox(height: 14),

            _userCard(
              'Alex, 23',
              '92% Match',
              'Adventure seeker , Photography',
              'Photography, Travel, Music',
              'A',
            ),
            const SizedBox(height: 14),

            _userCard(
              'Emma, 21',
              '78% Match',
              'Artist , Loves meeting new people',
              'Art, Movies, Reading',
              'E',
            ),
          ],
        ),
      ),
    );
  }

  Widget _userCard(
    String name,
    String match,
    String bio,
    String interests,
    String initial,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColorsCore.field,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const SizedBox(width: 14),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: AppColorsCore.textDark,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    match,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColorsCore.accent,
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 12),

          Text(
            bio,
            style: const TextStyle(
              fontSize: 14,
              color: AppColorsCore.textDark,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            'Interests: $interests',
            style: const TextStyle(
              fontSize: 13,
              color: AppColorsCore.textGrey,
            ),
          ),

          const SizedBox(height: 12),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColorsCore.button,
                foregroundColor: AppColorsCore.textDark,
              ),
              child: const Text('View Profile'),
            ),
          ),
        ],
      ),
    );
  }
}
