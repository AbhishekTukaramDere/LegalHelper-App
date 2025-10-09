import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SearchBar extends StatefulWidget {
  const SearchBar({super.key});

  @override
  State<SearchBar> createState() => _SearchBarState();
}

class _SearchBarState extends State<SearchBar> {
  @override
  Widget build(BuildContext context) {
    // double height = MediaQuery.of(context).size.height;
    // double Width = MediaQuery.of(context).size.width;

    return Row(
      children: [
        TextField(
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
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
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
    );
  }
}
