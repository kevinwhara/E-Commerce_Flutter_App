String rupiah(num value) {
  final raw = value.toStringAsFixed(0);
  return 'Rp ${raw.replaceAllMapped(RegExp(r'(?=(\d{3})+$)'), (_) => '.')}';
}
