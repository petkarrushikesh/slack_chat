class Conversation {
  final String id;
  final String name;
  final bool isDm;
  int unread;

  Conversation(this.id, this.name, {this.isDm = false, this.unread = 0});
}
