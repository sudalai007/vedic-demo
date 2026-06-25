import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:vedic/features/bookings/presentation/bloc/bookings_bloc.dart';
import 'core/di/injection_container.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/bloc/theme_bloc.dart';
import 'core/theme/bloc/theme_event.dart';
import 'core/theme/bloc/theme_state.dart';

void main() async {
  // Ensure Flutter engine bindings are initialized
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Dependency Injection container (includes Hive DB init and mock seeding)
  await initDI();

  runApp(const VedicApp());
}

class VedicApp extends StatelessWidget {
  const VedicApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Provide global ThemeBloc at the root level
    return MultiBlocProvider(
      providers: [
        BlocProvider<ThemeBloc>(
          create: (_) => sl<ThemeBloc>()..add(ThemeInitEvent()),
        ),
        BlocProvider(create: (context) => BookingsBloc(sl())),
      ],
      child: ScreenUtilInit(
        designSize: const Size(
          390,
          844,
        ), // Mapped from Figma Frame dimension 390x844
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return BlocBuilder<ThemeBloc, ThemeState>(
            builder: (context, state) {
              return MaterialApp.router(
                title: 'Vedic',
                debugShowCheckedModeBanner: false,
                themeMode: state.themeMode,
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.darkTheme,
                routerConfig: AppRouter.router,
              );
            },
          );
        },
      ),
    );
  }
}
