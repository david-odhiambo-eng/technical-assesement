import 'package:flutter/material.dart';
import 'package:tectnical_assessment/widgets/navigationBar/explore_buton.dart';
import 'package:tectnical_assessment/widgets/text_animation.dart';

class HomeContentDesktop extends StatelessWidget {
  const HomeContentDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: const [
                // Left side: Animated Text
                AnimatedText(),

                // Right side: Explore button
                Explore(),
              ],
            );
  }
}