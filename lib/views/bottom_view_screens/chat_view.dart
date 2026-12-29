import 'package:material_ui/material_ui.dart';
import 'package:vibe/theme/app_colors_core.dart';
import 'package:vibe/theme/app_text_styles.dart';

class ChatView extends StatelessWidget {
  const ChatView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Material(
        color: AppColorsCore.background,
        child: Column(
          children: [
            // Chat Header
            const ListTile(
              leading: CircleAvatar(
                backgroundColor: AppColorsCore.button,
                child: Icon(
                  Icons.person,
                  color: AppColorsCore.textDark,
                ),
              ),

              title: Text(
                'Sarah',
                style: AppTextStyles.subHeading,
              ),

              subtitle: Text(
                '86% Vibe Match',
                style: AppTextStyles.description,
              ),
            ),

            const Divider(
              height: 1,
              color: AppColorsCore.textGrey,
            ),

            // Chat Messages
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _message(
                    'Hi! I saw you like photography too.',
                    false,
                  ),

                  _message(
                    'Yes! Mostly street photos. You?',
                    true,
                  ),

                  _message(
                    'Same. Coffee and a photo walk sometime?',
                    false,
                  ),

                  _message(
                    'Sounds fun!',
                    true,
                  ),
                ],
              ),
            ),

            // Message Input
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  // Text Field
                  Expanded(
                    child: TextField(
                      style: AppTextStyles.body,
                      decoration: InputDecoration(
                        hintText: 'Type a message...',
                        hintStyle: AppTextStyles.description,
                        filled: true,
                        fillColor: AppColorsCore.field,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 8),

                  // Send Icon
                  const CircleAvatar(
                    backgroundColor: AppColorsCore.button,
                    child: Icon(
                      Icons.send,
                      color: AppColorsCore.textDark,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Message Bubble Widget
  Widget _message(String text, bool isMe) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: const BoxConstraints(
          maxWidth: 260,
        ),
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isMe ? AppColorsCore.button : AppColorsCore.field,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          text,
          style: AppTextStyles.body,
        ),
      ),
    );
  }
}
