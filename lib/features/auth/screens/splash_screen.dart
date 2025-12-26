import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopery/features/auth/bloc/splash/splash_bloc.dart';
import 'package:shopery/features/auth/bloc/splash/splash_state.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashBloc, SplashState>(
      listener: (context, state) {
        if (state is SplashNavigateToHome) {
          Navigator.pushReplacementNamed(context, '/home');
        } else if (state is SplashNavigateToLogin) {
          Navigator.pushReplacementNamed(context, '/login');
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFB9D6C0),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/lsplash.png',
                    width: 40,
                    height: 40,
                  ),
                  Text("Ecobazar", style: TextStyle(fontSize: 48)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
