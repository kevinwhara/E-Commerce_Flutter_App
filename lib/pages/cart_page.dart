import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/currency.dart';
import '../services/shop_state.dart';
import '../widgets/app_image.dart';
import 'spherepay_page.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});
  @override
  Widget build(BuildContext context) {
    final state = ShopState.instance;
    return AnimatedBuilder(
      animation: state,
      builder: (context, _) => Scaffold(
        appBar: AppBar(
          title: const Text('Keranjang'),
          actions: [
            if (state.cart.isNotEmpty)
              IconButton(
                onPressed: state.clearCart,
                icon: const Icon(Icons.delete_sweep_outlined),
              ),
          ],
        ),
        body: state.cart.isEmpty
            ? const _EmptyCart()
            : ListView(
                padding: const EdgeInsets.all(AppSpacing.md),
                children: [
                  Text(
                    '${state.cartCount} item dipilih',
                    style: const TextStyle(color: AppColors.muted),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  ...state.cart.map((item) => _CartItem(item: item)),
                  const SizedBox(height: AppSpacing.md),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Column(
                        children: [
                          _SummaryRow(label: 'Subtotal', value: state.subtotal),
                          _SummaryRow(label: 'Ongkir', value: state.shipping),
                          const Divider(height: 24),
                          _SummaryRow(
                            label: 'Total',
                            value: state.total,
                            strong: true,
                          ),
                          const SizedBox(height: AppSpacing.md),
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton(
                              onPressed: () => _checkout(context),
                              child: const Text('Lanjut checkout'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  void _checkout(BuildContext context) {
    String method = 'SpherePay';
    final pageContext = context;
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) => StatefulBuilder(
        builder: (sheetContext, setSheetState) => Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Pilih pembayaran',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              RadioListTile<String>(
                value: 'SpherePay',
                groupValue: method,
                onChanged: (value) => setSheetState(() => method = value!),
                title: const Text('SpherePay'),
                subtitle: Text(
                  'Saldo ${rupiah(ShopState.instance.walletBalance)}',
                ),
              ),
              RadioListTile<String>(
                value: 'QRIS',
                groupValue: method,
                onChanged: (value) => setSheetState(() => method = value!),
                title: const Text('QRIS'),
                subtitle: const Text('Pembayaran mock untuk demo'),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    final state = ShopState.instance;
                    if (method == 'SpherePay' &&
                        !state.payWithWallet(state.total, 'Order SP Shop')) {
                      Navigator.pop(sheetContext);
                      showDialog<void>(
                        context: pageContext,
                        barrierDismissible: true,
                        builder: (dialogContext) => AlertDialog(
                          title: const Text('Saldo SpherePay tidak cukup'),
                          content: const Text(
                            'Tambahkan saldo terlebih dahulu untuk melanjutkan pembayaran.',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(dialogContext),
                              child: const Text('Tutup'),
                            ),
                            FilledButton(
                              onPressed: () {
                                Navigator.pop(dialogContext);
                                Navigator.push(
                                  pageContext,
                                  MaterialPageRoute(
                                    builder: (_) => const TopUpPage(),
                                  ),
                                );
                              },
                              child: const Text('Top Up'),
                            ),
                          ],
                        ),
                      );
                      return;
                    }
                    state.clearCart();
                    Navigator.pop(sheetContext);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Pesanan berhasil dibuat')),
                    );
                  },
                  child: const Text('Bayar dan buat pesanan'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CartItem extends StatelessWidget {
  const _CartItem({required this.item});
  final dynamic item;
  @override
  Widget build(BuildContext context) {
    final state = ShopState.instance;
    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.sm),
        child: Row(
          children: [
            Checkbox(
              value: item.selected,
              onChanged: (_) => state.toggleSelected(item),
            ),
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.md),
              child: SizedBox(
                width: 72,
                height: 72,
                child: AppNetworkImage(url: item.product.imageUrl),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    rupiah(item.product.price),
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () =>
                            state.updateQuantity(item, item.quantity - 1),
                        icon: const Icon(Icons.remove_circle_outline),
                        visualDensity: VisualDensity.compact,
                      ),
                      Text('${item.quantity}'),
                      IconButton(
                        onPressed: () =>
                            state.updateQuantity(item, item.quantity + 1),
                        icon: const Icon(Icons.add_circle_outline),
                        visualDensity: VisualDensity.compact,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () => state.remove(item),
              icon: const Icon(Icons.delete_outline, color: AppColors.error),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.strong = false,
  });
  final String label;
  final double value;
  final bool strong;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: strong ? FontWeight.w800 : FontWeight.normal,
          ),
        ),
        const Spacer(),
        Text(
          rupiah(value),
          style: TextStyle(
            fontWeight: strong ? FontWeight.w900 : FontWeight.w600,
            color: strong ? AppColors.primary : AppColors.text,
            fontSize: strong ? 20 : 14,
          ),
        ),
      ],
    ),
  );
}

class _EmptyCart extends StatelessWidget {
  const _EmptyCart();
  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.shopping_bag_outlined,
            size: 72,
            color: AppColors.primary.withValues(alpha: .5),
          ),
          const SizedBox(height: 16),
          const Text(
            'Keranjang masih kosong',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          const Text(
            'Tambahkan produk favoritmu dari halaman Home.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.muted),
          ),
        ],
      ),
    ),
  );
}
