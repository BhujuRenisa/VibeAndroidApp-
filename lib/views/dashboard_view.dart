import 'package:material_ui/material_ui.dart';
import 'package:vibe/theme/app_colors_core.dart';
import 'package:vibe/theme/app_text_styles.dart';
import 'package:vibe/views/bottom_view_screens/chat_view.dart';
import 'package:vibe/views/bottom_view_screens/discover_view.dart';
import 'package:vibe/views/bottom_view_screens/matches_view.dart';
import 'package:vibe/views/bottom_view_screens/profile_view.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  int _selectedIndex = 0;

  final List<Widget> lstBottomScreen = [
    const DiscoverView(),
    const MatchesView(),
    const ChatView(),
    const ProfileView(),
  ];

  Widget _navIcon(String path, double size) {
    return SizedBox(
      height: 48,
      width: 48,
      child: Center(
        child: ImageIcon(AssetImage(path), size: size),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColorsCore.background,

      appBar: AppBar(
        title: Text(
          ['Discover', 'Matches', 'Chat', 'Profile'][_selectedIndex],
          style: AppTextStyles.subHeading,
        ),
        centerTitle: true,
        backgroundColor: AppColorsCore.background,
        foregroundColor: AppColorsCore.textDark,
        elevation: 0,
      ),

      body: lstBottomScreen[_selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: _navIcon('assets/images/discover.png', 40),
            label: 'Discover',
          ),
          BottomNavigationBarItem(
            icon: _navIcon('assets/images/matches.png', 48),
            label: 'Match',
          ),
          BottomNavigationBarItem(
            icon: _navIcon('assets/images/chat.png', 43),
            label: 'Chat',
          ),
          BottomNavigationBarItem(
            icon: _navIcon('assets/images/profile.png', 30),
            label: 'Profile',
          ),
        ],
        backgroundColor: const Color.fromARGB(255, 224, 210, 208),
        selectedItemColor: const Color.fromARGB(255, 0, 0, 0),
        unselectedItemColor: const Color.fromARGB(115, 0, 0, 0),
        selectedLabelStyle: AppTextStyles.description.copyWith(
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: AppTextStyles.description,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
