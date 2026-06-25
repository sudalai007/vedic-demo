import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:vedic/core/services/database_service.dart';

void main() {
  late DatabaseService databaseService;
  late Directory tempDir;

  setUp(() async {
    // Setup a temporary sandbox directory for Hive database operations
    tempDir = await Directory.systemTemp.createTemp('vedic_db_test_dir');
    Hive.init(tempDir.path);
    databaseService = DatabaseService();
    await databaseService.init();
  });

  tearDown(() async {
    await Hive.close();
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  test('Database Service Seeding Verification', () {
    final bookings = databaseService.getBookings();
    final transactions = databaseService.getTransactions();

    expect(bookings, isNotEmpty);
    expect(transactions, isNotEmpty);
    expect(bookings.length, 6); // 6 seeded bookings matching mockups
    expect(transactions.length, 5); // 5 seeded transactions matching mockups

    // Check specific seeded values from mockup Rajesh Kumar
    final rajesh = bookings.firstWhere((b) => b.id == '1');
    expect(rajesh.customerName, 'Rajesh Kumar');
    expect(rajesh.serviceName, 'Ganesh Homam');
    expect(rajesh.totalAmount, 46000.0);
    expect(rajesh.status, 'pending');
  });
}
