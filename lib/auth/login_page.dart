import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsblog_admin/auth/bloc/admin_auth_bloc.dart';
import 'package:newsblog_admin/utils/constants.dart';
import 'package:newsblog_admin/utils/error_snackbar.dart';
import 'package:newsblog_admin/utils/login_textfield.dart';
import 'package:newsblog_admin/utils/success_snackbar.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    final formKey = GlobalKey<FormState>();
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocConsumer<AdminAuthBloc, AdminAuthState>(
        listener: (context, state) {
          if (state is AdminAuthSuccess) {
            showSuccessSnackBar(context, state.message);
            Navigator.pushReplacementNamed(context, "/home");
          } else if (state is AdminAuthError) {
            showErrorSnackBar(context, state.error);
          }
        },
        builder: (context, state) {
          if (state is AdminAuthLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          return Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 30),
                    const Text(
                      'LogIn!',
                      style: TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Serif',
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      'Email',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 8),
                    buildTextField(
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Email is required';
                        }
                        final allowedCharsRegex = RegExp(r'^[a-z0-9.@]+$');
                        if (!allowedCharsRegex.hasMatch(value)) {
                          return 'Only lowercase letters, numbers, "." and "@" are allowed';
                        }
                        if (!value.endsWith('@gmail.com')) {
                          return 'Email must end with @gmail.com';
                        }

                        return null;
                      },
                      hint: 'Enter email',
                      controller: emailController,
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      'Password',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 8),
                    buildTextField(
                      validator: (value) {
                        if (value == null) {
                          return 'Password is empty pleas enter your password';
                        }
                        if (value.length < 6) {
                          return 'password must be atleast 6 characters';
                        }
                        return null;
                      },
                      hint: 'Enter password',
                      controller: passwordController,
                      isObscure: true,
                    ),

                    height30,

                    SizedBox(
                      width: double.infinity,
                      height: 60,
                      child: ElevatedButton(
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            context.read<AdminAuthBloc>().add(
                              AdminLoginEvent(
                                email: emailController.text,
                                password: passwordController.text,
                              ),
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: const Text(
                          'Log in',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    height20,
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
