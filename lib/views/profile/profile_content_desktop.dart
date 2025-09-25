import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tectnical_assessment/services/profile_service.dart';
import 'profile_form.dart';

class ProfileContentDesktop extends StatelessWidget {
  const ProfileContentDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    final profileService = Provider.of<ProfileService>(context);

    return Center(
      child: SingleChildScrollView(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 600),
          padding: const EdgeInsets.all(32),
          child: Card(
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: ProfileForm(profileService: profileService),
            ),
          ),
        ),
      ),
    );
  }
}