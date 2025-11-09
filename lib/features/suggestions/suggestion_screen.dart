import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:social_ai/models/message.dart';

class SuggestionScreen extends StatelessWidget {
  final List<Message> list;

  const SuggestionScreen({super.key, required this.list});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Suggestions')),
      body: ListView.builder(
        itemCount: list.length,
        itemBuilder: (context, i) {
          final message = list[i];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
            child: ListTile(
              title: Text(message.text),
              subtitle: Text('From: ${message.sender}'),
              trailing: IconButton(
                icon: const Icon(Icons.share),
                onPressed: () async {
                  await Share.share(message.text);
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
