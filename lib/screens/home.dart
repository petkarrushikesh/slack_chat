import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/chat_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ChatProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Slack Chat')),
      body: ListView.builder(
        itemCount: provider.chats.length,
        itemBuilder: (context, i) {
          final chat = provider.chats[i];
          return ListTile(
            title: Text(chat.name),
            // TODO: unread badge and highlight
            onTap: () {
              // TODO: open the chat and go to ChatScreen
            },
          );
        },
      ),
    );
  }
}