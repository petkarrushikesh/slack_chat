
class Message {
  final String chatId;
  final String sender;
  final String text;
  final DateTime time;

  Message(
      this.chatId,
      this.sender,
      this.text,
      this.time,
      );

  Map<String, dynamic> toJson() => {
    'chatId': chatId,
    'sender': sender,
    'text': text,
    'time': time.toIso8601String(),
  };

  factory Message.fromJson(Map<String, dynamic> map) {
    return Message(
      map['chatId'] as String,
      map['sender'] as String,
      map['text'] as String,
      DateTime.parse(map['time'] as String),
    );
  }
}
