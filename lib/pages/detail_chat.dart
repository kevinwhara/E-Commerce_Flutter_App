import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../widgets/app_image.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key, required this.contactName});
  final String contactName;
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final controller = TextEditingController();
  final scrollController = ScrollController();
  final messages = <_Message>[
    const _Message(
      text: 'Halo, ada yang bisa kami bantu?',
      isMine: false,
      time: '13:00',
    ),
  ];
  final autoReplies = const [
    'Terima kasih sudah menghubungi kami. Pesanmu sudah kami terima.',
    'Baik, kami bantu cek dulu ya. Mohon tunggu sebentar.',
    'Untuk informasi produk terbaru, kamu bisa melihat katalog SP Shop.',
  ];
  int replyIndex = 0;

  @override
  void dispose() {
    controller.dispose();
    scrollController.dispose();
    super.dispose();
  }

  void sendMessage() {
    final text = controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      messages.add(_Message(text: text, isMine: true, time: _time));
      controller.clear();
      messages.add(
        _Message(
          text: autoReplies[replyIndex++ % autoReplies.length],
          isMine: false,
          time: _time,
        ),
      );
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients)
        scrollController.animateTo(
          0,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        );
    });
  }

  String get _time {
    final now = DateTime.now();
    return '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Row(
        children: [
          const ClipOval(
            child: SizedBox(
              width: 38,
              height: 38,
              child: AppNetworkImage(
                url:
                    'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=200',
              ),
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.contactName,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Text(
                'Biasanya membalas cepat',
                style: TextStyle(fontSize: 11, color: AppColors.success),
              ),
            ],
          ),
        ],
      ),
    ),
    body: Column(
      children: [
        Expanded(
          child: ListView.builder(
            reverse: true,
            controller: scrollController,
            padding: const EdgeInsets.all(AppSpacing.md),
            itemCount: messages.length,
            itemBuilder: (_, index) {
              final message = messages[messages.length - index - 1];
              return _MessageBubble(message: message);
            },
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.sm,
              AppSpacing.md,
              AppSpacing.md,
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => sendMessage(),
                    decoration: const InputDecoration(
                      hintText: 'Tulis pesan...',
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                IconButton.filled(
                  onPressed: sendMessage,
                  icon: const Icon(Icons.send_rounded),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({required this.message});
  final _Message message;
  @override
  Widget build(BuildContext context) => Align(
    alignment: message.isMine ? Alignment.centerRight : Alignment.centerLeft,
    child: Container(
      constraints: const BoxConstraints(maxWidth: 300),
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      decoration: BoxDecoration(
        color: message.isMine ? AppColors.primary : AppColors.card,
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(AppRadius.lg),
          topRight: const Radius.circular(AppRadius.lg),
          bottomLeft: Radius.circular(
            message.isMine ? AppRadius.lg : AppRadius.sm,
          ),
          bottomRight: Radius.circular(
            message.isMine ? AppRadius.sm : AppRadius.lg,
          ),
        ),
        border: message.isMine ? null : Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: message.isMine
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          Text(
            message.text,
            style: TextStyle(
              color: message.isMine ? Colors.white : AppColors.text,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            message.time,
            style: TextStyle(
              color: message.isMine ? Colors.white70 : AppColors.muted,
              fontSize: 10,
            ),
          ),
        ],
      ),
    ),
  );
}

class _Message {
  const _Message({
    required this.text,
    required this.isMine,
    required this.time,
  });
  final String text;
  final bool isMine;
  final String time;
}
