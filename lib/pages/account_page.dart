import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../services/shop_state.dart';
import 'login_page.dart';

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  String name = 'Kevin Denniswhara';
  String email = 'Kevin@idn.sch.id';
  bool notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: ShopState.instance,
      builder: (context, _) => Scaffold(
        appBar: AppBar(
          title: const Text('Profil saya'),
          actions: [
            IconButton(
              tooltip: 'Edit profil',
              onPressed: () => _showEditProfile(context),
              icon: const Icon(Icons.edit_outlined),
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.md,
            AppSpacing.sm,
            AppSpacing.md,
            AppSpacing.xl,
          ),
          children: [
            _buildProfileCard(context),
            const SizedBox(height: AppSpacing.md),
            _buildOverview(context),
            const SizedBox(height: AppSpacing.xl),
            _buildSectionTitle('Akun'),
            const SizedBox(height: AppSpacing.sm),
            _buildMenuCard([
              _MenuItem(
                icon: Icons.person_outline,
                title: 'Edit profile',
                subtitle: 'Perbarui nama dan email kamu',
                onTap: () => _showEditProfile(context),
              ),
              _MenuItem(
                icon: Icons.lock_outline,
                title: 'Ganti password',
                subtitle: 'Jaga keamanan akun kamu',
                onTap: () => _showChangePassword(context),
              ),
            ]),
            const SizedBox(height: AppSpacing.lg),
            _buildSectionTitle('Pembayaran'),
            const SizedBox(height: AppSpacing.sm),
            _buildMenuCard([
              _MenuItem(
                icon: Icons.account_balance_wallet_outlined,
                title: 'SpherePay',
                subtitle: 'Kelola saldo dan riwayat transaksi',
                onTap: () => Navigator.pushNamed(context, '/spherepay'),
              ),
              _MenuItem(
                icon: Icons.favorite_border_rounded,
                title: 'Wishlist',
                subtitle: 'Lihat produk yang kamu simpan',
                onTap: () => Navigator.pushNamed(context, '/wishlist'),
              ),
            ]),
            const SizedBox(height: AppSpacing.lg),
            _buildSectionTitle('Preferensi'),
            const SizedBox(height: AppSpacing.sm),
            _buildMenuCard([
              _MenuItem(
                icon: Icons.notifications_none_rounded,
                title: 'Notifikasi',
                subtitle: notificationsEnabled
                    ? 'Notifikasi sedang aktif'
                    : 'Notifikasi sedang nonaktif',
                trailing: Switch.adaptive(
                  value: notificationsEnabled,
                  onChanged: (value) =>
                      setState(() => notificationsEnabled = value),
                ),
                onTap: () => setState(
                  () => notificationsEnabled = !notificationsEnabled,
                ),
              ),
              _MenuItem(
                icon: Icons.help_outline_rounded,
                title: 'Bantuan & support',
                subtitle: 'Temukan jawaban atau hubungi kami',
                onTap: () => _showHelp(context),
              ),
            ]),
            const SizedBox(height: AppSpacing.lg),
            _buildMenuCard([
              _MenuItem(
                icon: Icons.logout_rounded,
                title: 'Logout',
                subtitle: 'Keluar dari akun ini',
                destructive: true,
                onTap: () => _showLogoutDialog(context),
              ),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(3),
            decoration: const BoxDecoration(
              color: AppColors.accent,
              shape: BoxShape.circle,
            ),
            child: const CircleAvatar(
              radius: 39,
              backgroundImage: AssetImage('assets/images/AvatarImage.jpg'),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  email,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: AppSpacing.md),
                InkWell(
                  onTap: () => _showEditProfile(context),
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Edit profil',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(width: 4),
                        Icon(
                          Icons.arrow_forward_rounded,
                          color: Colors.white,
                          size: 17,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOverview(BuildContext context) {
    final state = ShopState.instance;
    return Row(
      children: [
        Expanded(
          child: _OverviewTile(
            icon: Icons.shopping_bag_outlined,
            value: '${state.cartCount}',
            label: 'Dalam cart',
            onTap: () => Navigator.pushNamed(context, '/cart'),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: _OverviewTile(
            icon: Icons.favorite_border_rounded,
            value: '${state.favoriteProducts.length}',
            label: 'Favorit',
            onTap: () => _showFavorites(context),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) => Text(
    title,
    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
  );

  Widget _buildMenuCard(List<_MenuItem> items) => Card(
    child: Column(
      children: [
        for (var index = 0; index < items.length; index++) ...[
          _buildMenuItem(items[index]),
          if (index < items.length - 1)
            const Divider(height: 1, indent: 64, endIndent: 16),
        ],
      ],
    ),
  );

  Widget _buildMenuItem(_MenuItem item) => InkWell(
    onTap: item.onTap,
    borderRadius: BorderRadius.circular(AppRadius.lg),
    child: Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: 13,
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: item.destructive
                  ? AppColors.error.withValues(alpha: .1)
                  : AppColors.primarySoft,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Icon(
              item.icon,
              color: item.destructive ? AppColors.error : AppColors.primary,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: item.destructive ? AppColors.error : null,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  item.subtitle,
                  style: const TextStyle(color: AppColors.muted, fontSize: 12),
                ),
              ],
            ),
          ),
          item.trailing ??
              Icon(
                Icons.chevron_right_rounded,
                color: item.destructive ? AppColors.error : AppColors.muted,
              ),
        ],
      ),
    ),
  );

  Future<void> _showEditProfile(BuildContext context) async {
    final nameController = TextEditingController(text: name);
    final emailController = TextEditingController(text: email);
    final formKey = GlobalKey<FormState>();
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Edit profile'),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Nama'),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Nama wajib diisi'
                    : null,
              ),
              const SizedBox(height: AppSpacing.sm),
              TextFormField(
                controller: emailController,
                decoration: const InputDecoration(labelText: 'Email'),
                keyboardType: TextInputType.emailAddress,
                validator: (value) => value == null || !value.contains('@')
                    ? 'Email tidak valid'
                    : null,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () {
              if (!formKey.currentState!.validate()) return;
              setState(() {
                name = nameController.text.trim();
                email = emailController.text.trim();
              });
              Navigator.pop(dialogContext);
              _showMessage('Profil berhasil diperbarui');
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
    nameController.dispose();
    emailController.dispose();
  }

  Future<void> _showChangePassword(BuildContext context) async {
    final formKey = GlobalKey<FormState>();
    final passwordController = TextEditingController();
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Ganti password'),
        content: Form(
          key: formKey,
          child: TextFormField(
            controller: passwordController,
            obscureText: true,
            decoration: const InputDecoration(labelText: 'Password baru'),
            validator: (value) =>
                value == null || value.length < 6 ? 'Minimal 6 karakter' : null,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () {
              if (!formKey.currentState!.validate()) return;
              Navigator.pop(dialogContext);
              _showMessage('Password berhasil diperbarui');
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
    passwordController.dispose();
  }

  void _showHelp(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Bantuan & support'),
        content: const Text(
          'Butuh bantuan dengan pesanan atau akun? Tim support kami siap membantu melalui chat.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Tutup'),
          ),
          FilledButton.icon(
            onPressed: () {
              Navigator.pop(dialogContext);
              Navigator.pushNamed(context, '/chat');
            },
            icon: const Icon(Icons.chat_bubble_outline),
            label: const Text('Buka chat'),
          ),
        ],
      ),
    );
  }

  void _showFavorites(BuildContext context) {
    final count = ShopState.instance.favoriteProducts.length;
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Produk favorit'),
        content: Text(
          count == 0
              ? 'Belum ada produk favorit.'
              : 'Kamu memiliki $count produk favorit. Buka Home untuk melihat dan mengelolanya.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Tutup'),
          ),
          if (count > 0)
            FilledButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                Navigator.pushNamed(context, '/');
              },
              child: const Text('Buka Home'),
            ),
        ],
      ),
    );
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Kamu yakin ingin keluar dari akun ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.error),
            onPressed: () {
              Navigator.pop(dialogContext);
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
                (_) => false,
              );
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}

class _OverviewTile extends StatelessWidget {
  const _OverviewTile({
    required this.icon,
    required this.value,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String value;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Card(
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primary),
            const SizedBox(width: AppSpacing.sm),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  label,
                  style: const TextStyle(color: AppColors.muted, fontSize: 12),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

class _MenuItem {
  const _MenuItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.trailing,
    this.destructive = false,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Widget? trailing;
  final bool destructive;
}
