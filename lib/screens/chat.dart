import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/chat_provider.dart';
import '../widgets/avatar.dart';
import '../widgets/date_chip.dart';
import '../widgets/message_bubble.dart';
import '../widgets/message_input.dart';

/// Messages of the active channel or DM, with keyword search.
class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key, this.embedded = false});

  final bool embedded;

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ChatProvider>();
    final chat = provider.activeChat;
    if (chat == null) return const Scaffold();

    final query = _query.trim().toLowerCase();
    final messages = provider
        .messagesFor(chat.id)
        .where((m) => m.text.toLowerCase().contains(query))
        .toList()
        .reversed
        .toList();

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: !widget.embedded,
        title: Row(
          children: [
            if (chat.isDm) ...[
              Avatar(name: chat.name, radius: 16),
              const SizedBox(width: 10),
            ],
            Text(chat.isDm ? chat.name : '# ${chat.name}'),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8),
              child: TextField(
                decoration: const InputDecoration(
                  hintText: 'Search messages',
                  prefixIcon: Icon(Icons.search),
                  isDense: true,
                ),
                onChanged: (v) => setState(() => _query = v),
              ),
            ),
            Expanded(
              child: messages.isEmpty
                  ? Center(
                  child: Text(query.isEmpty
                      ? 'No messages yet. Send the first message.'
                      : 'No messages match your search.'))
              // reverse keeps the newest message at the bottom
                  : ListView.builder(
                reverse: true,
                itemCount: messages.length,
                itemBuilder: (_, i) {
                  final message = messages[i];
                  // the list is reversed, so i + 1 is the older one
                  final newDay = i == messages.length - 1 ||
                      !DateUtils.isSameDay(
                          message.time, messages[i + 1].time);
                  return Column(
                    children: [
                      if (newDay) DateChip(date: message.time),
                      MessageBubble(
                        message: message,
                        isMine: message.sender ==
                            context.read<AuthProvider>().userName,
                        query: query,
                      ),
                    ],
                  );
                },
              ),
            ),
            MessageInput(
              onSend: (text) => provider.send(
                  text, context.read<AuthProvider>().userName!),
            ),
          ],
        ),
      ),
    );
  }
}
