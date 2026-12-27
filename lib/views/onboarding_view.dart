import 'package:material_ui/material_ui.dart';
import 'package:vibe/core/app_colors_core.dart';
import 'package:vibe/views/login_view_page.dart';
import 'package:vibe/widgets/page_indicator.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingView();
}

class _OnboardingView extends State<OnboardingView> {
  final PageController _controller = PageController();

  int currentPage = 0;

final pages = [
        {
      'image': 'assets/images/vibe_discover.png',
      'title': 'Discover New People',
      'description': 'Meet new people and make meaningful connections.',
    },
    {
      'image': 'assets/images/interest.png',
      'title': 'Share Your Interests',
      'description': 'Connect with people who enjoy the same things as you',
    },
    {
      'image': 'assets/images/find_vibe.png',
      'title': 'Find your Vibe',
      'description': 'Discover new friendships and enjoy new experiences',
    },
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColorsCore.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            children: [
              // Skip
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginViewPage(),
                      ),
                    );
                  },
                  child: const Text(
                    'Skip',
                    style: TextStyle(
                      color: AppColorsCore.accent,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),

              // Onboarding
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: pages.length,
                  onPageChanged: (index) {
                    setState(() {
                      currentPage = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          pages[index]['image'] as String,
                          height: 220,
                          fit: BoxFit.contain,
                          color: const Color.fromARGB(255, 141, 94, 92),
                        ),
                        const SizedBox(height: 40),
                        Text(
                          pages[index]['title'] as String,
                          style: const TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: AppColorsCore.textDark,
                          ),
                        ),
                        const SizedBox(height: 15),
                        Text(
                          pages[index]['description'] as String,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            color: AppColorsCore.textGrey,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),

              // Page dots
              PageIndicator(
                currentPage: currentPage,
                totalPages: pages.length,
              ),
              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    if (currentPage < pages.length - 1) {
                      _controller.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeIn,
                      );
                    } else {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginViewPage(),
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColorsCore.button,
                    foregroundColor: AppColorsCore.textDark,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: Text(
                    currentPage == pages.length - 1 ? 'Get Started' : 'Next',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}