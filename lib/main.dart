import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopery/features/auth/bloc/splash/splash_event.dart';
import 'package:shopery/features/auth/bloc/login/login_bloc.dart';
import 'package:shopery/features/auth/bloc/splash/splash_bloc.dart';
import 'package:shopery/features/main_screen/main_screen.dart' show MainScreen;
import 'package:shopery/routes/app_routes.dart';
import 'package:shopery/services/auth_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (context) => AuthRepository(),
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                LoginBloc(authRepository: context.read<AuthRepository>()),
          ),
          BlocProvider(create: (context) => SplashBloc()..add(AppStarted())),
        ],
        child: MaterialApp(
          title: 'Flutter BLoC Login',
          theme: ThemeData(primarySwatch: Colors.blue),
          home: MainScreen(),
          debugShowCheckedModeBanner: false,
          onGenerateRoute: AppRoutes.onGenerateRoute,
        ),
      ),
    );
  }
}
