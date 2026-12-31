import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/conversation.dart';
import '../models/message.dart';

/// Holds channels, DMs, messages and the active chat.
class ChatProvider extends ChangeNotifier {
  final chats = [
    Conversation('c1', 'general', unread: 2),
    Conversation('c2', 'flutter-team'),
    Conversation('c3', 'random'),
    Conversation('d1', 'Priya', isDm: true, unread: 1),
    Conversation('d2', 'Rahul', isDm: true),
    Conversation('d3', 'Sneha', isDm: true),
  ];

  List<Message> _messages = [];
  String? activeId;
  Timer? _timer;
  int _tick = 0;

  Conversation? get activeChat {
    for (final chat in chats) {
      if (chat.id == activeId) return chat;
    }
    return null;
  }

  List<Message> messagesFor(String chatId) =>
      _messages.where((m) => m.chatId == chatId).toList();

  String lastMessageFor(String chatId) {
    final list = messagesFor(chatId);
    if (list.isEmpty) return 'No messages yet';
    return '${list.last.sender}: ${list.last.text}';
  }

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();

    final saved = prefs.getString('messages');
    if (saved != null) {
      final List list = jsonDecode(saved);
      _messages = list.map((e) => Message.fromJson(e)).toList();
    } else {
      final now = DateTime.now();
      _messages = [
        Message('c1', 'Priya', 'Good morning, team!', now),
        Message('c1', 'Rahul', 'Standup in 10 minutes', now),
        Message('c2', 'Sneha', 'Flutter build is ready for testing', now),
        Message('c3', 'Rahul', 'Lunch plan for Friday?', now),
        Message('d1', 'Priya', 'Can you check my PR?', now),
        Message('d2', 'Rahul', 'Please review the latest changes', now),
        Message('d3', 'Sneha', 'Joining the call soon', now),
      ];
    }

    for (final chat in chats) {
      chat.unread = prefs.getInt('unread_${chat.id}') ?? chat.unread;
    }
    notifyListeners();

    // Fake incoming messages, so unread badges update live.
    _timer ??= Timer.periodic(const Duration(seconds: 45), (_) => _receive());
  }

  void open(Conversation chat) {
    activeId = chat.id;
    chat.unread = 0;
    notifyListeners();
    _save();
  }

  void close() {
    activeId = null;
    notifyListeners();
  }

  void send(String text, String sender) {
    if (activeId == null || text.trim().isEmpty) return;

    _messages.add(Message(activeId!, sender, text.trim(), DateTime.now()));
    notifyListeners();
    _save();
  }

  void _receive() {
    const texts = [
      'Any update on this?',
      'Looks good to me',
      'Joining soon',
      'Please check the latest build',
      'Meeting moved to 4 PM',
      'Thanks, this is clear now',
    ];
    final chat = chats[_tick % chats.length];
    final sender = chat.isDm ? chat.name : 'Sneha';

    _messages.add(
        Message(chat.id, sender, texts[_tick % texts.length], DateTime.now()));
    if (chat.id != activeId) chat.unread++;
    _tick++;
    notifyListeners();
    _save();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    final data = _messages.map((m) => m.toJson()).toList();
    await prefs.setString('messages', jsonEncode(data));

    for (final chat in chats) {
      await prefs.setInt('unread_${chat.id}', chat.unread);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
