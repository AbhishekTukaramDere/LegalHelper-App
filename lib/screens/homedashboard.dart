import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Homedashboard extends StatefulWidget {
  const Homedashboard({super.key});

  @override
  State<Homedashboard> createState() => _HomedashboardState();
}

int currentselectedindex = 0;

class _HomedashboardState extends State<Homedashboard> {
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Column(
        children: [
          Row(children: [Spacer()]),
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(10),
                child: Text(
                  "Home Dashboard",
                  style: GoogleFonts.quicksand(
                    fontSize: 25,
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
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                SizedBox(
                  width: width * 0.65,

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
                        child: Icon(Icons.task_rounded),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 70),
                        child: Text(
                          "Document Cheklist",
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
                        child: Icon(Icons.description_rounded),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 70),
                        child: Text(
                          "Draft templets",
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
                        child: Icon(Icons.article),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 70),
                        child: Text(
                          "Rent agreement",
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
                        child: Icon(Icons.person_2_rounded),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 70),
                        child: Text(
                          "Find lawyer/firm/NGO",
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
