import 'package:flutter/material.dart';
import 'package:task_chat_ui/model.dart';

class CustomScrollview extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.all(10),
              margin: EdgeInsets.all(10),
              height: 40,
              width: 300,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: const Color.fromARGB(255, 215, 213, 213),
              ),
              child: Row(
                spacing: 5,
                children: [
                  Icon(Icons.search),
                  Text('Search', style: TextStyle(color: Colors.grey)),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                shrinkWrap: true,
                itemCount: users.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CircleAvatar(
                      backgroundColor: Colors.blue,
                      radius: 40,
                      child: CircleAvatar(
                        radius: 35,
                        backgroundImage: NetworkImage(users[index].image),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: ListView.builder(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: users.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.blue,
                    radius: 40,
                    child: CircleAvatar(
                      radius: 35,
                      backgroundImage: NetworkImage(users[index].image),
                    ),
                  ),
                  title: Text(users[index].title),
                  subtitle: Text(users[index].subTitle),
                  trailing: Icon(Icons.check_circle_outline),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
