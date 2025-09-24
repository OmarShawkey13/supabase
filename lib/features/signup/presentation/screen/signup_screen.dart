import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical/core/theme/text_styles.dart';
import 'package:medical/core/utils/constants/spacing.dart';
import 'package:medical/core/utils/cubit/home_cubit.dart';
import 'package:medical/core/utils/cubit/home_state.dart';
import 'package:medical/core/utils/extensions/context_extension.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeStates>(
      buildWhen: (previous, current) =>
          current is HomeSignupLoadingState ||
          current is HomeSignupSuccessState ||
          current is HomeSignupErrorState,
      listener: (context, state) {
        if (state is HomeSignupSuccessState) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Signup successful'),
              backgroundColor: Colors.green,
            ),
          );
          context.pop;
        }
        if (state is HomeSignupErrorState) {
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
              key: homeCubit.signUpFormKey,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Sign Up', style: TextStylesManager.bold24),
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
                            controller: homeCubit.signUpNameController,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'Name is required';
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              hintText: 'Name',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                          verticalSpace12,
                          TextFormField(
                            controller: homeCubit.signUpEmailController,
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
                            controller: homeCubit.signUpPasswordController,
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
                          ElevatedButton(
                            onPressed: () {
                              if (homeCubit.signUpFormKey.currentState!
                                  .validate()) {
                                homeCubit.signup();
                              }
                            },
                            child: Text(
                              'Sign Up',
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
