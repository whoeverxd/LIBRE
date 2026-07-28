import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:libre_app/features/splash/pages/splash_page.dart';

import 'routes.dart';

import '/features/splash/presentation/pages/splash_page.dart';
import '/features/auth/pages/login_page.dart';
import '/features/home/pages/home_page.dart';


final GoRouter appRouter = GoRouter(

  //las rutas que definimos en el otro archivo maybe?
  initialLocation: AppRoutes.login,
  routes: [
    GoRoute(path: AppRoutes.splash, builder: (context, state) =>  SplashScreen()),
    GoRoute(path:  AppRoutes.login, builder: (context, state) =>  LoginPage()),
    GoRoute(path: AppRoutes.home,name: 'home', builder: (context, state) =>  const HomePage()),

    
  ],
  

);