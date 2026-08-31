import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../widgets/app_image.dart';

class ChatListPage extends StatefulWidget {
  const ChatListPage({super.key});
  @override
  State<ChatListPage> createState() => _ChatListPageState();
}

class _ChatListPageState extends State<ChatListPage> {
  final searchController = TextEditingController();
  bool unreadOnly = false;
  final chats = const [
    _ChatPreview(
      name: 'Bakso Bakar',
      message: 'Segera memesan sebelum kehabisan.',
      time: '12:30',
      unread: true,
      avatar:
          'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=200',
    ),
    _ChatPreview(
      name: 'Nasi Padang',
      message: 'Halo, selamat datang di Warung Nasi Padang.',
      time: '12:05',
      avatar:
          'https://images.unsplash.com/photo-1574484284002-952d92456975?w=200',
    ),
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final query = searchController.text.toLowerCase();
    final visible = chats
        .where(
          (chat) =>
              (!unreadOnly || chat.unread) &&
              (query.isEmpty || chat.name.toLowerCase().contains(query)),
        )
        .toList();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chat'),
        actions: [
          IconButton(
            onPressed: () => showSearch(
              context: context,
              delegate: _ChatSearchDelegate(chats),
            ),
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.sm,
              AppSpacing.md,
              AppSpacing.md,
            ),
            child: Row(
              children: [
                Expanded(
                  child: _FilterChip(
                    label: 'Semua',
                    selected: !unreadOnly,
                    onTap: () => setState(() => unreadOnly = false),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: _FilterChip(
                    label: 'Belum dibaca',
                    selected: unreadOnly,
                    onTap: () => setState(() => unreadOnly = true),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: visible.isEmpty
                ? const Center(
                    child: Text(
                      'Tidak ada chat ditemukan',
                      style: TextStyle(color: AppColors.muted),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                    ),
                    itemCount: visible.length,
                    separatorBuilder: (_, __) =>
                        const SizedBox(height: AppSpacing.sm),
                    itemBuilder: (context, index) {
                      final chat = visible[index];
                      return Card(
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          leading: ClipOval(
                            child: SizedBox(
                              width: 50,
                              height: 50,
                              child: AppNetworkImage(url: chat.avatar),
                            ),
                          ),
                          title: Text(
                            chat.name,
                            style: const TextStyle(fontWeight: FontWeight.w800),
                          ),
                          subtitle: Text(
                            chat.message,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          trailing: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                chat.time,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.muted,
                                ),
                              ),
                              if (chat.unread)
                                Container(
                                  margin: const EdgeInsets.only(top: 5),
                                  width: 9,
                                  height: 9,
                                  decoration: const BoxDecoration(
                                    color: AppColors.primary,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                            ],
                          ),
                          onTap: () =>
                              Navigator.pushNamed(context, '/chat/detail'),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(AppRadius.lg),
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 11),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: selected ? AppColors.primarySoft : AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(
          color: selected ? AppColors.primary : AppColors.border,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: selected ? AppColors.primary : AppColors.muted,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
  );
}

class _ChatPreview {
  const _ChatPreview({
    required this.name,
    required this.message,
    required this.time,
    required this.avatar,
    this.unread = false,
  });
  final String name;
  final String message;
  final String time;
  final String avatar;
  final bool unread;
}

class _ChatSearchDelegate extends SearchDelegate<String> {
  _ChatSearchDelegate(this.chats);
  final List<_ChatPreview> chats;
  @override
  List<Widget>? buildActions(BuildContext context) => [
    IconButton(onPressed: () => query = '', icon: const Icon(Icons.clear)),
  ];
  @override
  Widget? buildLeading(BuildContext context) => IconButton(
    onPressed: () => close(context, ''),
    icon: const Icon(Icons.arrow_back),
  );
  @override
  Widget buildResults(BuildContext context) => _results(context);
  @override
  Widget buildSuggestions(BuildContext context) => _results(context);
  Widget _results(BuildContext context) {
    final results = chats
        .where((chat) => chat.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
    return ListView(
      children: results
          .map(
            (chat) => ListTile(
              title: Text(chat.name),
              subtitle: Text(chat.message),
              onTap: () {
                close(context, chat.name);
                Navigator.pushNamed(context, '/chat/detail');
              },
            ),
          )
          .toList(),
    );
  }
}
