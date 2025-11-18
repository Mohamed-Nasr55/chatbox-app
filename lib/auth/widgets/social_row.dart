import 'package:flutter/material.dart';

class SocialRow extends StatelessWidget {
  const SocialRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        socialButton("assets/images/google_logo.png"),
        const SizedBox(width: 20),
        socialButton("assets/images/facebook_logo.png"),
        const SizedBox(width: 20),
        socialButton("assets/images/apple_logo.png"),
      ],
    );
  }

  Widget socialButton(String imagePath) {
    return CircleAvatar(
      backgroundColor: Colors.black,
      child: Image.asset(imagePath, width: 28),
    );
  }
}
