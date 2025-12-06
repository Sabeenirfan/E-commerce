import 'package:flutter/material.dart';

class NavBarIcon extends StatelessWidget {
  final IconData icon;
  final bool selected;
  const NavBarIcon({required this.icon, required this.selected});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: selected
          ? BoxDecoration(
        color: Color(0x1A7C32FF),
        borderRadius: BorderRadius.circular(16),
      )
          : null,
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 13),
      child: Icon(
        icon,
        color: selected ? Color(0xFF7C32FF) : Colors.grey[400],
        size: 26,
      ),
    );
  }
}
