//voy a hacer el dise;o del login similar a binance
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '/core/router/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_primary_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/social_login_button.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '/core/widgets/app_label.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      body: Stack(
        children: [
          // Imagen de fondo (usa la imagen colocada en /assets)
          Positioned.fill(
            child: Image.asset(
              "assets/fondo.jpg",
              fit: BoxFit.cover,
            ),
          ),
          /// Overlay oscuro
          Positioned.fill(
            // overlay oscuro ajustado para dejar ver más el fondo
            child: Container(color: Colors.black.withOpacity(.95)),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Column(
                  children: [
                    const SizedBox(height: 50),
                    Text(
                      "Libre App",
                      style: AppTextStyles.display.copyWith(
                        color: AppColors.primary,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 12),

                    Text(
                      "Bienvenido a la élite del transporte",

                      style: AppTextStyles.body.copyWith(
                        color: AppColors.textSecondary,

                        fontSize: 20,
                      ),
                    ),
                    const SizedBox(height: 65),
                    ClipRect(
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(30),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceContainer.withValues(
                              alpha: 0.8,
                            ),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: AppColors.outline.withOpacity(.08),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            //contenido del login
                            children: [
                              AppLabel(text: "Correo Electrónico"),
                              const SizedBox(height: 12),
                              AppTextField(
                                hint: "nombre@ejemplo.com",
                                icon: Icons.email_outlined,
                                keyboardType: TextInputType.emailAddress,
                              ),
                              const SizedBox(height: 25),
                              AppLabel(text: "Contraseña"),
                              const SizedBox(height: 12),
                              AppTextField(
                                hint: "Contraseña",
                                icon: Icons.lock_outline,
                                password: true,
                              ),

                          Align(

                            alignment:
                            Alignment.centerRight,

                            child: TextButton(

                              onPressed: () {},

                              child: Text(

                                "Olvidé mi contraseña",

                                style:
                                AppTextStyles.body.copyWith(

                                  color:
                                  AppColors.primary,

                                  fontWeight:
                                  FontWeight.bold,

                                ),

                              ),
                            ),
                          ),


                              const SizedBox(height: 25),
                              AppPrimaryButton(
                                text: "Iniciar Sesión",
                                onPressed: () {
                                  // Navegar a la pantalla home definida en el router
                                  // aquí asumo que la navegación es directa; en un caso real
                                  // deberías validar credenciales antes de redirigir.
                                  context.go(AppRoutes.home);
                                },
                              ),
                              const SizedBox(height: 25),
                              Row(
                                children: [
                                  Expanded(
                                    child: Divider(
                                      color: AppColors.outline.withOpacity(.3),
                                    ),
                                  ),

                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 15,
                                    ),

                                    child: Text(
                                      "O continúa con",

                                      style: AppTextStyles.label.copyWith(
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                  ),

                                  Expanded(
                                    child: Divider(
                                      color: AppColors.outline.withOpacity(.3),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 25),
                              Row(
                                children: [
                                  Expanded(
                                      child: SocialLoginButton(
                                        icon: SvgPicture.asset(
                                          'assets/icons/icons8-apple.svg',
                                          width: 22,
                                          height: 22,
                                          color: AppColors.text,
                                        ),
                                        text: "Apple",
                                        onPressed: () {},
                                      ),
                                  ),
                                  const SizedBox(width: 12),

                                  Expanded(
                                    child: SocialLoginButton(
                                      icon: SvgPicture.asset(
                                        'assets/icons/icons8-google.svg',
                                        width: 22,
                                        height: 22,
                                      ),
                                      text: "Google",
                                      onPressed: () {},
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 50),

                    RichText(
                      text: TextSpan(
                        style: AppTextStyles.body,

                        children: [
                          TextSpan(
                            text: "¿No tienes una cuenta? ",

                            style: TextStyle(color: AppColors.text),
                          ),

                          TextSpan(
                            text: "Crear cuenta",

                            style: TextStyle(
                              color: AppColors.primary,

                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
