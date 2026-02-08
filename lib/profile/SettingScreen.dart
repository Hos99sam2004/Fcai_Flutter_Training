import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_1/profile/profile.dart';

class Settingscreen extends StatefulWidget {
  const Settingscreen({super.key});

  @override
  State<Settingscreen> createState() => _SettingscreenState();
}

class _SettingscreenState extends State<Settingscreen> {
  bool isDarkMode = false;

  HandleBackgroundColor() {
    if (isDarkMode) {
      return Colors.black;
    } else {
      return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HandleBackgroundColor(),

      // appBar: AppBar(
      //   backgroundColor: Colors.black,
      //   title: Text("Setting", style: textstyle()),
      //   leading: IconButton(
      //     onPressed: () {
      //       Navigator.pop(context);
      //     },
      //     icon: Icon(Icons.arrow_back_ios_new_outlined, color: Colors.white),
      //   ),
      // ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: Row(
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.arrow_back_ios, color: Colors.white),
                ),
                Spacer(),
                Text(
                  "Settings",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(width: 20.0),
                Icon(Icons.settings, color: Colors.white, size: 30.0),
                Spacer(),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfileScreen()),
              );
            },
            child: Defualt_Tiles(
              title: "Profile",
              icon: Icons.person_outline,
              widget: const Icon(Icons.arrow_forward_ios, color: Colors.white),
            ),
          ),
          GestureDetector(
            onTap: () {
              // exit(0);
              // or
              SystemNavigator.pop();
            },
            child: Defualt_Tiles(
              title: "Exit",
              icon: Icons.exit_to_app,
              widget: const Icon(Icons.arrow_forward_ios, color: Colors.white),
            ),
          ),
          SizedBox(height: 20.0),
          Divider(height: 1.0, color: Colors.white),
          SizedBox(height: 20.0),
          Tiles(
            leading: 'A',
            title: "Account",
            subtitle: "Privacy, security, change number",
            color: Colors.blue,
          ),

          Tiles(
            leading: 'C',
            title: "Chats",
            subtitle: "Theme, wallpapers, chat history",
            color: Colors.green,
          ),

          Tiles(
            leading: 'N',
            title: "Notifications",
            subtitle: "Message, group & call tones",
            color: Colors.orange,
          ),

          Tiles(
            leading: 'S',
            title: "Storage and data",
            subtitle: "Network usage, auto-download",
            color: Colors.purple,
          ),

          Defualt_Tiles(title: "BookMarks", icon: Icons.bookmark),
          Defualt_Tiles(
            title: "Dark Mode",
            icon: Icons.dark_mode_outlined,
            widget: Switch(
              value: isDarkMode,
              activeColor: Colors.black,
              inactiveThumbColor: Colors.red,
              thumbIcon: MaterialStateProperty.all(
                Icon(
                  isDarkMode
                      ? Icons.dark_mode_outlined
                      : Icons.light_mode_outlined,
                  color: Colors.white,
                ),
              ),
              activeTrackColor: Colors.white,
              autofocus: true,
              onChanged: (value) {
                setState(() {
                  isDarkMode = !isDarkMode;
                  HandleBackgroundColor();
                });
              },
            ),
          ),
          Defualt_Tiles(title: "Contact Us", icon: Icons.contact_mail_outlined),
          Defualt_Tiles(title: "Language", icon: Icons.language_outlined),
          Defualt_Tiles(title: "Rate This App", icon: Icons.star_rate_outlined),
          Defualt_Tiles(
            title: "Licence",
            icon: Icons.check_circle_outline_sharp,
          ),
          Defualt_Tiles(
            title: "Privacy Policy",
            icon: Icons.privacy_tip_outlined,
          ),
          Defualt_Tiles(title: "About US", icon: Icons.info_outline),
          Defualt_Tiles(title: "Help", icon: Icons.help_outline),
        ],
      ),
    );
  }

  ListTile Defualt_Tiles({
    required String title,
    IconData? icon,
    Widget? widget,
  }) {
    return ListTile(
      leading: CircleAvatar(
        child: Icon(icon, color: Colors.red, size: 30.0),
        backgroundColor: Colors.black,
      ),
      title: Text(title, style: textstyle()),
      trailing: widget,
    );
  }

  ListTile Tiles({
    required String leading,
    required String title,
    required String subtitle,
    required MaterialColor color,
  }) {
    return ListTile(
      leading: CircleAvatar(backgroundColor: color, child: Text(leading)),
      title: Text(title, style: textstyle()),
      subtitle: Text(subtitle, style: textstyle().copyWith(fontSize: 12.0)),
      trailing: Icon(Icons.arrow_forward_ios, color: Colors.white),
    );
  }

  TextStyle textstyle() => TextStyle(color: Colors.white);
}
