import 'package:chatbox/auth/view_model/auth_states.dart';
import 'package:chatbox/auth/view_model/auth_view_model.dart';
import 'package:chatbox/auth/widgets/custom_elevated_button.dart';
import 'package:chatbox/auth/widgets/custom_textfeild.dart';
import 'package:chatbox/home/view/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class LoginScreen extends StatefulWidget {
  static const String routeName = '/login';

  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isPasswordVisible = false;
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onTap: FocusScope.of(context).unfocus,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: SingleChildScrollView(
              child: Form(
                key: formKey,

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,

                  children: [
                    Gap(100),
                    const Text(
                      "Login to Chatbox",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                    Gap(18),
                    Center(
                      child: const Text(
                        "Welcome back!",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Color(0xff797C7B),
                        ),
                      ),
                    ),
                    Center(
                      child: const Text(
                        "Sign in by your social account or Email to continue login",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Color(0xff797C7B),
                        ),
                      ),
                    ),

                    Gap(50),

                    CustomTextFormField(
                      label: "Email",
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Email cannot be empty";
                        }
                        if (!value.contains("@")) {
                          return "Enter a valid email";
                        }
                        return null;
                      },
                    ),

                    Gap(25),
                    CustomTextFormField(
                      label: "Password",
                      controller: passwordController,
                      isPassword: true,
                      obscureText: !isPasswordVisible,
                      onTogglePassword: () {
                        setState(() {
                          isPasswordVisible = !isPasswordVisible;
                        });
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Password cannot be empty";
                        }
                        if (value.length < 6) {
                          return "Password must be at least 6 characters";
                        }
                        return null;
                      },
                    ),
                    Gap(50),
                    BlocListener<AuthViewModel, AuthStates>(
                      listener: (_, state) {
                        if (state is LoginLoadingState) {
                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            builder:
                                (_) =>
                                    Center(child: CircularProgressIndicator()),
                          );
                        } else if (state is LoginSuccess) {
                          Navigator.pop(context);
                          Navigator.of(
                            context,
                          ).pushReplacementNamed(HomeScreen.routeName);
                        } else if (state is LoginError) {
                          Navigator.pop(context);

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(state.message),
                              backgroundColor: Colors.red,
                              behavior: SnackBarBehavior.floating,
                              duration: Duration(seconds: 2),
                            ),
                          );
                        }
                      },
                      child: CustomElevatedButton(
                        onPressed: login,
                        child: Text(
                          "Login",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),

                    Gap(25),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Don’t have an account? ",
                          style: TextStyle(color: Colors.grey),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, '/register');
                          },
                          child: const Text(
                            "Register",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void login() {
    if (formKey.currentState?.validate() == true) {
      BlocProvider.of<AuthViewModel>(
        context,
      ).login(email: emailController.text, password: passwordController.text);
    }
  }
}
