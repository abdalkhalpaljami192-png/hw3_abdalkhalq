import 'package:flutter/material.dart';

class ChatsPage extends StatefulWidget {
  final user;
  ChatsPage({super.key, required this.user});

  @override
  State<ChatsPage> createState() => _ChatsPageState();
}

class _ChatsPageState extends State<ChatsPage> {
  List<Map> names = [
    {'name': "abod", 'lastTime': "20"},
    {'name': "ahmed", 'lastTime': "23"},
    {'name': "abod", 'lastTime': "20"},
    {'name': "ahmed", 'lastTime': "23"},
    {'name': "abod", 'lastTime': "20"},
    {'name': "ahmed", 'lastTime': "23"},
    {'name': "abod", 'lastTime': "20"},
    {'name': "ahmed", 'lastTime': "23"},
    {'name': "abod", 'lastTime': "20"},
    {'name': "ahmed", 'lastTime': "23"},
    {'name': "abod", 'lastTime': "20"},
    {'name': "ahmed", 'lastTime': "23"},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Chats"),
                Column(
                  children: [
                    Icon(Icons.account_box, color: Colors.white),
                    Text(
                      widget.user,
                      style: TextStyle(color: Colors.white, fontSize: 8),
                    ),
                  ],
                ),
              ],
            ),

            leading: Icon(Icons.chat),
            backgroundColor: Colors.blueAccent,
            centerTitle: true,
            floating: true,
            snap: true,

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(25),
                bottomRight: Radius.circular(25),
              ),
            ),
          ),

          SliverList.builder(
            itemCount: names.length,
            itemBuilder: (context, i) {
              return Column(
                children: [
                  Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ListTile(
                      isThreeLine: true,
                      title: Text('${names[i]['name']}'),
                      subtitle: Text('${names[i]['lastTime']} pm'),
                      trailing: Icon(
                        Icons.chat_rounded,
                        color: Colors.blueAccent,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.call),
      ),
    );
  }
}
