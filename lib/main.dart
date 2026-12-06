import 'package:ai39a/firebase_options.dart';
import 'package:ai39a/repository/user_repo_impl.dart';
import 'package:ai39a/view/authentication/login_screen.dart';
import 'package:ai39a/view_model/user_view_model.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform
  );
  runApp(
    MultiProvider(
      providers: [
        Provider<UserRepoImpl>(create: (_) => UserRepoImpl()),
        ChangeNotifierProvider(
          create: (context) => UserViewModel(
            userRepo: context.read<UserRepoImpl>(),
          ),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        appBarTheme: const AppBarTheme(backgroundColor: Colors.white),
      ),
      home: const LoginScreen(),
    );
  }
}
