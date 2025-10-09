import 'package:flutter/material.dart';
import 'package:legal_helper/screens/Studantscreen.dart';
import 'package:legal_helper/screens/homedashboard.dart';
import 'package:legal_helper/screens/lawerscreen.dart';
import 'package:legal_helper/screens/profilescreen.dart';
import 'package:legal_helper/screens/settingpage.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Pageviewpage extends StatefulWidget {
  const Pageviewpage({super.key});

  @override
  State<Pageviewpage> createState() => _PageviewpageState();
}

int currentselectedindex = 0;

PageController pageController = PageController();

class _PageviewpageState extends State<Pageviewpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(bottom: 0),
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: pageController,
                children: [
                  Homescrren(),
                  // SecondStudanthomescreen(),
                  Homedashboard(),
                  Lawerscreen(),
                ],
              ),
            ),

            SmoothPageIndicator(
              controller: pageController,
              count: 3,
              effect: ExpandingDotsEffect(
                activeDotColor: Colors.blueAccent,
                dotHeight: 8,
                dotWidth: 8,
                expansionFactor: 2,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: GestureDetector(child: Icon(Icons.home)),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: GestureDetector(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) {
                      return UserProfile();
                    },
                  ),
                );
                setState(() {});
              },
              child: Icon(Icons.person),
            ),
            label: "Profile",
          ),
          BottomNavigationBarItem(
            icon: GestureDetector(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) {
                      return SettingsPage();
                    },
                  ),
                );
                setState(() {});
              },
              child: Icon(Icons.settings),
            ),
            label: "Setting",
          ),
        ],
        currentIndex: currentselectedindex,
        selectedItemColor: const Color.fromARGB(255, 6, 55, 94),

        // unselectedItemColor: const Color.fromARGB(255, 255, 178, 178),
        onTap: (value) {
          currentselectedindex = value;
        },
      ),
    );
  }
}
