import 'package:flutter/material.dart';
import 'package:flutter_style/theme/app_colors.dart';
import '../pages/profile_page.dart';
import '../pages/settings_page.dart';
import '../pages/about_page.dart';
import '../pages/contact_page.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(
              color: AppColors.secondary
            ),
            currentAccountPicture: const CircleAvatar(
              backgroundImage: AssetImage(
                'assets/images/avatar.jpg',
              ),
            ),
            accountName: const Text("Demnati Khalid"),
            accountEmail: const Text("k.demnati@mundiapolis.ma"),
          ),
          
          // Accueil
          ListTile(
            title: const Text("Accueil"),
            leading: const Icon(Icons.home),
            onTap: () {
              Navigator.pop(context); // Fermer le drawer
            },
          ),
          
          // Profil
          ListTile(
            title: const Text("Profil"),
            leading: const Icon(Icons.person),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ProfilePage(),
                ),
              );
            },
          ),
          
          // Paramètres
          ListTile(
            title: const Text("Paramètres"),
            leading: const Icon(Icons.settings),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const SettingsPage(),
                ),
              );
            },
          ),
          
          // À propos
          ListTile(
            title: const Text("À propos"),
            leading: const Icon(Icons.info),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const AboutPage(),
                ),
              );
            },
          ),
          
          // Contact (Travail demandé)
          ListTile(
            title: const Text("Contact"),
            leading: const Icon(Icons.contact_mail),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ContactPage(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}