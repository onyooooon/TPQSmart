import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../common/app_colors.dart';
import '../common/app_text_style.dart';
import '../provider/auth_provider.dart';
import '../widgets/form_input.dart';
import '../widgets/primary_button.dart';
import '../widgets/forgot_password_dialog.dart';
import 'guru/dashboard_guru_page.dart';
import 'wali/dashboard_wali_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  String? localErrorMessage;
  bool isLoading = false;

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // ===== HEADER =====
            Container(
              height: 260,
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.topRight,
                  colors: [AppColors.secondary, AppColors.primary],
                ),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(
                    'assets/images/Group_8037 (1).png',
                    width: 200,
                    opacity: const AlwaysStoppedAnimation(0.45),
                  ),
                  Image.asset(
                    'assets/images/TPQSmart-removebg-preview 2.png',
                    width: 400,
                  ),
                ],
              ),
            ),
            // ===== CONTENT =====
            Expanded(
              child: Container(
                width: double.infinity,
                transform: Matrix4.translationValues(0, -32, 0),
                padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                ),
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Assalamu\'alaikum',
                        style: AppTextStyle.title,
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Silahkan masuk ke akun anda',
                        style: AppTextStyle.subtitle,
                      ),
                      const SizedBox(height: 24),
                      FormInput(
                        label: 'Nama Akun',
                        controller: usernameController,
                      ),
                      const SizedBox(height: 16),
                      FormInput(
                        label: 'Kata Sandi',
                        controller: passwordController,
                        obscure: true,
                      ),
                      // Error Message
                      if (localErrorMessage != null ||
                          auth.errorMessage != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          localErrorMessage ?? auth.errorMessage!,
                          style: AppTextStyle.error,
                        ),
                      ],
                      const SizedBox(height: 24),
                      // BUTTON LOGIN
                      isLoading
                          ? const Center(
                              child: CircularProgressIndicator(
                                color: AppColors.primary,
                              ),
                            )
                          : PrimaryButton(
                              text: 'SIGN IN',
                              onPressed: () async {
                                await _handleLogin(auth);
                              },
                            ),
                      const SizedBox(height: 16),
                      Center(
                        child: TextButton(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (_) => const ForgotPasswordDialog(),
                            );
                          },
                          child: const Text(
                            'Lupa kata sandi?',
                            style: TextStyle(color: AppColors.primary),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleLogin(AuthProvider auth) async {
    // Clear previous errors
    setState(() {
      localErrorMessage = null;
      isLoading = true;
    });
    auth.clearError();

    final username = usernameController.text.trim();
    final password = passwordController.text.trim();

    // VALIDASI
    if (username.isEmpty && password.isEmpty) {
      setState(() {
        localErrorMessage = 'Nama akun dan kata sandi wajib diisi';
        isLoading = false;
      });
      return;
    }

    if (username.isEmpty) {
      setState(() {
        localErrorMessage = 'Nama akun wajib diisi';
        isLoading = false;
      });
      return;
    }

    if (password.isEmpty) {
      setState(() {
        localErrorMessage = 'Kata sandi wajib diisi';
        isLoading = false;
      });
      return;
    }

    // ===== LOGIN KE BACKEND =====
    final success = await auth.login(username, password);

    setState(() {
      isLoading = false;
    });

    if (!success) {
      // Error message sudah ada di auth.errorMessage
      return;
    }

    // ===== ROUTING BERDASARKAN ROLE =====
    if (!mounted) return;

    if (auth.role == 'guru') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const DashboardGuruPage()),
      );
    } else if (auth.role == 'ortu') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const DashboardWaliPage()),
      );
    } else {
      // Role tidak dikenal
      setState(() {
        localErrorMessage = 'Role tidak valid: ${auth.role}';
      });
    }
  }
}
