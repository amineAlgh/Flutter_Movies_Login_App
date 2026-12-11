import 'package:flutter/material.dart';

import '../models/user.dart';

class LoginPage extends StatefulWidget {
  final void Function(User) onLogin;

  const LoginPage({super.key, required this.onLogin});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isObscure = true;
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          ListTile(
            leading: Icon(Icons.person),

            title: TextFormField(
              controller: nameController,
              decoration: InputDecoration(hintText: 'Nom d utilisateur'),
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Nom obligatoire';
                }

                if (value.length < 2) {
                  return 'Minimum 2 caractères';
                }

                return null;
              },
            ),
          ),

          ListTile(
            leading: Icon(Icons.email),
            title: TextFormField(
              controller: emailController,
              decoration: InputDecoration(
                hintText: 'EMAIL',
                labelText: 'EMAIL',
              ),

              autovalidateMode: AutovalidateMode.onUserInteraction,

              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Email obligatoire';
                }

                RegExp regex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
                if (!regex.hasMatch(value)) {
                  return 'Email non valide';
                }
                return null;
              },
            ),
          ),
          ListTile(
            leading: Icon(Icons.lock),
            trailing: IconButton(
              onPressed: () {
                setState(() {
                  isObscure = !isObscure;
                });
              },
              icon: Icon(isObscure ? Icons.visibility : Icons.visibility_off),
            ),

            title: TextFormField(
              controller: passwordController,
              obscureText: isObscure,
              decoration: InputDecoration(
                hintText: 'Mot de passe',
                labelText: 'Mot de passe',
              ),
              autovalidateMode: AutovalidateMode.onUserInteraction,

              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Mot de passe obligatoire';
                } else if (value.length < 6) {
                  return 'Minimum 6 caractères';
                } else {
                  return null;
                }
              },
            ),
          ),

          ElevatedButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                widget.onLogin(
                  User(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    name: nameController.text,
                    email: emailController.text,
                    password: passwordController.text,
                    createdAt: DateTime.now(),
                  ),
                );
                debugPrint('Validation réussie');
                Navigator.pop(context);
              } else {
                debugPrint('Validation échouée');
              }
            },
            child: Text('Se connecter'),
          ),
        ],
      ),
    );
  }
}
