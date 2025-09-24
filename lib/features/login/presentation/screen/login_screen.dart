import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical/core/theme/text_styles.dart';
import 'package:medical/core/utils/constants/routes.dart';
import 'package:medical/core/utils/constants/spacing.dart';
import 'package:medical/core/utils/cubit/home_cubit.dart';
import 'package:medical/core/utils/cubit/home_state.dart';
import 'package:medical/core/utils/extensions/context_extension.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeStates>(
      buildWhen: (previous, current) =>
          current is HomeLoginLoadingState ||
          current is HomeLoginSuccessState ||
          current is HomeLoginErrorState,
      listener: (context, state) {
        if (state is HomeLoginSuccessState) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Login successful'),
              backgroundColor: Colors.green,
            ),
          );
          context.pushReplacement<Widget>(Routes.homeRoute);
        }
        if (state is HomeLoginErrorState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: SafeArea(
            child: Form(
              key: homeCubit.loginFormKey,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Login', style: TextStylesManager.bold24),
                    verticalSpace24,
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        children: [
                          TextFormField(
                            controller: homeCubit.loginEmailController,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'Email is required';
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              hintText: 'Email',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                          verticalSpace12,
                          TextFormField(
                            controller: homeCubit.loginPasswordController,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'Password is required';
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              hintText: 'Password',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                          verticalSpace12,
                          Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: Row(
                              children: [
                                Text(
                                  'Don\'t have an account?',
                                  style: TextStylesManager.regular14,
                                ),
                                TextButton(
                                  onPressed: () {
                                    context.push<Widget>(Routes.signupRoute);
                                  },
                                  style: TextButton.styleFrom(
                                    padding: EdgeInsets.zero,
                                  ),
                                  child: Text(
                                    'Sign Up',
                                    style: TextStylesManager.regular14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              if (homeCubit.loginFormKey.currentState!
                                  .validate()) {
                                homeCubit.login();
                              }
                            },
                            child: Text(
                              'Login',
                              style: TextStylesManager.bold24,
                            ),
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
