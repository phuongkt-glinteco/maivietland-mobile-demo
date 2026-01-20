import 'package:flutter/material.dart';
import '../ui/styles/input_decoration.dart';
import 'otp_screen.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  void _submit() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Form submitted!")));

      print("Name: ${usernameController.text}");
      print("Email: ${passwordController.text}");
    }
  }
  // TODO: validate credentials / API callxw
  // Navigator.push(
  //   context,
  //   MaterialPageRoute(
  //     builder: (_) => OtpScreen(username: _usernameController.text),
  //   ),
  // );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Đăng nhập',
                textAlign: TextAlign.left,
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.w500),
              ),
              SizedBox(height: 8),
              Text(
                'Vui lòng nhập thông tin tài khoản để tiếp tục.',
                textAlign: TextAlign.left,
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
              ),

              SizedBox(height: 40),
              CustomInputDecoration(
                label: "Tên đăng nhập",
                placeholder: "Nhập tên đăng nhập",
                controller: usernameController,
                prefixIcon: Icons.person_outline,
                isRequired: true,
                validator: (value) => value == null || value.isEmpty
                    ? 'Nhập tên đăng nhập'
                    : null,
              ),

              const SizedBox(height: 16),

              CustomInputDecoration(
                label: "Mật khẩu",
                placeholder: "Nhập mật khẩu",
                controller: passwordController,
                prefixIcon: Icons.lock_outline,
                isRequired: true,
                isPassword: true,
                validator: (value) =>
                    value == null || value.isEmpty ? 'Nhập mật khẩu' : null,
              ),

              const SizedBox(height: 32),

              ElevatedButton(
                onPressed: _submit,
                child: const Text('Đăng nhập'),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Main button
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFB71C1C),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Đăng nhập',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Forgot password
              TextButton(
                onPressed: () {},
                child: const Text(
                  'Quên mật khẩu?',
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
