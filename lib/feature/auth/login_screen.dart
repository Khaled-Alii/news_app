import 'package:flutter/material.dart';
import 'package:news_app/core/widgets/custom_elevated_button_widget.dart';
import 'package:news_app/core/widgets/custom_text_field_widget.dart';
import 'package:news_app/feature/auth/login_controller.dart';
import 'package:news_app/feature/auth/register_screen.dart';
import 'package:news_app/feature/home/home_controller.dart';
import 'package:news_app/feature/home/home_screen.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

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
                      hintText: 'email here',
                      title: 'Email',
                    ),
                    Selector<LoginController, bool>(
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
                            onPressed: () =>
                                controller.navigateToRegisterPage(context),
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
        );
      },
    );
  }
}
