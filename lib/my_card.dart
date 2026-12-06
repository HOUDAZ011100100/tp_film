import 'package:flutter/material.dart';

class MyCard extends StatelessWidget {
  final IconData leftIcon;
  final Color iconColor;
  final String title;
  final String subtitle;

  const MyCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.leftIcon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFFAF7FC),
      elevation: 6,
      margin: const EdgeInsets.symmetric(vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        dense: true,
        visualDensity: const VisualDensity(vertical: -1),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12),
        minLeadingWidth: 32,
        horizontalTitleGap: 12,
        leading: Icon(leftIcon, size: 20, color: iconColor),
        title: Text(
          title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 14, color: Color(0xFF333039)),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(fontSize: 12, color: Color(0xFF5F5B64)),
        ),
      ),
    );
  }
}
