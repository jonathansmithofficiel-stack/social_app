import 'package:flutter/material.dart';

class StoryWidget extends StatelessWidget {
  final String image;
  final String username;
  final VoidCallback onTap;

  const StoryWidget({
    super.key,
    required this.image,
    required this.username,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.all(8),
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [Colors.purple, Colors.blue],
              ),
            ),
            child: CircleAvatar(
              radius: 30,
              backgroundImage: NetworkImage(image),
            ),
          ),
          Text(username),
        ],
}