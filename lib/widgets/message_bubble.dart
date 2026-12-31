import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/message.dart';
import '../utils/theme.dart';
import 'avatar.dart';

/// Own messages sit on the right, others on the left with an avatar.
class MessageBubble extends StatelessWidget {
  const MessageBubble({
    super.key,
    required this.message,
    required this.isMine,
    this.query = '',
  });

  final Message message;
  final bool isMine;
  final String query; // already lower case

  List<TextSpan> _highlight(String text) {
    if (query.isEmpty) return [TextSpan(text: text)];

    final spans = <TextSpan>[];
    text.splitMapJoin(
      RegExp(RegExp.escape(query), caseSensitive: false),
      onMatch: (m) {
        spans.add(TextSpan(
            text: m[0],
            style: const TextStyle(
                backgroundColor: Colors.yellow, color: Colors.black)));
        return '';
      },
      onNonMatch: (part) {
        spans.add(TextSpan(text: part));
        return '';
      },
    );
    return spans;
  }

  @override
  Widget build(BuildContext context) {
    final textColor = isMine ? Colors.white : Colors.black87;
    const round = Radius.circular(18);
    const sharp = Radius.circular(4);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      child: Row(
        mainAxisAlignment:
        isMine ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isMine) ...[
            Avatar(name: message.sender, radius: 16),
            const SizedBox(width: 8),
          ] else
            const SizedBox(width: 48),
          Flexible(
            child: Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: isMine ? null : Colors.white,
                gradient: isMine ? brandGradient : null,
                borderRadius: BorderRadius.only(
                  topLeft: round,
                  topRight: round,
                  bottomLeft: isMine ? round : sharp,
                  bottomRight: isMine ? sharp : round,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!isMine)
                    Text(message.sender,
                        style: const TextStyle(
                            color: violet,
                            fontSize: 12,
                            fontWeight: FontWeight.w600)),
                  Text.rich(
                    TextSpan(children: _highlight(message.text)),
                    style: TextStyle(color: textColor),
                  ),
                  const SizedBox(height: 2),
                  Text(DateFormat('h:mm a').format(message.time),
                      style: TextStyle(
                          color: textColor.withValues(alpha: 0.6),
                          fontSize: 10)),
                ],
              ),
            ),
          ),
          if (!isMine) const SizedBox(width: 48),
        ],
      ),
    );
  }
}
