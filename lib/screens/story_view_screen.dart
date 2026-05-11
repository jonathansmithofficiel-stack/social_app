import 'package:flutter/material.dart';

class StoryViewScreen extends StatelessWidget {
  final String image;
  final String username;

  const StoryViewScreen({
    super.key,
    required this.image,
    required this.username,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Center(child: Image.network(image)),
          Positioned(
            top: 50,
            left: 20,
            child: Row(
              children: [
                const CircleAvatar(child: Icon(Icons.person)),
                const SizedBox(width: 10),
                Text(username, style: const TextStyle(color: Colors.white)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
