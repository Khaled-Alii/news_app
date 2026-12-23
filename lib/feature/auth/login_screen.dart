import 'package:flutter/material.dart';
import 'package:news_app/core/utils/validators.dart';
import 'package:news_app/core/widgets/custom_elevated_button_widget.dart';
import 'package:news_app/core/widgets/custom_text_field_widget.dart';
import 'package:news_app/feature/auth/login_controller.dart';
import 'package:news_app/feature/auth/register_screen.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final GlobalKey<FormState> _key = GlobalKey();
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (BuildContext context) => LoginController(),
      builder: (context, widget) {
        final controller = context.read<LoginController>();
        return Scaffold(
          body: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/background.png'),
                fit: BoxFit.cover,
              ),
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: SingleChildScrollView(
                  child: Form(
                    key: _key,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 16,
                      children: [
                        Image.asset(
                          'assets/images/Vector.png',
                          height: 74,
                          width: 263,
                        ),
                        SizedBox(height: 8),
                        Align(
                          alignment: Alignment.bottomLeft,
                          child: Text('Welcome to Newts'),
                        ),
                        CustomTextFieldWidget(
                          controller: emailController,
                          hintText: 'email here',
                          title: 'Email',
                          validate: Validators.validateEmail,
                        ),
                        CustomTextFieldWidget(
                          controller: passwordController,
                          hintText: 'password here',
                          title: 'Password',
                          obscure: true,
                          validate: Validators.validatePassword,
                        ),
                        SizedBox(height: 4),
                        CustomElevatedButtonWidget(
                          labelText: 'Sign In',
                          onPressed: () {
                            if (_key.currentState?.validate() ?? false) {}
                          },
                        ),
                        Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('Don’t have an account ?'),
                              SizedBox(width: 8),
                              TextButton(
                                onPressed: () => Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (BuildContext context) =>
                                        RegisterScreen(),
                                  ),
                                ),
                                child: Text('Sign Up'),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
