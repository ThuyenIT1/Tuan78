class Message {
  final String id;
  final String text;
  final DateTime timestamp;
  final bool isSentByMe;
  final String? imageUrl;

  Message({
    required this.id,
    required this.text,
    required this.timestamp,
    required this.isSentByMe,
    this.imageUrl,
  });

  // Factory constructor để tạo message từ JSON
  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      id: json['id'],
      text: json['text'],
      timestamp: DateTime.parse(json['timestamp']),
      isSentByMe: json['isSentByMe'],
      imageUrl: json['imageUrl'],
    );
  }

  // Convert message thành JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
      'timestamp': timestamp.toIso8601String(),
      'isSentByMe': isSentByMe,
      'imageUrl': imageUrl,
    };
  }
}
