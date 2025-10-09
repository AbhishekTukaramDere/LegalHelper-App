import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Lawerscreen extends StatefulWidget {
  const Lawerscreen({super.key});

  @override
  State<Lawerscreen> createState() => _LawerscrrenState();
}

int currentselectedindex = 0;

class _LawerscrrenState extends State<Lawerscreen> {
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Column(
        children: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 20, left: 30, bottom: 30),
                child: Text(
                  "L",
                  style: GoogleFonts.quicksand(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 154, 140, 15),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 20, bottom: 30),
                child: Text(
                  "egalHelper",
                  style: GoogleFonts.quicksand(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Spacer(),
              Padding(
                padding: const EdgeInsets.only(right: 20),
                child: Icon(Icons.notifications),
              ),
              Icon(Icons.person),
            ],
          ),
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 30),
                child: Text(
                  "Home Dashboard",
                  style: GoogleFonts.quicksand(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 25, bottom: 30),
            child: Container(
              height: height * 0.12,
              width: width * 0.8,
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
                        child: Icon(Icons.calendar_month),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 70),
                        child: Text(
                          "Calender & Schetuling",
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
            padding: const EdgeInsets.only(top: 0, bottom: 30),
            child: Container(
              height: height * 0.12,
              width: width * 0.8,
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
                        child: Icon(Icons.attach_money_rounded),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 70),
                        child: Text(
                          "Billing & Invocing",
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
            padding: const EdgeInsets.only(top: 0, bottom: 30),
            child: Container(
              height: height * 0.12,
              width: width * 0.8,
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
                        child: Icon(Icons.search),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 70),
                        child: Text(
                          "Legal Search",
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
            padding: const EdgeInsets.only(top: 0, bottom: 30),
            child: Container(
              height: height * 0.12,
              width: width * 0.8,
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
                        child: Icon(Icons.psychology_alt_rounded),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 70),
                        child: Text(
                          "Ai legal Assistant",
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
      // bottomNavigationBar: BottomNavigationBar(
      //   items: [
      //     BottomNavigationBarItem(
      //       icon: GestureDetector(child: Icon(Icons.home)),
      //       label: "Home",
      //     ),
      //     BottomNavigationBarItem(
      //       icon: GestureDetector(
      //         onTap: () {
      //           Navigator.of(context).push(
      //             MaterialPageRoute(
      //               builder: (context) {
      //                 return Homedashboard();
      //               },
      //             ),
      //           );
      //           setState(() {});
      //         },

      //         child: Icon(Icons.person),
      //       ),
      //       label: "Profile",
      //     ),
      //     BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Setting"),
      //   ],
      //   currentIndex: currentselectedindex,
      //   selectedItemColor: const Color.fromARGB(255, 6, 55, 94),

      //   onTap: (value) {
      //     currentselectedindex = value;
      //     setState(() {});
      //   },
      // ),
    );
  }
}
