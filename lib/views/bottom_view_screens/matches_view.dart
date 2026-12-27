import 'package:material_ui/material_ui.dart';
import 'package:vibe/core/app_colors_core.dart';

class MatchesView extends StatelessWidget {
  const MatchesView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Container(
        color: AppColorsCore.background,
        child: ListView(
          padding: EdgeInsets.all(16),
          children: [
            Text("Your Matches", 
            style: TextStyle(
              fontSize: 23, 
              fontWeight: FontWeight.bold,
              color: AppColorsCore.textDark, 
            ),
          ),
          SizedBox(height: 6), 

          Text("People who share a vibe with you!!", 
            style: TextStyle(
              fontSize: 15, 
              color: AppColorsCore.textGrey, 
            ),
          ),
          SizedBox(height: 6), 

          Text(
            'People who share a vibe with you!', 
            style: TextStyle(
              fontSize: 14, 
              color: AppColorsCore.textGrey, 
            ),
          ), 

          SizedBox(height: 20), 

           _matchCard('Sarah', '85% Match', 'Music, Movies', 'S'),
           _matchCard('Alex', '92% Match', 'Travel, Photography', 'A'),
           _matchCard('Emma', '78% Match', 'Art, Reading', 'E'),
           
          ]
        )
      ),
    ); 
  }
}

Widget _matchCard(
  String name, 
  String percentage, 
  String interests, 
  String inital, 
){
  return Container(
    margin: EdgeInsets.only(bottom: 14), 
    padding: EdgeInsets.all(16),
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
                style: TextStyle(
                  fontSize: 17, 
                  fontWeight: FontWeight.bold,
                  color: AppColorsCore.textDark,
                ),
              ),
              SizedBox(height: 4), 
              Text(
                percentage, 
                style: TextStyle(
                  color: AppColorsCore.accent, 
                  fontWeight: FontWeight.bold, 
                ),
              ),

              SizedBox(height: 4), 
              Text(
                interests, 
                style: TextStyle(
                  color: AppColorsCore.accent, 
                  fontWeight: FontWeight.bold, 
                ),
              ),
            ],
          ),
        ),
        const Icon(
          Icons.favorite, 
          color: AppColorsCore.accent,
        ),
      ],
    ) ,
  );
}