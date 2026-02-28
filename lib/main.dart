import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsblog_admin/repository/admin_repository.dart';
import 'package:newsblog_admin/auth/bloc/admin_auth_bloc.dart';
import 'package:newsblog_admin/auth/login_page.dart';
import 'package:newsblog_admin/bloc/news_bloc.dart';
import 'package:newsblog_admin/screens/show_edit_carousel.dart';
import 'package:newsblog_admin/screens/home.dart';
import 'package:newsblog_admin/screens/manage_carousal.dart';
import 'package:newsblog_admin/screens/manage_news.dart';
import 'package:newsblog_admin/screens/admin_allnews.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final adminRepository = AdminRepository();
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AdminAuthBloc()),
        BlocProvider(create: (context) => NewsBloc(adminRepository)),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home:StreamBuilder(stream:FirebaseAuth.instance.authStateChanges(), builder:(context,snapshot){
          if (snapshot.connectionState==ConnectionState.waiting) {
             return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
          }
           if (snapshot.hasData) {
            return const HomePage();
          }
          return const LoginPage();
        }),
        routes: {
          "/uploadnews": (context) => const UploadNewsPage(),
          "/managecarousel": (context) => const ManageCarousalPage(),
          "/home": (context) => const HomePage(),
          "/login": (context) => const LoginPage(),
          "/allnews":(context)=>const AdminAllNewsPage(),
          "/showeditcarousel":(context)=>const ShowEditCarousel()
        },
      ),
    );
  }
}
