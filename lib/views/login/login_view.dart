import 'package:dsw54395/utils/app_colors.dart';
import 'package:dsw54395/utils/app_images.dart';
import 'package:dsw54395/utils/app_texts.dart';
import 'package:dsw54395/utils/app_texts.dart';
import 'package:dsw54395/views/register/register_view.dart';
import 'package:flutter/material.dart';
import 'package:dsw54395/views/widgets/basic_text_form_field.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  bool boolValue = false;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                SizedBox(height: 62),
                Image.asset(AppImages.logo),
                SizedBox(height: 21),
                _signInText(),
                SizedBox(height: 46),
                BasicTextFormField(initialValue: ''), // Email
                SizedBox(height: 40),
                BasicTextFormField(
                  initialValue: '',
                  //obscureText: true,
                ), // Password
                ElevatedButton(
                  child: const Text('Open route'),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (context) => const RegisterView(),
                      ),
                    );
                  },
                ),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      boolValue = !boolValue;
                    });
                  },
                  child: Text(AppTexts.signUp, style: TextStyle(fontSize: 30)),
                ),
                Text(boolValue.toString(), style: TextStyle(fontSize: 20)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _signInText() {
    return Align(
      alignment: Alignment.topLeft,
      child: Text(
        AppTexts.signIn,
        style: TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.w700,
          color: AppColors.purple,
        ),
      ),
    );
  }
}
