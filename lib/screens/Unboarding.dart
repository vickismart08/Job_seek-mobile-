import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:job_seek_mobile/screens/Home_screen.dart';
import 'package:job_seek_mobile/screens/bottom_navigation.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Unboarding extends StatefulWidget {
  const Unboarding({super.key});

  @override
  State<Unboarding> createState() => _UnboardingState();
}

class _UnboardingState extends State<Unboarding> {
  final PageController _pageController = PageController();
  int currentPage = 0;

  final List<Map<String, String>> onboardingData = [
    {
      'title': 'Search your job',
      'description': 'Figure out your top five priorities whether it is company culture, salary.',
      'image': 'https://previews.123rf.com/images/bassasnaik/bassasnaik2307/bassasnaik230715733/208573163-3d-illustration-of-a-cartoon-scientist-with-a-magnifying-glass.jpg', // Similar to your screenshot
    },
    {
      'title': 'Company Culture',
      'description': 'Find a workplace where you feel valued and thrive with great team dynamics.',
      'image': 'https://thumbs.dreamstime.com/b/giant-hands-holding-tiny-office-workers-concept-employee-care-wellbeing-work-workplace-perks-benefits-giant-hands-156377894.jpg',
    },
    {
      'title': 'Great Salary & Benefits',
      'description': 'Prioritize competitive pay, health insurance, bonuses, and other perks.',
      'image': 'https://thumbs.dreamstime.com/b/benefits-corporate-company-employee-medical-salary-vacation-career-support-development-incentives-tiny-male-office-338388983.jpg',
    },
    {
      'title': 'Career Growth',
      'description': 'Look for opportunities to learn, advance, and build your future.',
      'image': 'https://growthfolks.io/wp-content/uploads/2025/07/grow-hr-career.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light, // Android
        statusBarBrightness: Brightness.light, // iOS
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            PageView.builder(
              controller: _pageController,
              itemCount: onboardingData.length,
              onPageChanged: (int page) {
                setState(() {
                  currentPage = page;
                });
              },
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      const SizedBox(height: 50),
      
                      // Illustration in yellow circle
                      CircleAvatar(
                        radius: 120,
                        backgroundColor: Colors.yellow[100],
                        child: ClipOval(
                          child: Image.network(
                            onboardingData[index]['image']!,
                            height: 220,
                            fit: BoxFit.cover,
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return CircularProgressIndicator();
                            },
                          ),
                        ),
                      ),
      
                      Text(
                        onboardingData[index]['title']!,
                        style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.black87),
                        textAlign: TextAlign.center,
                      ),
      
                      Text(
                        onboardingData[index]['description']!,
                        style: const TextStyle(fontSize: 18, color: Colors.grey),
                        textAlign: TextAlign.center,
                      ),
      
                      // Page indicator dots
                      SmoothPageIndicator(
                        controller: _pageController,
                        count: onboardingData.length,
                        effect: ExpandingDotsEffect(
                          activeDotColor: Colors.green,
                          dotColor: Colors.grey[300]!,
                          dotHeight: 8,
                          dotWidth: 8,
                        ),
                      ),
      
                      const SizedBox(height: 20),
                    ],
                  ),
                );
              },
            ),
      
            // Bottom buttons
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.all(30.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: () {
                        // Skip to home or last page
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => BottomNavigation()));
                      },
                      child: const Text('Skip', style: TextStyle(color: Colors.grey, fontSize: 18)),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        if (currentPage == onboardingData.length - 1) {
                          // Last page -> go to main app
                          Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => BottomNavigation()));
                        } else {
                          _pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeIn);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      ),
                      child: Text(
                        currentPage == onboardingData.length - 1 ? 'Get Started' : 'Next',
                        style: const TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
