import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'config.dart';

class ResetPasswordScreen extends StatefulWidget {
  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final email = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  final dio = Dio();

  Future<void> _sendResetRequest() async {
    final prettyJson = '''
{
  "email": "${email.text}"
}
''';

    await dio.post(
      '${requestCatcherUrl}reset',
      data: prettyJson,
      options: Options(contentType: "text/plain"),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Reset request sent!")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Reset password")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: email,
                decoration: const InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(),
                ),
                validator: (v) {
                  if (v!.isEmpty) return "Email required";
                  if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(v)) {
                    return "Invalid email";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 25),

              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    await _sendResetRequest();
                  }
                },
                child: const Text("Send reset link"),
              ),

              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Back to login"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
