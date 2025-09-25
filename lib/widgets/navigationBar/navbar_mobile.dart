import 'package:flutter/material.dart';
import 'package:tectnical_assessment/widgets/navigationBar/navbar_logo.dart';
import 'package:tectnical_assessment/views/dashboard/dashboard_page.dart';
import 'package:tectnical_assessment/views/gallery/gallery_page.dart';
import 'package:tectnical_assessment/views/profile/profile_page.dart';

class NavbarMobile extends StatefulWidget {
  const NavbarMobile({super.key});

  @override
  State<NavbarMobile> createState() => _NavbarMobileState();
}

class _NavbarMobileState extends State<NavbarMobile> {
  bool _showMenu = false;

  void _toggleMenu() {
    setState(() {
      _showMenu = !_showMenu;
    });
  }

  void _navigateToPage(Widget page) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
    setState(() => _showMenu = false);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Top Navbar
        Container(
          height: 80,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Menu button
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: IconButton(
                  onPressed: _toggleMenu,
                  icon: const Icon(Icons.menu, color: Colors.black),
                  splashRadius: 28,
                  padding: const EdgeInsets.all(12),
                ),
              ),

              // Logo
              const NavbarLogo(),
            ],
          ),
        ),

        // Dropdown Menu (only on mobile when toggled)
        if (_showMenu)
          Container(
            width: double.infinity,
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFE0F7FA), Color(0xFFE1BEE7)],
                begin: Alignment.bottomLeft,
                end: Alignment.topRight
              ),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                ListTile(
                  title: const Text("Dashboard"),
                  onTap: () => _navigateToPage(const DashboardPage()),
                ),
                const Divider(height: 1),
                ListTile(
                  title: const Text("Gallery"),
                  onTap: () => _navigateToPage(const GalleryPage()),
                ),
                const Divider(height: 1),
                ListTile(
                  title: const Text("Profile"),
                  onTap: () => _navigateToPage(const ProfilePage()),
                ),
              ],
            ),
          ),
      ],
    );
  }
}