import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:legal_helper/screens/lawerscreen.dart';

class SecondStudanthomescreen extends StatefulWidget {
  const SecondStudanthomescreen({super.key});

  @override
  State<SecondStudanthomescreen> createState() => _HomescrrenState();
}

int currentselectedindex = 0;

class _HomescrrenState extends State<SecondStudanthomescreen> {
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double Width = MediaQuery.of(context).size.width;

    return Scaffold(
      // backgroundColor: Colors.black,
      body: Column(
        children: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 50, left: 50, bottom: 30),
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
                padding: const EdgeInsets.only(top: 50, bottom: 30),
                child: Text(
                  "egalHelper",
                  style: GoogleFonts.quicksand(
                    fontSize: 30,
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
                        child: Icon(Icons.menu_book_outlined),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 70),
                        child: Text(
                          "Study Material",
                          style: GoogleFonts.quicksand(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            color: const Color.fromARGB(255, 44, 85, 156),
                          ),
                        ),
                      ),
                      Icon(Icons.account_balance_outlined),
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
                        child: Icon(Icons.menu_book_outlined),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 70),
                        child: Text(
                          "Law Library",
                          style: GoogleFonts.quicksand(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            color: const Color.fromARGB(255, 44, 85, 156),
                          ),
                        ),
                      ),
                      Icon(Icons.account_balance_outlined),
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
                        child: Icon(Icons.menu_book_outlined),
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
                      Icon(Icons.account_balance_outlined),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 6, 55, 94),
              ),

              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) {
                      return Lawerscreen();
                    },
                  ),
                );
                setState(() {});
              },
              child: Text(
                "Get Started",
                style: GoogleFonts.quicksand(
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
                  color: const Color.fromARGB(255, 202, 201, 189),
                ),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 0.5),
                child: Container(
                  child: Text(" English "),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 162, 160, 155),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      bottomLeft: Radius.circular(20),
                    ),
                  ),
                ),
              ),
              Container(
                child: Text(" Marathi "),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 162, 160, 155),
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),

      // bottomNavigationBar: BottomNavigationBar(
      //   items: [
      //     BottomNavigationBarItem(
      //       icon: GestureDetector(
      //         onTap: () {
      //           Navigator.of(context).pop();
      //           setState(() {});
      //         },
      //         child: Icon(Icons.home),
      //       ),
      //       label: "Home",
      //     ),
      //     BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
      //     BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Setting"),
      //   ],
      //   currentIndex: currentselectedindex,
      //   selectedItemColor: const Color.fromARGB(255, 6, 55, 94),

      //   // unselectedItemColor: const Color.fromARGB(255, 255, 178, 178),
      //   onTap: (value) {
      //     currentselectedindex = value;
      //     setState(() {});
      //   },
      // ),
    );
  }
}
