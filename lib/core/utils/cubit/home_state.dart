import 'package:supabase_flutter/supabase_flutter.dart';

abstract class HomeStates {}

class HomeInitialState extends HomeStates {}

class HomeLoginLoadingState extends HomeStates {}

class HomeLoginSuccessState extends HomeStates {
  final User? user;

  HomeLoginSuccessState(this.user);
}

class HomeLoginErrorState extends HomeStates {
  final String message;

  HomeLoginErrorState(this.message);
}

class HomeSignupLoadingState extends HomeStates {}

class HomeSignupSuccessState extends HomeStates {
  final User? user;

  HomeSignupSuccessState(this.user);
}

class HomeSignupErrorState extends HomeStates {
  final String message;

  HomeSignupErrorState(this.message);
}

class HomeLanguageUpdatedState extends HomeStates {}