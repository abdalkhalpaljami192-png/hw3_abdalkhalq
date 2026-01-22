import 'package:flutter/material.dart';
import 'package:hw_abdalkhalq/constants/routes_names.dart';
import 'package:hw_abdalkhalq/pages/widgets/custom_button.dart';
import 'package:hw_abdalkhalq/router.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String user = "mo_1";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
        leading: Icon(Icons.home),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            CustomButton(
              text: " المحادثات",
              backgroundColor: Colors.green,
              icon: Icons.chat_sharp,
              onPressed: () => RoManager.navTo(RouteNames.chats, arg: user),
            ),

            CustomButton(
              text: " الملف الشخصي",
              icon: Icons.account_box_outlined,

              onPressed: () => RoManager.navTo(RouteNames.profile),
            ),

            CustomButton(
              text: "الاعدادات",
              icon: Icons.settings,
              backgroundColor: Colors.grey,
              onPressed: () => RoManager.navTo(RouteNames.settings),
            ),
          ],
        ),
      ),
    );
  }
}
