import 'package:flutter/material.dart';
import '../models/message.dart';
import '../models/chat_user.dart';
import '../widgets/message_bubble.dart';
import '../widgets/message_input.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<Message> _messages = [];
  final ScrollController _scrollController = ScrollController();
  
  // Mock user data
  final ChatUser _otherUser = ChatUser(
    id: '1',
    name: 'Nguyễn Văn A',
    avatarUrl: 'https://i.pravatar.cc/150?img=1',
    isOnline: true,
  );

  @override
  void initState() {
    super.initState();
    _loadMockMessages();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _loadMockMessages() {
    // Mock messages để demo
    final now = DateTime.now();
    setState(() {
      _messages.addAll([
        Message(
          id: '1',
          text: 'Chào bạn! 👋',
          timestamp: now.subtract(const Duration(minutes: 30)),
          isSentByMe: false,
        ),
        Message(
          id: '2',
          text: 'Xin chào! Bạn khỏe không?',
          timestamp: now.subtract(const Duration(minutes: 29)),
          isSentByMe: true,
        ),
        Message(
          id: '3',
          text: 'Mình khỏe, cảm ơn bạn! Còn bạn thế nào?',
          timestamp: now.subtract(const Duration(minutes: 28)),
          isSentByMe: false,
        ),
        Message(
          id: '4',
          text: 'Mình cũng ổn. Dự án của bạn tiến triển như thế nào rồi?',
          timestamp: now.subtract(const Duration(minutes: 27)),
          isSentByMe: true,
        ),
        Message(
          id: '5',
          text: 'Đang làm Flutter App. Đây là Project 4 - Chat UI Clone 😊',
          timestamp: now.subtract(const Duration(minutes: 26)),
          isSentByMe: false,
        ),
        Message(
          id: '6',
          text: 'Nghe có vẻ thú vị đấy! Chúc bạn thành công nhé!',
          timestamp: now.subtract(const Duration(minutes: 25)),
          isSentByMe: true,
        ),
        Message(
          id: '7',
          text: 'Cảm ơn bạn! 🎉',
          timestamp: now.subtract(const Duration(minutes: 24)),
          isSentByMe: false,
        ),
      ]);
    });
    
    // Scroll to bottom after loading messages
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToBottom();
    });
  }

  void _handleSendMessage(String text) {
    if (text.trim().isEmpty) return;

    final newMessage = Message(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: text,
      timestamp: DateTime.now(),
      isSentByMe: true,
    );

    setState(() {
      _messages.add(newMessage);
    });

    // Scroll to bottom when new message is sent
    _scrollToBottom();

    // Simulate receiving a reply after 1 second
    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;
      
      final replyMessage = Message(
        id: (DateTime.now().millisecondsSinceEpoch + 1).toString(),
        text: _generateAutoReply(text),
        timestamp: DateTime.now(),
        isSentByMe: false,
      );

      setState(() {
        _messages.add(replyMessage);
      });

      _scrollToBottom();
    });
  }

  String _generateAutoReply(String message) {
    // Simple auto-reply logic
    final lowerCase = message.toLowerCase();
    if (lowerCase.contains('chào') || lowerCase.contains('hello') || lowerCase.contains('hi')) {
      return 'Chào bạn! 😊';
    } else if (lowerCase.contains('khỏe')) {
      return 'Mình khỏe, cảm ơn bạn!';
    } else if (lowerCase.contains('👍')) {
      return '👍';
    } else if (lowerCase.contains('cảm ơn') || lowerCase.contains('thanks')) {
      return 'Không có gì! 😊';
    } else {
      final replies = [
        'Thật sao? 😮',
        'Mình hiểu rồi!',
        'Được đó! ✅',
        'Nghe hay đấy! 🎉',
        'Ok, noted! 📝',
      ];
      return replies[DateTime.now().second % replies.length];
    }
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            // TODO: Navigate back
          },
        ),
        title: Row(
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: Colors.blue,
                  child: Text(
                    _otherUser.name[0],
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                if (_otherUser.isOnline)
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Theme.of(context).colorScheme.surface,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _otherUser.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    _otherUser.isOnline ? 'Đang hoạt động' : 'Offline',
                    style: TextStyle(
                      fontSize: 12,
                      color: _otherUser.isOnline
                          ? Colors.green
                          : Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.call),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Tính năng gọi điện sẽ được thêm sau'),
                  duration: Duration(seconds: 1),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.videocam),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Tính năng gọi video sẽ được thêm sau'),
                  duration: Duration(seconds: 1),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Tính năng thông tin sẽ được thêm sau'),
                  duration: Duration(seconds: 1),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: _messages.isEmpty
                ? Center(
                    child: Text(
                      'Chưa có tin nhắn nào',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 16,
                      ),
                    ),
                  )
                : ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    itemCount: _messages.length,
                    itemBuilder: (context, index) {
                      return MessageBubble(message: _messages[index]);
                    },
                  ),
          ),
          MessageInput(onSendMessage: _handleSendMessage),
        ],
      ),
    );
  }
}
