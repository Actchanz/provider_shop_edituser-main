import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_shop_edituser/providers/user_profile_provider.dart';


class EditUserScreen extends StatefulWidget {
  static const routeName = '/edit-user';
  const EditUserScreen({super.key});

  @override
  State<EditUserScreen> createState() => _EditUserScreenState();
}

class _EditUserScreenState extends State<EditUserScreen> {
  late final TextEditingController _controller;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    final currentName = context.read<UserProfileProvider>().username;
    _controller = TextEditingController(text: currentName);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save(UserProfileProvider provider) {
    if (_formKey.currentState?.validate() != true) return;

    final newName = _controller.text.trim();
    provider.changeUsername(newName);

    Navigator.of(context).pop(newName);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Username')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Consumer<UserProfileProvider>(
          builder: (context, userProvider, child) => Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _controller,
                  decoration: const InputDecoration(
                    labelText: 'Username',
                    border: OutlineInputBorder(),
                  ),
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => _save(userProvider),
                  validator: (value) {
                    if ((value ?? '').trim().isEmpty) {
                      return 'Please enter your username.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => _save(userProvider),
                    icon: const Icon(Icons.save),
                    label: const Text('SAVE'),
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