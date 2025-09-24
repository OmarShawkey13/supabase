import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
  Bloc.observer = MyBlocObserver();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit(),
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
              );
            },
          );
        },
      ),
    );
  }
}
