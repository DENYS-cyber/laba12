import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'config.dart';
import 'register_screen.dart';
import 'reset_password_screen.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final email = TextEditingController();
  final pass = TextEditingController();

  final dio = Dio();

  Future<void> _sendLoginRequest() async {
    final prettyJson = '''
{
  "email": "${email.text}",
  "password": "${pass.text}"
}
''';

    await dio.post(
      '${requestCatcherUrl}login',
      data: prettyJson,
      options: Options(contentType: "text/plain"),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Login request sent!")),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(24, bottomInset > 0 ? 20 : 80, 24, 24),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: EdgeInsets.only(bottom: bottomInset / 3),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    height: bottomInset > 0 ? 80 : 150,
                    child: Image.asset("assets/flutter_logo.png"),
                  ),

                  const SizedBox(height: 10),

                  // EMAIL
                  TextFormField(
                    controller: email,
                    decoration: const InputDecoration(
                      labelText: "Email:",
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) {
                      if (v == null || v.isEmpty) return "Email is required";
                      if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(v)) {
                        return "Invalid email";
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 20),

                  // PASSWORD
                  TextFormField(
                    controller: pass,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: "Password:",
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) {
                      if (v == null || v.isEmpty) return "Password required";
                      if (v.length < 7) return "Min 7 characters";
                      return null;
                    },
                  ),

                  const SizedBox(height: 25),

                  // SIGN UP (white button)
                  OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => RegisterScreen()),
                      );
                    },
                    child: const Text("Sign up"),
                  ),

                  const SizedBox(height: 15),

                  // LOGIN + RESET PASSWORD row
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () async {
                            if (_formKey.currentState!.validate()) {
                              await _sendLoginRequest();
                            }
                          },
                          child: const Text("Login"),
                        ),
                      ),

                      const SizedBox(width: 16),

                      Expanded(
                        child: TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => ResetPasswordScreen()),
                            );
                          },
                          child: const Text(
                            "Reset password",
                            style: TextStyle(color: Colors.blue),
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
