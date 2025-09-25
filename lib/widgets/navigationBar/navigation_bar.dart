import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:tectnical_assessment/widgets/navigationBar/navbar_mobile.dart';
import 'package:tectnical_assessment/widgets/navigationBar/navbar_tablet_desktop.dart';



class Navigation extends StatelessWidget {
  const Navigation({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenTypeLayout(
      mobile: NavbarMobile(),
      tablet: NavbarTabletDesktop(),
    );
  }

  
  
}
