import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tectnical_assessment/services/profile_service.dart';
import 'profile_form.dart';

class ProfileContentMobile extends StatelessWidget {
  const ProfileContentMobile({super.key});

  @override
  Widget build(BuildContext context) {
    final profileService = Provider.of<ProfileService>(context);

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: ProfileForm(profileService: profileService),
      ),
    );
  }
}