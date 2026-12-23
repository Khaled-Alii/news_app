import 'package:flutter/material.dart';
import 'package:news_app/core/utils/validators.dart';
import 'package:news_app/core/widgets/custom_elevated_button_widget.dart';
import 'package:news_app/core/widgets/custom_text_field_widget.dart';
import 'package:news_app/feature/auth/register_controller.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final GlobalKey<FormState> _key = GlobalKey();
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (BuildContext context) => RegisterController(),
      builder: (context, _) {
        return Scaffold(
          body: SafeArea(
            child: Container(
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
                            hintText: 'example@gamil.com',
                            title: 'Email',
                            validate: Validators.validateEmail,
                          ),
                          CustomTextFieldWidget(
                            controller: passwordController,
                            hintText: '*********',
                            title: 'Password',
                            obscure: true,
                            validate: Validators.validatePassword,
                          ),
                          CustomTextFieldWidget(
                            controller: confirmPasswordController,
                            hintText: '*********',
                            title: 'Confirm Password',
                            obscure: true,
                            validate: (value) => Validators.validateConfirmPassword(
                              value,
                              passwordController.text,
                            ),
                          ),
                          SizedBox(height: 4),
                          CustomElevatedButtonWidget(
                            labelText: 'Sign Up',
                            onPressed: () {
                              if (_key.currentState?.validate() ?? false) {

                              }
                            },
                          ),
                          Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text('Have an account ?'),
                                SizedBox(width: 8),
                                TextButton(
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                  },
                                  child: Text('Sign In'),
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
          ),
        );
      },
    );
  }
}
