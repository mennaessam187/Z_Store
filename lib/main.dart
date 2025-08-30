import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart' show Firebase;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_nti/feature/auth/cubit/LoginCubit/loginCubit.dart';
import 'package:flutter_nti/feature/auth/cubit/RegisterCubit/register_cubit.dart';
import 'package:flutter_nti/feature/auth/view/login_screen.dart';
import 'package:flutter_nti/feature/auth/view/register_screen.dart';
import 'package:flutter_nti/feature/home/cubit/home_cubit.dart';
import 'package:flutter_nti/feature/home/fav_cubit/fav_cubit.dart';
import 'package:flutter_nti/feature/home/view/home_screen.dart';
import 'package:flutter_nti/feature/home/view/main_screen.dart';
import 'package:flutter_nti/feature/welcome/view/splach_screen.dart';
import 'package:flutter_nti/feature/welcome/view/welcome_screen.dart';
import 'package:flutter_nti/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    FirebaseAuth.instance.authStateChanges().listen((User? user) {
      if (user == null) {
        print('User is currently signed out!');
      } else {
        print('User is signed in!');
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => RegisterCubit()),
        BlocProvider(create: (context) => LoginCubit()),
        BlocProvider(create: (context) => HomeCubit()),
        BlocProvider(create: (context) => FavoriteCubit()),
      ],
      child: MaterialApp(
        theme: ThemeData(
          fontFamily: "Inter",
          scaffoldBackgroundColor: Colors.white,
        ),
        debugShowCheckedModeBanner: false,
        home: SplachScreen(),
        routes: {
          "welcome": (context) => WelcomeScreen(),
          "login": (context) => LoginScreen(),
          "register": (context) => RegisterScreen(),
          "home": (context) => HomeScreen(),
          "mains": (context) => MainScreen(),
        },
      ),
    );
  }
}
