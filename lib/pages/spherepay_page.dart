import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../models/wallet.dart';
import '../services/shop_state.dart';

String rupiah(num value) {
  final raw = value.toStringAsFixed(0);
  return 'Rp ${raw.replaceAllMapped(RegExp(r'(?=(\d{3})+$)'), (_) => '.')}';
}

class SpherePayPage extends StatelessWidget {
  const SpherePayPage({super.key});

  @override
  Widget build(BuildContext context) {
    final state = ShopState.instance;
    return AnimatedBuilder(
      animation: state,
      builder: (context, _) => Scaffold(
        appBar: AppBar(
          title: const Text('SpherePay'),
          actions: [
            IconButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const WalletSecurityPage()),
              ),
              icon: const Icon(Icons.security_outlined),
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            _WalletCard(state: state),
            const SizedBox(height: AppSpacing.lg),
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Aktivitas terbaru',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const TransactionsPage()),
                  ),
                  child: const Text('Lihat semua'),
                ),
              ],
            ),
            Card(
              child: state.transactions.isEmpty
                  ? const Padding(
                      padding: EdgeInsets.all(20),
                      child: Text('Belum ada transaksi.'),
                    )
                  : Column(
                      children: state.transactions
                          .take(3)
                          .map((tx) => TransactionTile(transaction: tx))
                          .toList(),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WalletCard extends StatelessWidget {
  const _WalletCard({required this.state});
  final ShopState state;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(AppSpacing.lg),
    decoration: BoxDecoration(
      color: AppColors.primary,
      borderRadius: BorderRadius.circular(AppRadius.xl),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Icon(Icons.account_balance_wallet_outlined, color: Colors.white),
            SizedBox(width: 8),
            Text(
              'SpherePay',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        const Text(
          'Available balance',
          style: TextStyle(color: Colors.white70),
        ),
        const SizedBox(height: 4),
        Text(
          rupiah(state.walletBalance),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: _WalletAction(
                icon: Icons.add,
                label: 'Top Up',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const TopUpPage()),
                ),
              ),
            ),
            Expanded(
              child: _WalletAction(
                icon: Icons.send_outlined,
                label: 'Send',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SendMoneyPage()),
                ),
              ),
            ),
            Expanded(
              child: _WalletAction(
                icon: Icons.qr_code_scanner,
                label: 'Scan / Pay',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const QrPaymentPage()),
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

class _WalletAction extends StatelessWidget {
  const _WalletAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: Column(
      children: [
        CircleAvatar(
          backgroundColor: Colors.white.withValues(alpha: .18),
          child: Icon(icon, color: Colors.white),
        ),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
      ],
    ),
  );
}

class TopUpPage extends StatefulWidget {
  const TopUpPage({super.key});
  @override
  State<TopUpPage> createState() => _TopUpPageState();
}

class _TopUpPageState extends State<TopUpPage> {
  final amounts = [25000, 50000, 100000, 200000, 500000, 1000000];
  final custom = TextEditingController();
  int? selected;
  String method = 'Bank Transfer';
  @override
  void dispose() {
    custom.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Top Up SpherePay')),
    body: ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        const Text(
          'Pilih nominal',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: amounts
              .map(
                (amount) => ChoiceChip(
                  label: Text(rupiah(amount)),
                  selected: selected == amount,
                  onSelected: (_) => setState(() => selected = amount),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 20),
        TextField(
          controller: custom,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Nominal lain',
            prefixText: 'Rp ',
          ),
          onChanged: (_) => setState(() => selected = null),
        ),
        const SizedBox(height: 24),
        const Text(
          'Metode pembayaran',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
        ),
        DropdownButtonFormField<String>(
          value: method,
          items:
              ['Bank Transfer', 'Virtual Account', 'QRIS', 'Debit/Credit Card']
                  .map(
                    (item) => DropdownMenuItem(value: item, child: Text(item)),
                  )
                  .toList(),
          onChanged: (value) => setState(() => method = value!),
          decoration: const InputDecoration(),
        ),
        const SizedBox(height: 28),
        FilledButton(
          onPressed: _confirm,
          child: const Text('Konfirmasi top up'),
        ),
      ],
    ),
  );

  void _confirm() {
    final value =
        selected ?? int.tryParse(custom.text.replaceAll('.', '')) ?? 0;
    if (value <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Masukkan nominal top up yang valid')),
      );
      return;
    }
    ShopState.instance.topUp(value.toDouble(), method);
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Top up berhasil'),
        content: Text('${rupiah(value)} sudah ditambahkan ke saldo SpherePay.'),
        actions: [
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('Selesai'),
          ),
        ],
      ),
    );
  }
}

class TransactionsPage extends StatelessWidget {
  const TransactionsPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Riwayat transaksi')),
    body: ShopState.instance.transactions.isEmpty
        ? const Center(child: Text('Belum ada transaksi.'))
        : ListView.builder(
            padding: const EdgeInsets.all(AppSpacing.md),
            itemCount: ShopState.instance.transactions.length,
            itemBuilder: (_, index) => TransactionTile(
              transaction: ShopState.instance.transactions[index],
            ),
          ),
  );
}

class TransactionTile extends StatelessWidget {
  const TransactionTile({super.key, required this.transaction});
  final WalletTransaction transaction;
  @override
  Widget build(BuildContext context) {
    final incoming = transaction.isMoneyIn;
    return ListTile(
      onTap: () => showDialog<void>(
        context: context,
        builder: (_) => AlertDialog(
          title: Text(transaction.title),
          content: Text(
            'ID: ${transaction.id}\n${transaction.description}\nStatus: ${transaction.status}',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Tutup'),
            ),
          ],
        ),
      ),
      leading: CircleAvatar(
        backgroundColor: incoming
            ? AppColors.primarySoft
            : AppColors.verySoftRed,
        child: Icon(
          incoming ? Icons.south_west : Icons.north_east,
          color: incoming ? AppColors.success : AppColors.error,
        ),
      ),
      title: Text(
        transaction.title,
        style: const TextStyle(fontWeight: FontWeight.w700),
      ),
      subtitle: Text(transaction.description),
      trailing: Text(
        '${incoming ? '+' : '-'}${rupiah(transaction.amount)}',
        style: TextStyle(
          color: incoming ? AppColors.success : AppColors.error,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class SendMoneyPage extends StatefulWidget {
  const SendMoneyPage({super.key});
  @override
  State<SendMoneyPage> createState() => _SendMoneyPageState();
}

class _SendMoneyPageState extends State<SendMoneyPage> {
  final amount = TextEditingController();
  String recipient = '@budi';
  @override
  void dispose() {
    amount.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Send Money')),
    body: ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        const Text(
          'Pilih penerima',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          value: recipient,
          items: ['@budi', '@ahmad', '@sarah']
              .map((item) => DropdownMenuItem(value: item, child: Text(item)))
              .toList(),
          onChanged: (value) => setState(() => recipient = value!),
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.person_outline),
          ),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: amount,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Nominal',
            prefixText: 'Rp ',
          ),
        ),
        const SizedBox(height: 24),
        FilledButton(onPressed: _send, child: const Text('Kirim uang')),
      ],
    ),
  );
  void _send() {
    final value = double.tryParse(amount.text) ?? 0;
    if (value <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Masukkan nominal yang valid')),
      );
      return;
    }
    if (!ShopState.instance.sendMoney(value, recipient)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Saldo SpherePay tidak cukup')),
      );
      return;
    }
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Transfer berhasil'),
        content: Text('${rupiah(value)} terkirim ke $recipient.'),
        actions: [
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('Selesai'),
          ),
        ],
      ),
    );
  }
}

class QrPaymentPage extends StatelessWidget {
  const QrPaymentPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Scan / Pay')),
    body: Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(AppRadius.lg),
                border: Border.all(color: AppColors.border),
              ),
              child: const Icon(
                Icons.qr_code_2,
                size: 170,
                color: AppColors.text,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'QR mock Sphere Coffee terdeteksi',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            const Text('Rp 35.000'),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () {
                if (!ShopState.instance.payWithWallet(35000, 'Sphere Coffee')) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Saldo SpherePay tidak cukup'),
                    ),
                  );
                  return;
                }
                showDialog<void>(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text('Pembayaran berhasil'),
                    content: const Text(
                      'Pembayaran ke Sphere Coffee berhasil.',
                    ),
                    actions: [
                      FilledButton(
                        onPressed: () {
                          Navigator.pop(context);
                          Navigator.pop(context);
                        },
                        child: const Text('Selesai'),
                      ),
                    ],
                  ),
                );
              },
              child: const Text('Bayar dengan SpherePay'),
            ),
          ],
        ),
      ),
    ),
  );
}

class WalletSecurityPage extends StatefulWidget {
  const WalletSecurityPage({super.key});
  @override
  State<WalletSecurityPage> createState() => _WalletSecurityPageState();
}

class _WalletSecurityPageState extends State<WalletSecurityPage> {
  bool biometric = false;
  bool notification = true;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Wallet security')),
    body: ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(
                  Icons.pin_outlined,
                  color: AppColors.primary,
                ),
                title: const Text('Wallet PIN'),
                subtitle: const Text('PIN diperlukan saat pembayaran'),
                trailing: const Icon(Icons.chevron_right),
              ),
              SwitchListTile(
                value: biometric,
                onChanged: (value) => setState(() => biometric = value),
                title: const Text('Biometric authentication'),
                subtitle: const Text('Mock toggle untuk demo'),
                secondary: const Icon(
                  Icons.fingerprint,
                  color: AppColors.primary,
                ),
              ),
              SwitchListTile(
                value: notification,
                onChanged: (value) => setState(() => notification = value),
                title: const Text('Payment notifications'),
                secondary: const Icon(
                  Icons.notifications_none,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
