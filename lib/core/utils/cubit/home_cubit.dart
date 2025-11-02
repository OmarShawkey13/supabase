import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical/core/utils/cubit/home_state.dart';
import 'package:medical/main.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

HomeCubit get homeCubit => HomeCubit.get(navigatorKey.currentContext!);

class HomeCubit extends Cubit<HomeStates> {
  HomeCubit() : super(HomeInitialState());

  static HomeCubit get(BuildContext context) => BlocProvider.of(context);

  //form
  final signUpFormKey = GlobalKey<FormState>();
  final loginFormKey = GlobalKey<FormState>();
  final loginEmailController = TextEditingController();
  final loginPasswordController = TextEditingController();
  final signUpNameController = TextEditingController();
  final signUpEmailController = TextEditingController();
  final signUpPasswordController = TextEditingController();

  final supabase = Supabase.instance.client;

  Future<void> login() async {
    emit(HomeLoginLoadingState());
    try {
      final response = await supabase.auth.signInWithPassword(
        email: loginEmailController.text.trim(),
        password: loginPasswordController.text.trim(),
      );
      if (response.user != null) {
        loginEmailController.clear();
        loginPasswordController.clear();
        emit(HomeLoginSuccessState(response.user!));
      } else {
        emit(HomeLoginErrorState("Login failed"));
      }
    } catch (e) {
      debugPrint("❌ Error logging in: $e");
      emit(HomeLoginErrorState(e.toString()));
    }
  }

  Future<void> signup() async {
    emit(HomeSignupLoadingState());
    try {
      final response = await supabase.auth.signUp(
        email: signUpEmailController.text.trim(),
        password: signUpPasswordController.text.trim(),
      );
      if (response.user != null) {
        await saveUserToTable(response.user!);
        signUpNameController.clear();
        signUpEmailController.clear();
        signUpPasswordController.clear();
        emit(HomeSignupSuccessState(response.user!));
      } else {
        emit(HomeSignupErrorState("Signup failed"));
      }
    } on AuthException catch (e) {
      debugPrint("❌ Error signing up: ${e.message}");
      emit(HomeSignupErrorState(e.message));
    } catch (e) {
      debugPrint("❌ Error saving user to table: $e");
      emit(HomeSignupErrorState(e.toString()));
    }
  }

  Future<void> saveUserToTable(User user) async {
    try {
      final data = {
        'id': user.id,
        'email': user.email,
        'name': signUpNameController.text.trim(),
      };
      debugPrint("📤 Sending user data to Supabase: $data");
      final response = await supabase
          .from('users')
          .upsert(data) // upsert = insert أو update
          .select();
      debugPrint("✅ User saved successfully: $response");
    } catch (e) {
      debugPrint("❌ Error saving user to table: $e");
    }
  }

  bool _isArabicLang = false;
  TranslationModel? _translationModel;

  bool get isArabicLang => _isArabicLang;

  TranslationModel? get translationModel => _translationModel;

  void setAppLanguage({
    required bool isArabic,
    required String translations,
  }) {
    final newModel = TranslationModel.fromJson(json.decode(translations));
    if (_isArabicLang == isArabic && _translationModel == newModel) return;
    _isArabicLang = isArabic;
    _translationModel = newModel;
    emit(HomeLanguageUpdatedState());
  }
}
