import 'package:flutter/material.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _loginCtrl = TextEditingController();

  @override
  void dispose() {
    _loginCtrl.dispose();
    super.dispose();
  }

  void _onReset() {
    if (_formKey.currentState?.validate() ?? false) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Відновлення пароля'),
          content: Text('Інструкція вислана на ${_loginCtrl.text} (демо).'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);
                Navigator.pop(context);
              },
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(title: const Text('Відновлення пароля')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: media.width < 500 ? media.width : 450),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 30),

                Center(
                  child: CircleAvatar(
                    radius: 42,
                    backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
                    child: Icon(Icons.lock_reset,
                        size: 52, color: Theme.of(context).primaryColor),
                  ),
                ),

                const SizedBox(height: 24),

                Text(
                  'Відновлення пароля',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).primaryColor,
                  ),
                ),

                const SizedBox(height: 30),

                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _loginCtrl,
                        decoration: const InputDecoration(
                            labelText: 'Логін або e-mail',
                            prefixIcon: Icon(Icons.email)),
                        validator: (v) => v == null || v.trim().isEmpty
                            ? 'Введіть логін або email'
                            : null,
                      ),
                      const SizedBox(height: 16),

                      ElevatedButton(
                        onPressed: _onReset,
                        child: const Text('Відновити пароль'),
                      ),

                      const SizedBox(height: 12),

                      OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Назад'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
