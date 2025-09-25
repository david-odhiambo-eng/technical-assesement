import 'package:flutter/material.dart';

Widget navItem(String name, VoidCallback onTap) {
  return MouseRegion(
    cursor: SystemMouseCursors.click,
    child: StatefulBuilder(
      builder: (context, setState) {
        bool isHovering = false;

        return GestureDetector(
          onTap: onTap,
          child: MouseRegion(
            onEnter: (_) => setState(() => isHovering = true),
            onExit: (_) => setState(() => isHovering = false),
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isHovering ? Colors.black : Colors.black12,
                decoration: isHovering ? TextDecoration.underline : TextDecoration.none,
              ),
              child: Text(name, style: const TextStyle(color: Colors.black)),
            ),
          ),
        );
      },
    ),
  );
}