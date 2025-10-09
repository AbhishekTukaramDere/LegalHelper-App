import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Homescrren extends StatefulWidget {
  const Homescrren({super.key});

  @override
  State<Homescrren> createState() => _HomescrrenState();
}

int currentselectedindex = 0;
PageController pageController = PageController();

class _HomescrrenState extends State<Homescrren> {
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double Width = MediaQuery.of(context).size.width;

    return Scaffold(
      // backgroundColor: const Color.fromARGB(255, 239, 239, 239),
      body: Column(
        children: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 50, left: 50, bottom: 30),
                child: Text(
                  "",
                  style: GoogleFonts.quicksand(
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 154, 140, 15),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 50, bottom: 30),
                child: Text(
                  "LegalHelper",
                  style: GoogleFonts.quicksand(
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.all(10),

            child: Row(
              children: [
                Container(
                  width: Width * 0.65,

                  child: TextField(
                    decoration: InputDecoration(
                      hint: Row(
                        children: [
                          Icon(
                            Icons.search,
                            color: const Color.fromARGB(255, 202, 201, 189),
                          ),
                          Text(
                            "Search",
                            style: GoogleFonts.quicksand(
                              fontSize: 20,
                              fontWeight: FontWeight.w200,
                              color: const Color.fromARGB(255, 202, 201, 189),
                            ),
                          ),
                          Spacer(),
                          Icon(Icons.mic_none),
                        ],
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                ),
                Spacer(),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 6, 55, 94),
                  ),

                  onPressed: () {},
                  child: Text(
                    "AI support",
                    style: GoogleFonts.quicksand(
                      fontSize: 20,
                      fontWeight: FontWeight.w200,
                      color: const Color.fromARGB(255, 202, 201, 189),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 20, top: 20),
            child: Container(
              height: height * 0.12,
              width: Width * 0.8,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 255, 254, 250),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 30, right: 40),
                        child: Icon(Icons.menu_book_outlined),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 70),
                        child: Text(
                          "Law library",
                          style: GoogleFonts.quicksand(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            color: const Color.fromARGB(255, 44, 85, 156),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Container(
              height: height * 0.12,
              width: Width * 0.8,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 255, 254, 250),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 30, right: 40),
                        child: Icon(Icons.gavel),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 70),
                        child: Text(
                          "News",
                          style: GoogleFonts.quicksand(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            color: const Color.fromARGB(255, 44, 85, 156),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 30),
            child: Container(
              height: height * 0.12,
              width: Width * 0.8,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 255, 254, 250),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 30, right: 40),
                        child: Icon(Icons.work_outline),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 70),
                        child: Text(
                          "Intershps/job Listing",
                          style: GoogleFonts.quicksand(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            color: const Color.fromARGB(255, 44, 85, 156),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 30),
            child: Container(
              height: height * 0.12,
              width: Width * 0.8,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 255, 254, 250),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 30, right: 40),
                        child: Icon(Icons.quiz),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 70),
                        child: Text(
                          "Quiz(MCQS)",
                          style: GoogleFonts.quicksand(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            color: const Color.fromARGB(255, 44, 85, 156),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
