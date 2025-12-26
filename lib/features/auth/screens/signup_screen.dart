import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopery/features/auth/bloc/signup/signup_events.dart';
import 'package:shopery/features/auth/bloc/signup/signup_states.dart';
import 'package:shopery/features/auth/components/atoms/auth_input_field.dart';
import 'package:shopery/services/auth_service.dart';
import 'package:shopery/styles/app_button_styles.dart';
import 'package:shopery/features/auth/bloc/signup/signup_bloc.dart';
import '../../../components/atoms/app_button.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _passwordConfirmController =
      TextEditingController();

  bool _agreeToTerms = false;

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenHeight = mediaQuery.size.height;
    final screenWidth = mediaQuery.size.width;

    final verticalPadding = screenHeight * 0.02;
    final horizontalPadding = screenWidth * 0.06;

    return BlocProvider(
      create: (_) => SignUpBloc(AuthRepository()),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isTablet = constraints.maxWidth > 600;

              return Center(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: isTablet ? 450 : double.infinity,
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: horizontalPadding,
                        vertical: verticalPadding,
                      ),
                      child: BlocConsumer<SignUpBloc, SignUpState>(
                        listener: (context, state) {
                          if (state.isSuccess) {
                            _showSnackBar(
                              context,
                              "تم إنشاء الحساب بنجاح",
                              Colors.green,
                            );
                            Navigator.pushReplacementNamed(context, '/login');
                          } else if (state.errorMessage != null) {
                            _showSnackBar(
                              context,
                              state.errorMessage!,
                              Colors.red,
                            );
                          }
                        },
                        builder: (context, state) {
                          final bool isLoading = state.isLoading;

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(height: screenHeight * 0.05),

                              const Text(
                                "Create a New Account",
                                style: TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.black87,
                                ),
                              ),
                              SizedBox(height: screenHeight * 0.03),

                              AuthInputField(
                                label: "Full Name",
                                hint: "Enter your name",
                                controller: _nameController,
                              ),
                              SizedBox(height: screenHeight * 0.02),

                              AuthInputField(
                                label: "Email",
                                hint: "Enter your email",
                                controller: _emailController,
                              ),
                              SizedBox(height: screenHeight * 0.02),

                              AuthInputField(
                                label: "Password",
                                hint: "Enter your password",
                                controller: _passwordController,
                                isPassword: true,
                              ),
                              SizedBox(height: screenHeight * 0.02),

                              AuthInputField(
                                label: "Confirm Password",
                                hint: "Re-enter your password",
                                controller: _passwordConfirmController,
                                isPassword: true,
                              ),

                              SizedBox(height: screenHeight * 0.015),

                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Checkbox(
                                    value: _agreeToTerms,
                                    activeColor: Colors.green,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    onChanged: (value) {
                                      setState(() {
                                        _agreeToTerms = value ?? false;
                                      });
                                    },
                                  ),
                                  Expanded(
                                    child: Wrap(
                                      crossAxisAlignment:
                                          WrapCrossAlignment.center,
                                      children: [
                                        const Text(
                                          "Agree with ",
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: Colors.black87,
                                          ),
                                        ),
                                        GestureDetector(
                                          onTap: () {
                                            //  هنا فتح صفحة الشروط
                                            // Navigator.pushNamed(context, '/terms');
                                          },
                                          child: const Text(
                                            "Terms & Condition",
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: Colors.green,
                                              decoration:
                                                  TextDecoration.underline,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(height: screenHeight * 0.04),

                              AppButton(
                                text: "Sign Up",
                                onPressed: isLoading
                                    ? null
                                    : () {
                                        if (!_agreeToTerms) {
                                          _showSnackBar(
                                            context,
                                            "يجب الموافقة على الشروط والأحكام أولاً",
                                            Colors.red,
                                          );
                                          return;
                                        }

                                        context.read<SignUpBloc>().add(
                                          SignUpSubmitted(
                                            _nameController.text.trim(),
                                            _emailController.text.trim(),
                                            _passwordController.text.trim(),
                                            _passwordConfirmController.text
                                                .trim(),
                                          ),
                                        );
                                      },
                                type: AppButtonType.fill,
                                size: AppButtonSize.large,
                                state: isLoading
                                    ? AppButtonState.loading
                                    : AppButtonState.normal,
                              ),

                              SizedBox(height: screenHeight * 0.03),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Text(
                                    "Already have an account?",
                                    style: TextStyle(
                                      color: Colors.black54,
                                      fontSize: 14,
                                    ),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pushReplacementNamed(
                                        context,
                                        '/login',
                                      );
                                    },
                                    child: const Text(
                                      "Login",
                                      style: TextStyle(
                                        color: Colors.black87,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  void _showSnackBar(BuildContext context, String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}
