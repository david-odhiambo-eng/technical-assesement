import'package:flutter/material.dart';
class NavbarLogo extends StatelessWidget{
  const NavbarLogo({super.key});

  @override
  Widget build(BuildContext context){
    return SizedBox(
                height: 100,
                width: 250,
                child: Image.asset(
                  'assets/images/tecnical_test.png',
                  fit: BoxFit.contain,
                ),
              );
  }

}