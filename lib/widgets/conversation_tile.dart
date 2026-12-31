import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/conversation.dart';
import '../utils/theme.dart';
import 'avatar.dart';

class ConversationTile extends StatelessWidget {
  const ConversationTile({
    super.key,
    required this.chat,
    required this.subtitle,
    required this.time,
    required this.selected,
    required this.onTap,
  });

  final Conversation chat;
  final String subtitle;
  final DateTime? time;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final unread = chat.unread > 0;

    return Card(
      elevation: 0,
      color: selected ? const Color(0xFFEBDDF0) : Colors.white,
      margin: const EdgeInsets.symmetric(vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        onTap: onTap,
        leading: chat.isDm
            ? Avatar(name: chat.name)
            : const CircleAvatar(
          radius: 22,
          backgroundColor: plum,
          child: Icon(Icons.tag, color: Colors.white),
        ),
        title: Text(chat.name,
            style: TextStyle(
                fontWeight: unread ? FontWeight.bold : FontWeight.w500)),
        subtitle:
        Text(subtitle, maxLines: 1, overflow: TextOverflow.ellipsis),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (time != null)
              Text(DateFormat('h:mm a').format(time!),
                  style: Theme.of(context).textTheme.bodySmall),
            if (unread) ...[
              const SizedBox(height: 4),
              Badge(label: Text('${chat.unread}')),
            ],
          ],
        ),
      ),
    );
  }
}
