import 'package:careerhub/screens/login.dart';
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  PageController controller = PageController();

  int currentIndex = 0;

  final List<Map<String, String>> pages = [
    {
      "title": "Find Your Dream Job",
      "description":
          "Discover thousands of job opportunities that match your skills.",
      "icon": "💼",
    },

    {
      "title": "Apply Easily",
      "description": "Create your profile and apply for jobs quickly.",
      "icon": "📄",
    },

    {
      "title": "Grow Your Career",
      "description": "Connect with companies and build your future.",
      "icon": "🚀",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: controller,

                itemCount: pages.length,

                onPageChanged: (index) {
                  setState(() {
                    currentIndex = index;
                  });
                },

                itemBuilder: (context, index) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      Text(
                        pages[index]["icon"]!,

                        style: const TextStyle(fontSize: 80),
                      ),

                      const SizedBox(height: 30),

                      Text(
                        pages[index]["title"]!,

                        style: const TextStyle(
                          fontSize: 28,

                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 15),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30),

                        child: Text(
                          pages[index]["description"]!,

                          textAlign: TextAlign.center,

                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,

              children: List.generate(
                pages.length,

                (index) => Container(
                  margin: const EdgeInsets.all(5),

                  height: 10,

                  width: currentIndex == index ? 25 : 10,

                  decoration: BoxDecoration(
                    color: currentIndex == index
                        ? AppColors.primary
                        : Colors.grey,

                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            Padding(
              padding: const EdgeInsets.all(20),

              child: SizedBox(
                width: double.infinity,

                height: 55,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),

                  onPressed: () {
                    if (currentIndex == 2) {
                      Navigator.pushReplacement(
                        context,

                        MaterialPageRoute(
                          builder: (context) => const LoginScreen(),
                        ),
                      );
                    } else {
                      controller.nextPage(
                        duration: const Duration(milliseconds: 300),

                        curve: Curves.ease,
                      );
                    }
                  },

                  child: Text(
                    currentIndex == 2 ? "Get Started" : "Next",

                    style: const TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
