import 'package:flutter/material.dart';
import 'package:tectnical_assessment/widgets/navigationBar/navbar_items.dart';
import 'package:tectnical_assessment/widgets/navigationBar/navbar_logo.dart';
import 'package:tectnical_assessment/views/dashboard/dashboard_page.dart';
import 'package:tectnical_assessment/views/gallery/gallery_page.dart';
import 'package:tectnical_assessment/views/profile/profile_page.dart';

class NavbarTabletDesktop extends StatelessWidget {
  const NavbarTabletDesktop({super.key});

  void _navigateToPage(BuildContext context, Widget page) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      shadowColor: Colors.grey.withOpacity(0.5),
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFE0F7FA), Color(0xFFE1BEE7)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        child: SizedBox(
          height: 125, 
          child: Row(
            children: [
              // Logo
              const NavbarLogo(),

              const Spacer(),

              // Navigation Items
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  navItem('Dashboard', () => _navigateToPage(context, const DashboardPage())),
                  const SizedBox(width: 32),
                  navItem('Gallery', () => _navigateToPage(context, const GalleryPage())),
                  const SizedBox(width: 32),
                  navItem('Profile', () => _navigateToPage(context, const ProfilePage())),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}