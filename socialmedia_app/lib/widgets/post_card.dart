import 'package:flutter/material.dart';

class PostCard extends StatelessWidget {
  const PostCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(12),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: CircleAvatar(backgroundColor: Colors.teal[100]),
        title: const Text("Sarah is lending a Ladder"),
        subtitle: const Text("Need it for the weekend? It's on my porch."),
        trailing: TextButton(onPressed: () {}, child: const Text("View")),
      ),
    );
  }
}