import 'package:flutter/material.dart';
import 'package:hw_abdalkhalq/pages/widgets/custom_button.dart';
import 'package:hw_abdalkhalq/router.dart';

class UserProfilePage extends StatelessWidget {
  const UserProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(" الملف الشخصي "),
        leading: Icon(Icons.account_box),
        backgroundColor: Colors.blueAccent,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Column(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage('images/logo1.png'),
                ),

                Card(
                  child: Column(
                    children: [Text("Abdalkhalq"), Text("Yemen")],
                  ),
                ),
              ],
            ),

            Icon(Icons.person),
            SizedBox(height: 20),

            CustomButton(text: "رجوع", onPressed: () => RoManager.pop()),
          ],
        ),
      ),
    );
  }
}
