import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:tectnical_assessment/services/profile_service.dart';
import 'profile_content_desktop.dart';
import 'profile_content_mobile.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ProfileService(),
      child: Scaffold(
        backgroundColor: Colors.grey[50],
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Page Title
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: Text(
                  'User Profile',
                  style: TextStyle(
                    fontSize: getValueForScreenType<double>(
                      context: context,
                      mobile: 24,
                      tablet: 28,
                      desktop: 32,
                    ),
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
              
              // Content
              Expanded(
                child: ScreenTypeLayout(
                  mobile: const ProfileContentMobile(),
                  tablet: const ProfileContentDesktop(),
                  desktop: const ProfileContentDesktop(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}