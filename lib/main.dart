import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical/core/di/injections.dart';
import 'package:medical/core/network/local/cache_helper.dart';
import 'package:medical/core/utils/constants/my_bloc_observer.dart';
import 'package:medical/core/utils/constants/responsive_size.dart';
import 'package:medical/core/utils/constants/routes.dart';
import 'package:medical/core/utils/cubit/home_cubit.dart';
import 'package:medical/core/utils/cubit/home_state.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://kpjnxhstgsdngjwhlfch.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imtwam54aHN0Z3Nkbmdqd2hsZmNoIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTg2NTE3NTMsImV4cCI6MjA3NDIyNzc1M30.1s_G4En9S3-gPdCoLA_MLFjxTxHQfTGVgvAy9DwZjFY',
  );
  await initInjections();
  final bool isArabic = CacheHelper.getData(key: 'isArabicLang') ?? false;
  final String translation = await rootBundle.loadString(
    'assets/translations/${isArabic ? 'ar' : 'en'}.json',
  );
  Bloc.observer = MyBlocObserver();
  runApp(
    MyApp(
      isArabic: isArabic,
      translation: translation,
    ),
  );
}

class MyApp extends StatelessWidget {
  final bool isArabic;
  final String translation;

  const MyApp({
    super.key,
    required this.isArabic,
    required this.translation,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<HomeCubit>()
        ..setAppLanguage(
          isArabic: isArabic,
          translations: translation,
        ),
      child: BlocBuilder<HomeCubit, HomeStates>(
        builder: (context, state) {
          return Builder(
            builder: (context) {
              ScreenSizes.init(context);
              return MaterialApp(
                debugShowCheckedModeBanner: false,
                navigatorKey: navigatorKey,
                routes: Routes.routes,
                initialRoute: Routes.loginRoute,
                builder: (c, widget) {
                  return Directionality(
                    textDirection: HomeCubit.get(context).isArabicLang
                        ? TextDirection.rtl
                        : TextDirection.ltr,
                    child: widget!,
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
