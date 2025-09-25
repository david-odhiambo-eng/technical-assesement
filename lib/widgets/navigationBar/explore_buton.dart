import 'package:flutter/material.dart';
import 'package:tectnical_assessment/views/dashboard/dashboard_page.dart';

class Explore extends StatelessWidget {
  const Explore({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      height: 80,
      child: ElevatedButton(
        onPressed: () {
          // Navigate to Dashboard page
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const DashboardPage()),
          );
        },
        style: ButtonStyle(
          elevation: MaterialStateProperty.resolveWith<double>(
            (states) => states.contains(MaterialState.hovered) ? 12 : 6,
          ),
          shape: MaterialStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
          ),
          padding: MaterialStateProperty.all(const EdgeInsets.all(24)),
          backgroundColor: MaterialStateProperty.resolveWith<Color>(
            (states) {
              if (states.contains(MaterialState.hovered)) {
                return const Color(0xFFE0F7FA);
              }
              return const Color(0xFFE1BEE7);
            },
          ),
          overlayColor: MaterialStateProperty.all(
            Colors.white.withOpacity(0.1),
          ),
        ),
        child: const Center(
          child: Text(
            'Explore',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black,
              letterSpacing: 1.2,
            ),
          ),
        ),
      ),
    );
  }
}