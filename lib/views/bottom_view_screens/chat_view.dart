import 'package:material_ui/material_ui.dart';
import 'package:vibe/core/app_colors_core.dart';

class ChatView extends StatelessWidget {
  const ChatView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: ColoredBox(
        color: AppColorsCore.background,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              'Messages',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: AppColorsCore.textDark,
              ),
            ),

            const SizedBox(height: 6),
            const Text(
              'Connect and start a conversation.',
              style: TextStyle(
                fontSize: 14,
                color: AppColorsCore.textGrey,
              ),
            ),

            const SizedBox(height: 20),

            _chatTile('Sharh', 'hey how are you', '10:30', 's'),
            _chatTile('Alex', 'that sound great', 'Testerday', 'A'),
            _chatTile('Lily', 'nice to meet you', 'Monday', 'e'),
          ],
        ),
      ),
    );
  }

  Widget _chatTile(
    String name,
    String message,
    String time,
    String initial,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColorsCore.field,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: AppColorsCore.button,
            child: Text(
              initial,
              style: const TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: AppColorsCore.textDark,
              ),
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColorsCore.textDark,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  message,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColorsCore.textGrey,
                  ),
                ),
              ],
            ),
          ),

          Text(
            time,
            style: const TextStyle(
              fontSize: 11,
              color: AppColorsCore.textGrey,
            ),
          ),
        ],
      ),
    );
  }
}
