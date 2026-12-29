import 'package:material_ui/material_ui.dart';
import 'package:vibe/core/app_colors_core.dart';

class MatchesView extends StatelessWidget {
  const MatchesView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: ColoredBox(
        color: AppColorsCore.background,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              'Your Matches',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: AppColorsCore.textDark,
              ),
            ),
            const SizedBox(height: 6),

            const Text(
              'People who share a vibe with you!!',
              style: TextStyle(
                fontSize: 18,
                color: AppColorsCore.textGrey,
              ),
            ),
            const SizedBox(height: 6),

            const SizedBox(height: 20),

            _matchCard('Sarah', '85% Match', 'Music, Movies', 'S'),
            _matchCard('Alex', '92% Match', 'Travel, Photography', 'A'),
            _matchCard('Emma', '78% Match', 'Art, Reading', 'E'),
          ],
        ),
      ),
    );
  }
}

Widget _matchCard(
  String name,
  String percentage,
  String interests,
  String inital,
) {
  return Container(
    margin: const EdgeInsets.only(bottom: 14),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: AppColorsCore.field,
      borderRadius: BorderRadius.circular(16),
    ),
    child: Row(
      children: [
        Expanded(
          child: Column(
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
                percentage,
                style: const TextStyle(
                  color: Color.fromARGB(255, 225, 126, 122),
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 4),
              Text(
                interests,
                style: const TextStyle(
                  color: Color.fromARGB(255, 225, 126, 122),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        const Icon(
          Icons.favorite,
          color: Color.fromARGB(255, 225, 126, 122),
        ),
      ],
    ),
  );
}
