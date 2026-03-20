import 'package:flutter/material.dart';
import '../../app/theme/colors.dart';
import '../../app/theme/typography.dart';
import '../../core/widgets/glass_card.dart';
import '../../core/widgets/hackzen_text_field.dart';
import '../../core/widgets/hackzen_button.dart';
import 'package:flutter_animate/flutter_animate.dart';

class ChatScreen extends StatefulWidget {
  final String teamName;
  const ChatScreen({super.key, required this.teamName});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<ChatMessage> _messages = [
    ChatMessage(
      sender: "Jeevesh",
      message: "Hey team! Ready for the submission?",
      isMe: true,
      roleColor: HackZenColors.violet,
    ),
    ChatMessage(
      sender: "Sia",
      message: "Almost! Just fixing the last bug in the AI model.",
      isMe: false,
      roleColor: HackZenColors.cyan,
    ),
    ChatMessage(
      sender: "System",
      message:
          "HACKBOT: Analyzed current codebase. Performance optimization suggested for sector 7.",
      isMe: false,
      roleColor: HackZenColors.ai,
    ),
    ChatMessage(
      sender: "Judge Alex",
      message: "Reminder: Final submission locking in 2 hours precisely!",
      isMe: false,
      roleColor: HackZenColors.judge,
    ),
  ];

  void _sendMessage() {
    if (_controller.text.trim().isEmpty) return;
    setState(() {
      _messages.add(
        ChatMessage(
          sender: "Jeevesh",
          message: _controller.text,
          isMe: true,
          roleColor: HackZenColors.violet,
        ),
      );
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.teamName.toUpperCase(),
              style: HackZenTypography.heading2.copyWith(
                fontSize: 18,
                letterSpacing: 1,
              ),
            ),
            Text(
              "Alpha Channel | 4 Active Builders",
              style: HackZenTypography.caption.copyWith(
                color: HackZenColors.cyan,
              ),
            ),
          ],
        ),
        backgroundColor: HackZenColors.background.withValues(alpha: 0.5),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.videocam_rounded, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert_rounded, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      backgroundColor: HackZenColors.background,
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.fromLTRB(20, 120, 20, 20),
                  reverse: false,
                  physics: const BouncingScrollPhysics(),
                  itemCount: _messages.length,
                  itemBuilder: (context, index) {
                    final isAi = _messages[index].sender == "System";
                    return _ChatBubble(message: _messages[index], isAi: isAi)
                        .animate()
                        .fadeIn(duration: 400.ms)
                        .slideX(
                          begin: _messages[index].isMe ? 0.1 : -0.1,
                          end: 0,
                        );
                  },
                ),
              ),
              _buildInput(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInput() {
    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      borderRadius: 0,
      tint: 0.05,
      child: Row(
        children: [
          IconButton(
            icon: const Icon(
              Icons.add_circle_outline_rounded,
              color: HackZenColors.textMuted,
            ),
            onPressed: () {},
          ),
          Expanded(
            child: HackZenTextField(
              label: "",
              hint: "Transmit message...",
              controller: _controller,
            ),
          ),
          const SizedBox(width: 12),
          HackZenButton(
            label: "",
            icon: Icons.send_rounded,
            width: 50,
            height: 50,
            onTap: _sendMessage,
          ),
        ],
      ),
    );
  }
}

class ChatMessage {
  final String sender;
  final String message;
  final bool isMe;
  final Color roleColor;

  ChatMessage({
    required this.sender,
    required this.message,
    required this.isMe,
    required this.roleColor,
  });
}

class _ChatBubble extends StatelessWidget {
  final ChatMessage message;
  final bool isAi;

  const _ChatBubble({required this.message, required this.isAi});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: message.isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        child: Column(
          crossAxisAlignment:
              message.isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (!message.isMe) ...[
                  CircleAvatar(
                    radius: 8,
                    backgroundColor: message.roleColor.withValues(alpha: 0.2),
                    child: Icon(
                      Icons.person,
                      size: 10,
                      color: message.roleColor,
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
                Text(
                  message.sender,
                  style: HackZenTypography.label.copyWith(
                    fontSize: 9,
                    letterSpacing: 1,
                    color: message.roleColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            GlassCard(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
              tint: isAi ? 0.15 : (message.isMe ? 0.12 : 0.08),
              borderRadius: 20,
              shadowColor: isAi ? HackZenColors.ai : message.roleColor,
              child: Text(
                message.message,
                style: HackZenTypography.bodyMedium.copyWith(
                  height: 1.4,
                  color: isAi ? HackZenColors.sky : Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
