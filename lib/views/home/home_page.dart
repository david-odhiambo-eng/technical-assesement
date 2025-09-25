import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:tectnical_assessment/views/home/home_content_desktop.dart';
import 'package:tectnical_assessment/views/home/home_content_mobile';
import 'package:tectnical_assessment/widgets/navigationBar/navigation_bar.dart';





class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: 
        Stack(
        children: [
          // Background image
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(12),
              child:Image.asset(
              'assets/images/background.png',
              fit: BoxFit.cover,
              
            ),
            ),
          ),

          // Navigation Bar at the top
          const Positioned(
            top: 20,
            left: 20,
            right: 20,
            child: Navigation(),
          ),

          // Centered Row for left and right content
          Positioned(
            top: 400, // adjust vertical position below navbar
            left: 0,
            right: 0,
            child: ScreenTypeLayout(
              mobile:HomeContentMobile(),
              desktop:HomeContentDesktop(),
            )
          ),
        ],
      ),
        );
    
  }
}
