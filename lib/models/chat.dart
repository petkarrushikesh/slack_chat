
import 'package:flutter/material.dart';
import 'message.dart';

class Chat {
  final String id;
  final String name;
  final String subtitle;
  final Color color;
  int unread;
  String lastMessage;
  final List<Message> messages;

  Chat({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.color,
    this.unread = 0,
    required this.lastMessage,
    required this.messages,
  });
}
