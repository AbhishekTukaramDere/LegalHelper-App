import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Settings", style: GoogleFonts.quicksand()),
        backgroundColor: Colors.blue.shade900,
      ),
      body: ListView(
        children: [
          const SizedBox(height: 20),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) {
                    return SettingsPage();
                  },
                ),
              );
            },
            child: ListTile(
              leading: const Icon(Icons.person),
              title: Text("Account", style: GoogleFonts.quicksand()),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {},
            ),
          ),
          Divider(),
          ListTile(
            leading: const Icon(Icons.notifications),
            title: Text("Notifications", style: GoogleFonts.quicksand()),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {},
          ),
          Divider(),
          ListTile(
            leading: const Icon(Icons.lock),
            title: Text("Privacy", style: GoogleFonts.quicksand()),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {},
          ),
          Divider(),
          ListTile(
            leading: const Icon(Icons.language),
            title: Text("Language", style: GoogleFonts.quicksand()),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {},
          ),
          Divider(),
          ListTile(
            leading: const Icon(Icons.help_outline),
            title: Text("Help & Support", style: GoogleFonts.quicksand()),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {},
          ),
          Divider(),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: Text("About", style: GoogleFonts.quicksand()),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {},
          ),
          Divider(),
          ListTile(
            leading: const Icon(Icons.logout),
            title: Text("Log Out", style: GoogleFonts.quicksand()),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {},
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
