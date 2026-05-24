import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/favorite_provider.dart';
import '../../providers/profile_provider.dart';
import '../../providers/auth_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final fav = context.watch<FavoriteProvider>();

    final profile = context.watch<ProfileProvider>();

    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        centerTitle: true,
        title: const Text("Profile"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            const SizedBox(height: 20),

            const CircleAvatar(
              radius: 55,
              backgroundImage: NetworkImage("https://i.pravatar.cc/300"),
            ),

            const SizedBox(height: 20),

            Text(
              profile.name,

              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            Text(
              profile.email,

              style: const TextStyle(color: Colors.white70, fontSize: 16),
            ),

            const SizedBox(height: 30),

            Container(
              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(20),
              ),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,

                children: [
                  Column(
                    children: [
                      Text(
                        fav.favorites.length.toString(),

                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                        ),
                      ),

                      const SizedBox(height: 6),

                      const Text("Favorites"),
                    ],
                  ),

                  Container(width: 1, height: 50, color: Colors.white24),

                  const Column(
                    children: [
                      Text(
                        "120",

                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                        ),
                      ),

                      SizedBox(height: 6),

                      Text("Watched"),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            buildMenuItem(
              context,
              icon: Icons.edit,
              title: "Edit Profile",

              onTap: () {
                showEditDialog(context, profile);
              },
            ),

            SwitchListTile(
              value: profile.darkMode,

              onChanged: (value) {
                profile.toggleTheme(value);
              },

              title: const Text("Dark Mode"),

              secondary: const Icon(Icons.dark_mode, color: Colors.red),
            ),

            buildMenuItem(
              context,
              icon: Icons.info,
              title: "About App",

              onTap: () {
                showAboutDialog(
                  context: context,

                  applicationName: "MovieFlix",

                  applicationVersion: "1.0.0",

                  children: const [
                    Text("Movie streaming app built with Flutter."),
                  ],
                );
              },
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,

                  padding: const EdgeInsets.symmetric(vertical: 16),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),

                onPressed: () async {
                  await context.read<AuthProvider>().logout();
                },

                icon: const Icon(Icons.logout),

                label: const Text("Logout", style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildMenuItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),

      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(16),
      ),

      child: ListTile(
        onTap: onTap,

        leading: Icon(icon, color: Colors.red),

        title: Text(title),

        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 18,
          color: Colors.white54,
        ),
      ),
    );
  }

  void showEditDialog(BuildContext context, ProfileProvider profile) {
    final nameController = TextEditingController(text: profile.name);

    final emailController = TextEditingController(text: profile.email);

    showDialog(
      context: context,

      builder: (_) => AlertDialog(
        backgroundColor: Colors.grey[900],

        title: const Text("Edit Profile"),

        content: Column(
          mainAxisSize: MainAxisSize.min,

          children: [
            TextField(
              controller: nameController,

              decoration: const InputDecoration(labelText: "Name"),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: emailController,

              decoration: const InputDecoration(labelText: "Email"),
            ),
          ],
        ),

        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },

            child: const Text("Cancel"),
          ),

          ElevatedButton(
            onPressed: () async {
              await profile.updateProfile(
                newName: nameController.text,

                newEmail: emailController.text,
              );

              Navigator.pop(context);
            },

            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  void showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,

      builder: (_) => AlertDialog(
        backgroundColor: Colors.grey[900],

        title: const Text("Logout"),

        content: const Text("Are you sure you want to logout?"),

        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },

            child: const Text("Cancel"),
          ),

          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);

              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text("Logged out!")));
            },

            child: const Text("Logout"),
          ),
        ],
      ),
    );
  }
}
