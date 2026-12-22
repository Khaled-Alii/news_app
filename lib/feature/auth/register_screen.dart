import 'package:flutter/material.dart';
import 'package:news_app/core/widgets/custom_elevated_button_widget.dart';
import 'package:news_app/core/widgets/custom_text_field_widget.dart';
import 'package:news_app/feature/auth/register_controller.dart';
import 'package:provider/provider.dart';

import 'login_screen.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (BuildContext context) => RegisterController(),
      builder: (context, _) {
        final controller = context.read<RegisterController>();
        return Scaffold(
          body: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/background.png'),
                fit: BoxFit.fill,
              ),
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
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
                      controller: controller.emailController,
                      hintText: 'Email here',
                      title: 'Email',
                    ),
                    Selector<RegisterController, bool>(
                      builder: (BuildContext context, value, Widget? child) {
                        return CustomTextFieldWidget(
                          controller: controller.passwordController,
                          hintText: 'password here',
                          title: 'Password',
                          obscure: value,
                        );
                      },
                      selector: (BuildContext p1, controller) =>
                          controller.hidePassword,
                    ),
                    Selector<RegisterController, bool>(
                      builder: (BuildContext context, value, Widget? child) {
                        return CustomTextFieldWidget(
                          controller: controller.confirmPasswordController,
                          hintText: 'password here',
                          title: 'Password',
                          obscure: value,
                        );
                      },
                      selector: (BuildContext p1, controller) =>
                          controller.hideConfirmPassword,
                    ),
                    SizedBox(height: 4),
                    CustomElevatedButtonWidget(
                      labelText: 'Sign In',
                      onPressed: () {},
                    ),
                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Don’t have an account ?'),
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
        );
      },
    );
  }
}
