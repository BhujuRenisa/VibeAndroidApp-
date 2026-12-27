import 'package:material_ui/material_ui.dart';
import 'package:vibe/core/app_colors_core.dart';


class PageIndicator extends StatelessWidget {
  final int currentPage; 
  final int totalPages; 

  const PageIndicator({
    super.key, 
    required this.currentPage, 
    required this.totalPages, 
    });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,

      children: List.generate(
        totalPages,
        (index) {

          return Container(
            margin: const EdgeInsets.all(5),

            width: currentPage == index ? 25 : 10,
            height: 10,

            decoration: BoxDecoration(
              color: currentPage == index
                  ? AppColorsCore.accent
                  : AppColorsCore.field,

              borderRadius: BorderRadius.circular(10),
            ),
          );
        },
      ),
    );
  }
}