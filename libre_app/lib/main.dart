import 'package:flutter/material.dart';

import 'core/router/app_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
void main() {
  runApp(const ProviderScope(child:MainApp()));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});
//ahora configuramos el entry point de la app, que es el main.dart, para que cargue el router y las rutas que definimos en los otros archivos.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: appRouter,
      title: 'Libre App',
      theme: AppTheme.dark,


    );
  }
}
