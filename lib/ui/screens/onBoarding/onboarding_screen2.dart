
import 'package:evently_c16/share_pref/share_pref.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:evently_c16/routes.dart';

class OnboardingScreen2 extends StatefulWidget {
  static const String routeName = 'IntroductionScreen2';
  const OnboardingScreen2({super.key});

  @override
  State<OnboardingScreen2> createState() => _OnboardingScreen2State();
}

class _OnboardingScreen2State extends State<OnboardingScreen2> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, dynamic>> _pages = [
    {
      'image': 'assets/images/hot_trending.png',
      'title': 'Find Events That Inspire You',
      'description': "Dive into a world of events crafted to fit your unique interests. Whether you're into live music, art workshops, professional networking, or simply discovering new experiences, we have something for everyone. Our curated recommendations will help you explore, connect, and make the most of every opportunity around you.",
    },
    {
      'image': 'assets/images/being_creative.png',
      'title': 'Effortless Event Planning',
      'description': "Take the hassle out of organizing events with our all-in-one planning tools. From setting up invites and managing RSVPs to scheduling reminders and coordinating details, we've got you covered. Plan with ease and focus on what matters – creating an unforgettable experience for you and your guests.",
    },
    {
      'image': 'assets/images/being_creative2.png',
      'title': 'Share & Celebrate Together',
      'description': "Make every event memorable by sharing the experience with others. Our platform lets you invite friends, keep everyone in the loop, and celebrate moments together. Capture and share the excitement with your network, so you can relive the highlights and cherish the memories.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF2FEFF),
      body: SafeArea(
        child: Column(
          children: [
            // Header with logo
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Image.asset('assets/images/app_logo.png', height: 50),
            ),
            
            // Page content
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: _pages.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Center(
                            child: Image.asset(
                              _pages[index]['image'],
                              height: 357,
                              width: 357,
                            ),
                          ),
                        ),
                        SizedBox(height: 39),
                        Text(
                          _pages[index]['title'],
                          style: GoogleFonts.inter(
                            color: Color(0xff5669FF),
                            fontWeight: FontWeight.w700,
                            fontSize: 20,
                          ),
                        ),
                        SizedBox(height: 39),
                        Text(
                          _pages[index]['description'],
                          style: GoogleFonts.inter(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            
            // Bottom navigation
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Back button
                  if (_currentPage > 0)
                    GestureDetector(
                      onTap: () {
                        _pageController.previousPage(
                          duration: Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      },
                      child: Container(
                        height: 37.6,
                        width: 37.6,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(color: Color(0xff5669FF), width: 1),
                        ),
                        child: Icon(Icons.arrow_back, color: Color(0xff5669FF), size: 20),
                      ),
                    )
                  else
                    SizedBox(width: 37.6),
                  
                  // Page indicators
                  Row(
                    children: List.generate(
                      _pages.length,
                      (index) => Container(
                        margin: EdgeInsets.symmetric(horizontal: 4),
                        width: _currentPage == index ? 25 : 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: _currentPage == index ? Color(0xff5669FF) : Colors.black,
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                    ),
                  ),
                  
                  // Next/Done button
                  GestureDetector(
                    onTap: () async {
                      if (_currentPage < _pages.length - 1) {
                        _pageController.nextPage(
                          duration: Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      } else {
                        await SharedPref.setFirstTimeComplete();
                        if (mounted) {
                          Navigator.pushReplacementNamed(context, AppRoutes.LoginScreen.name);
                        }
                      }
                    },
                    child: Container(
                      height: 37.6,
                      width: 37.6,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(color: Color(0xff5669FF), width: 1),
                      ),
                      child: Icon(
                        _currentPage < _pages.length - 1 ? Icons.arrow_forward : Icons.check,
                        color: Color(0xff5669FF),
                        size: 20,
                      ),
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

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
