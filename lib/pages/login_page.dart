import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool obscurePassword = true;
  bool isLoading = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.verySoftRed,
    body: SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: constraints.maxHeight - AppSpacing.lg,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 460),
                child: _buildLoginCard(context),
              ),
            ),
          ),
        ),
      ),
    ),
  );

  Widget _buildLoginCard(BuildContext context) => Card(
    color: AppColors.background,
    child: Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 14,
                ),
                // decoration: BoxDecoration(
                //   color: AppColors.primarySoft,
                //   borderRadius: BorderRadius.circular(AppRadius.lg),
                // ),
                child: const Image(
                  image: AssetImage(
                    'assets/images/Logo/SphereRedLogo.png',
                  ),
                  width: 190,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            const Text(
              'Selamat datang kembali',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w900,
                color: AppColors.text,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            const Text(
              'Masuk untuk melanjutkan belanja di SP Shop.',
              style: TextStyle(color: AppColors.muted, height: 1.4),
            ),
            const SizedBox(height: AppSpacing.lg),
            _buildEmailField(),
            const SizedBox(height: AppSpacing.md),
            _buildPasswordField(),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: _showForgotPassword,
                child: const Text('Lupa password?'),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: isLoading ? null : _login,
                child: isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text('Login'),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Row(
              children: [
                const Expanded(child: Divider()),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                  ),
                  child: Text(
                    'atau',
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: AppColors.muted),
                  ),
                ),
                const Expanded(child: Divider()),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _showSignup,
                icon: const Icon(Icons.person_add_alt_1_outlined),
                label: const Text('Buat akun baru'),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            const Center(
              child: Text(
                'Powered by Sphere.dev',
                style: TextStyle(color: AppColors.muted, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Widget _buildEmailField() => TextFormField(
    controller: emailController,
    keyboardType: TextInputType.emailAddress,
    textInputAction: TextInputAction.next,
    decoration: const InputDecoration(
      labelText: 'Email',
      hintText: 'nama@email.com',
      prefixIcon: Icon(Icons.email_outlined),
    ),
    validator: (value) {
      if (value == null || value.trim().isEmpty) return 'Email wajib diisi';
      if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value.trim())) {
        return 'Format email tidak valid';
      }
      return null;
    },
  );

  Widget _buildPasswordField() => TextFormField(
    controller: passwordController,
    obscureText: obscurePassword,
    textInputAction: TextInputAction.done,
    onFieldSubmitted: (_) => _login(),
    decoration: InputDecoration(
      labelText: 'Password',
      hintText: 'Minimal 6 karakter',
      prefixIcon: const Icon(Icons.lock_outline),
      suffixIcon: IconButton(
        tooltip: obscurePassword
            ? 'Tampilkan password'
            : 'Sembunyikan password',
        onPressed: () => setState(() => obscurePassword = !obscurePassword),
        icon: Icon(
          obscurePassword
              ? Icons.visibility_outlined
              : Icons.visibility_off_outlined,
        ),
      ),
    ),
    validator: (value) => value == null || value.length < 6
        ? 'Password minimal 6 karakter'
        : null,
  );

  Future<void> _login() async {
    if (!formKey.currentState!.validate()) return;
    setState(() => isLoading = true);
    await Future<void>.delayed(const Duration(milliseconds: 350));
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const Homepage()),
    );
  }

  void _showForgotPassword() => showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('Reset password'),
      content: const Text(
        'Masukkan email terdaftar untuk menerima instruksi reset password.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext),
          child: const Text('Tutup'),
        ),
        FilledButton(
          onPressed: () {
            Navigator.pop(dialogContext);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Instruksi reset password dikirim (mock)'),
              ),
            );
          },
          child: const Text('Kirim'),
        ),
      ],
    ),
  );

  void _showSignup() => showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('Buat akun baru'),
      content: const Text(
        'Registrasi belum terhubung ke backend. Gunakan akun demo untuk masuk ke SP Shop.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext),
          child: const Text('Tutup'),
        ),
        FilledButton(
          onPressed: () {
            Navigator.pop(dialogContext);
            Navigator.pushReplacementNamed(context, '/');
          },
          child: const Text('Lanjut sebagai demo'),
        ),
      ],
    ),
  );
}
