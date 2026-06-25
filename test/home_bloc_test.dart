import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:vedic/core/services/database_service.dart';
import 'package:vedic/core/services/storage_service.dart';
import 'package:vedic/features/home/presentation/bloc/home_bloc.dart';
import 'package:vedic/features/home/presentation/event/home_event.dart';
import 'package:vedic/features/home/presentation/state/home_state.dart';

void main() {
  late DatabaseService databaseService;
  late StorageService storageService;
  late HomeBloc homeBloc;
  late Directory tempDir;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('vedic_home_bloc_test_dir');
    Hive.init(tempDir.path);
    
    databaseService = DatabaseService();
    await databaseService.init();

    storageService = StorageService();
    await storageService.init(tempDir.path);

    homeBloc = HomeBloc(databaseService, storageService);
  });

  tearDown(() async {
    homeBloc.close();
    await Hive.close();
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  test('HomeBloc Load Metrics & Seeding Verification', () async {
    // Dispatch loading event
    homeBloc.add(LoadHomeDataEvent());

    // Expect loading followed by successful data computation
    await expectLater(
      homeBloc.stream,
      emitsInOrder([
        const HomeState(status: HomeStatus.loading),
        predicate<HomeState>((state) {
          final isSuccess = state.status == HomeStatus.success;
          final validStats = state.totalBookingsCount == 6 &&
              state.pendingRequests.length == 2 && // Rajesh and Kavitha are pending
              state.totalEarnings == 84900.0;
          return isSuccess && validStats;
        }),
      ]),
    );
  });
}
