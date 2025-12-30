import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';

class LoginOfficerScreen extends StatefulWidget {
  const LoginOfficerScreen({super.key});

  @override
  State<LoginOfficerScreen> createState() => _LoginOfficerScreenState();
}

class _LoginOfficerScreenState extends State<LoginOfficerScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;
  bool _obscureText = true;

  void _login() async {
    setState(() => _isLoading = true);
    final success =
        await Provider.of<AuthProvider>(context, listen: false).login(
      _emailController.text,
      _passwordController.text,
    );
    setState(() => _isLoading = false);

    if (success) {
      if (mounted) {
        final role =
            Provider.of<AuthProvider>(context, listen: false).user?.role;
        if (role == 'officer') {
          Navigator.pushNamedAndRemoveUntil(context, '/home-officer', (route) => false);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
              content: Text('Akses ditolak. Bukan akun petugas.')));
        }
      }
    } else {
      if (mounted)
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('Login failed.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F8E9),
      appBar: AppBar(
        title: const Text('Login Petugas'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border:
                        Border.all(color: const Color(0xFF4CAF50), width: 2)),
                child: const Icon(Icons.admin_panel_settings_outlined,
                    size: 60, color: Color(0xFF4CAF50)),
              ),
              const SizedBox(height: 20),

              const Text(
                'Portal Petugas',
                style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2E7D32)),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),

              // Email
              const Text("ID Petugas / Email",
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: Color(0xFF2E7D32))),
              const SizedBox(height: 8),
              TextField(
                controller: _emailController,
                decoration: const InputDecoration(
                  hintText: 'petugas@jagalingkungan.id',
                  prefixIcon:
                      Icon(Icons.badge_outlined, color: Color(0xFF81C784)),
                ),
              ),
              const SizedBox(height: 20),

              // Password
              const Text("Password",
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: Color(0xFF2E7D32))),
              const SizedBox(height: 8),
              TextField(
                controller: _passwordController,
                obscureText: _obscureText,
                decoration: InputDecoration(
                  hintText: '********',
                  prefixIcon:
                      const Icon(Icons.lock_outline, color: Color(0xFF81C784)),
                  suffixIcon: IconButton(
                    icon: Icon(
                        _obscureText ? Icons.visibility_off : Icons.visibility,
                        color: Colors.grey),
                    onPressed: () =>
                        setState(() => _obscureText = !_obscureText),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                      onPressed: _login,
                      child: const Text('Masuk sebagai Petugas'),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
