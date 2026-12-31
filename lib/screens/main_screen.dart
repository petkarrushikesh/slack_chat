import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:slack_chat/screens/chat.dart';
import '../models/conversation.dart';
import '../providers/chat_provider.dart';
import '../widgets/conversation_tile.dart';
import 'profile_screen.dart';

/// Bottom tabs: Channels, Direct messages, Profile.
/// On wide screens the open chat sits beside the list.
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  static const _titles = ['Channels', 'Direct Messages', 'Profile'];
  int _index = 0;

  Future<void> _open(Conversation chat, bool wide) async {
    final provider = context.read<ChatProvider>();
    provider.open(chat);
    if (wide) return;

    await Navigator.push(
        context, MaterialPageRoute(builder: (_) => const ChatScreen()));
    provider.close(); // new messages count as unread again
  }

  Widget _list(ChatProvider provider, bool isDm, bool wide) {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        for (final chat in provider.chats.where((c) => c.isDm == isDm))
          ConversationTile(
            chat: chat,
            subtitle: provider.lastMessageFor(chat.id),
            time: provider.messagesFor(chat.id).isEmpty
                ? null
                : provider.messagesFor(chat.id).last.time,
            selected: chat.id == provider.activeId,
            onTap: () => _open(chat, wide),
          ),
      ],
    );
  }

  Widget _badge(ChatProvider provider, bool isDm, IconData icon) {
    final count = provider.chats
        .where((c) => c.isDm == isDm)
        .fold(0, (sum, c) => sum + c.unread);
    return Badge(
        isLabelVisible: count > 0, label: Text('$count'), child: Icon(icon));
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ChatProvider>();
    final wide = MediaQuery.sizeOf(context).width > 700;

    final page = _index == 2
        ? const ProfileScreen()
        : _list(provider, _index == 1, wide);

    return Scaffold(
      appBar: AppBar(title: Text(_titles[_index])),
      body: wide && _index != 2
          ? Row(
        children: [
          SizedBox(width: 300, child: page),
          const VerticalDivider(width: 1),
          Expanded(
            child: provider.activeId == null
                ? const Center(child: Text('Select a chat'))
                : ChatScreen(
                key: ValueKey(provider.activeId), embedded: true),
          ),
        ],
      )
          : page,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) {
          provider.close();
          setState(() => _index = i);
        },
        items: [
          BottomNavigationBarItem(
              icon: _badge(provider, false, Icons.tag), label: 'Channels'),
          BottomNavigationBarItem(
              icon: _badge(provider, true, Icons.chat_bubble_outline),
              label: 'DMs'),
          const BottomNavigationBarItem(
              icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}
