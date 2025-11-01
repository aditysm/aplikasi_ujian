import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/login_controller.dart';

final controller = Get.put(LoginController());

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFF13082A),
      body: Stack(
        children: [
          Opacity(
            opacity: 0.02,
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/login.jpg'),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    Colors.black.withOpacity(0.5),
                    BlendMode.darken,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: -200,
            right: -200,
            child: Container(
              width: 500,
              height: 500,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
              ),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF372A84).withOpacity(0.25),
                      blurRadius: 400,
                      spreadRadius: 250,
                    ),
                  ],
                ),
              ),
            ),
          ),

          Positioned(
            bottom: -250,
            left: -200,
            child: Container(
              width: 550,
              height: 550,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
              ),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF372A84).withOpacity(0.25),
                      blurRadius: 420,
                      spreadRadius: 280,
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Bintang kecil
          ...List.generate(35, (index) {
            final random = index * 97;
            final top = (random % 600).toDouble();
            final left = (random % 400).toDouble();
            return Positioned(
              top: top,
              left: left,
              child: Container(
                width: 3,
                height: 3,
                decoration: BoxDecoration(
                  color: Color(0xFF7879F1).withOpacity(0.4),
                  shape: BoxShape.circle,
                ),
              ),
            );
          }),
          ...List.generate(12, (index) {
            final random = index * 97;
            final right = (random % 600).toDouble();
            final bottom = (random % 400).toDouble();
            return Positioned(
              right: right,
              bottom: bottom,
              child: Container(
                width: 3,
                height: 3,
                decoration: BoxDecoration(
                  color: Color(0xFF7879F1).withOpacity(0.4),
                  shape: BoxShape.circle,
                ),
              ),
            );
          }),

          // Form login
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Container(
                  padding: const EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E1E2F).withOpacity(0.9),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.25),
                        blurRadius: 30,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Logo
                      CircleAvatar(
                        radius: 40,
                        backgroundColor:
                            theme.colorScheme.primary.withOpacity(0.1),
                        child: Image.asset("assets/logo/logo-cbt.png"),
                      ),
                      const SizedBox(height: 24),

                      // Title
                      Text(
                        'Selamat Datang di Examly',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Silakan masuk ke akun Anda!',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: Colors.white70,
                        ),
                      ),
                      const SizedBox(height: 32),

                      // Email
                      Obx(
                        () => TextField(
                          focusNode: controller.emailF,
                          controller: controller.emailC,
                          style: const TextStyle(color: Colors.white),
                          decoration: _inputDecoration(
                            label: "Email/NIS",
                            icon: Icons.email_outlined,
                            errorText: controller.emailError.value,
                          ),
                          onSubmitted: (_) => controller.login(),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Password
                      Obx(
                        () => TextField(
                          controller: controller.passwordC,
                          focusNode: controller.passwordF,
                          obscureText: !controller.showPassword.value,
                          style: const TextStyle(color: Colors.white),
                          decoration: _inputDecoration(
                            label: "Password",
                            icon: Icons.lock_outline,
                            errorText: controller.passwordError.value,
                          ).copyWith(
                            suffixIcon: IconButton(
                              icon: Icon(
                                controller.showPassword.value
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                                color: Colors.white70,
                              ),
                              onPressed: controller.togglePasswordVisibility,
                            ),
                          ),
                          onSubmitted: (_) => controller.login(),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Forgot password
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: controller.forgotPassword,
                          child: const Text(
                            'Lupa Password?',
                            style: TextStyle(
                              color: Colors.white70,
                              decoration: TextDecoration.underline,
                              decorationColor: Colors.white54,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Error global
                      Obx(() => controller.allError.isEmpty
                          ? const SizedBox.shrink()
                          : Text(
                              controller.allError.value,
                              style: const TextStyle(color: Colors.redAccent),
                            )),

                      const SizedBox(height: 20),

                      // Tombol login
                      Obx(
                        () => SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            icon: controller.isLoading.value
                                ? const SizedBox.shrink()
                                : const Icon(Icons.login, color: Colors.white),
                            label: controller.isLoading.value
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : const Text('Login',
                                    style: TextStyle(color: Colors.white)),
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              backgroundColor: theme.colorScheme.primary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: controller.isLoading.value
                                ? null
                                : controller.login,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String label,
    required IconData icon,
    String? errorText,
  }) {
    return InputDecoration(
      labelText: label,
      errorText: errorText?.isEmpty ?? true ? null : errorText,
      labelStyle: const TextStyle(color: Colors.white70),
      prefixIcon: Icon(icon, color: Colors.white70),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.white24),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.white70),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red),
      ),
      filled: true,
      fillColor: Colors.white.withOpacity(0.05),
    );
  }
}

class WavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF302B63), Color(0xFF24243E)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final path = Path();
    path.lineTo(0, size.height * 0.7);

    path.quadraticBezierTo(
      size.width * 0.25,
      size.height,
      size.width * 0.5,
      size.height * 0.7,
    );
    path.quadraticBezierTo(
      size.width * 0.75,
      size.height * 0.4,
      size.width,
      size.height * 0.7,
    );
    path.lineTo(size.width, 0);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
