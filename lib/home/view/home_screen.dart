import 'package:chatbox/shared/theme.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = '/home';

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: AppTheme.darkTheme.primaryColor,
        foregroundColor: Colors.white,
        leading: GestureDetector(onTap: () {}, child: Icon(Icons.search)),
        title: Text("Home"),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: CircleAvatar(
              backgroundColor: AppTheme.darkTheme.primaryColor,
              child: Image.asset("assets/images/Logo-chat.png"),
            ),
          ),
        ],
      ),
      body: Center(child: Text("Home")),
    );
  }
}
