import 'package:get_it/get_it.dart';
import '../services/storage_service.dart';
import '../services/database_service.dart';
import '../theme/bloc/theme_bloc.dart';
import '../../features/home/presentation/bloc/home_bloc.dart';
import '../../features/bookings/presentation/bloc/bookings_bloc.dart';
import '../../features/bookings/presentation/bloc/booking_details_bloc.dart';
import '../../features/earnings/presentation/bloc/earnings_bloc.dart';

/// Global service locator instance.
final sl = GetIt.instance;

/// Registers all core services, repositories, use cases, and blocs.
Future<void> initDI() async {
  // Services
  final storageService = StorageService();
  await storageService.init();
  sl.registerSingleton<StorageService>(storageService);

  final databaseService = DatabaseService();
  await databaseService.init();
  sl.registerSingleton<DatabaseService>(databaseService);

  // Blocs (Core global blocs)
  sl.registerLazySingleton<ThemeBloc>(() => ThemeBloc(sl<StorageService>()));
  
  // Feature Blocs
  sl.registerFactory(() => HomeBloc(sl<DatabaseService>(), sl<StorageService>()));
  sl.registerFactory(() => BookingsBloc(sl<DatabaseService>()));
  sl.registerFactory(() => BookingDetailsBloc(sl<DatabaseService>()));
  sl.registerFactory(() => EarningsBloc(sl<DatabaseService>()));
  
  // Note: Feature repositories, use cases, and blocs will be registered here 
  // as we implement each feature screen-by-screen.
}
