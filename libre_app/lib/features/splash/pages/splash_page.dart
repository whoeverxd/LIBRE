
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/app_initializer_provider.dart';




class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final initializer = ref.watch(appInitializerProvider);

    return Scaffold(
      backgroundColor: Theme.of(context)
          .colorScheme
          .surface,

      body: initializer.when(

        loading: () {
          return const _SplashContent();
        },


        error: (error, stack) {
          return Center(
            child: Text(
              'Error iniciando aplicación',
              style: Theme.of(context)
                  .textTheme
                  .bodyLarge,
            ),
          );
        },


        data: (_) {

          Future.microtask(() {

            Navigator.pushReplacementNamed(
              context,
              '/login'
            );

          });


          return const _SplashContent();
        },

      ),
    );
  }
}


class _SplashContent extends StatelessWidget {
  const _SplashContent();


  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);


    return Center(

      child: Column(
        mainAxisAlignment:
        MainAxisAlignment.center,

        children: [

          Container(

            width: 120,
            height: 120,

            decoration: BoxDecoration(

              color: theme
                  .colorScheme
                  .primary,

              shape: BoxShape.circle,

              boxShadow: [

                BoxShadow(

                  color: theme
                      .colorScheme
                      .primary
                      .withOpacity(.3),

                  blurRadius: 30,

                )

              ],

            ),


            child: const Icon(

              Icons.auto_awesome,

              size: 60,

              color: Colors.white,

            ),

          ),


          const SizedBox(height: 30),


          Text(

            'Mi App',

            style: theme
                .textTheme
                .headlineSmall
                ?.copyWith(

              fontWeight:
              FontWeight.bold,

            ),

          ),


          const SizedBox(height: 20),


          const CircularProgressIndicator(),

        ],

      ),

    );

  }
}