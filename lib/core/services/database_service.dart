import 'package:hive_flutter/hive_flutter.dart';
import '../../features/bookings/data/models/booking_model.dart';
import '../../features/earnings/data/models/transaction_model.dart';

/// DatabaseService handles Hive operations for booking records and transaction history caching.
class DatabaseService {
  late Box _bookingsBox;
  late Box _transactionsBox;

  /// Opens the cache boxes and runs seeding logic if empty.
  Future<void> init() async {
    _bookingsBox = await Hive.openBox('bookings_box');
    _transactionsBox = await Hive.openBox('transactions_box');
    await _seedIfNeeded();
  }

  /// Returns the cached bookings lists.
  List<BookingModel> getBookings() {
    return _bookingsBox.values
        .map((e) => BookingModel.fromMap(Map<dynamic, dynamic>.from(e)))
        .toList();
  }

  /// Writes a single booking record back to database cache.
  Future<void> saveBooking(BookingModel booking) async {
    await _bookingsBox.put(booking.id, booking.toMap());
  }

  /// Writes a collection of bookings.
  Future<void> saveBookings(List<BookingModel> bookings) async {
    final Map<String, Map<String, dynamic>> data = {};
    for (var b in bookings) {
      data[b.id] = b.toMap();
    }
    await _bookingsBox.putAll(data);
  }

  /// Returns the transaction history entries.
  List<TransactionModel> getTransactions() {
    return _transactionsBox.values
        .map((e) => TransactionModel.fromMap(Map<dynamic, dynamic>.from(e)))
        .toList();
  }

  /// Adds a transaction entry.
  Future<void> saveTransaction(TransactionModel tx) async {
    await _transactionsBox.put(tx.id, tx.toMap());
  }

  Future<void> _seedIfNeeded() async {
    if (_bookingsBox.isEmpty) {
      final mockBookings = [
        BookingModel(
          id: '1',
          customerName: 'Rajesh Kumar',
          customerRating: '4.8',
          customerPhone: '+91 98765 43210',
          customerEmail: 'rajesh@gmail.com',
          serviceName: 'Ganesh Homam',
          duration: '2-3 Hours',
          date: DateTime(2026, 6, 8),
          time: '10:00 AM',
          location: "Rajesh's Residence, Jaipur",
          attendees: 20,
          serviceFee: 40000.0,
          materialFee: 5000.0,
          taxAmount: 1000.0,
          totalAmount: 46000.0,
          specialInstructions: 'Customer requests traditional Vedic mantra recitation. Please bring all backup samagri. Parking available.',
          status: 'pending',
          otp: '4829',
        ),
        BookingModel(
          id: '2',
          customerName: 'Priya Devi',
          customerRating: '4.9',
          customerPhone: '+91 98765 43211',
          customerEmail: 'priya@gmail.com',
          serviceName: 'Maha Lakshmi Manch',
          duration: '1-2 Hours',
          date: DateTime(2026, 6, 9),
          time: '11:00 AM',
          location: "Priya's Residency, Delhi",
          attendees: 15,
          serviceFee: 10000.0,
          materialFee: 1500.0,
          taxAmount: 600.0,
          totalAmount: 12100.0,
          specialInstructions: 'Please make sure to arrive 15 minutes early for set up.',
          status: 'confirmed',
          otp: '1928',
        ),
        BookingModel(
          id: '3',
          customerName: 'Arun Sharma',
          customerRating: '4.7',
          customerPhone: '+91 98765 43212',
          customerEmail: 'arun@gmail.com',
          serviceName: 'Griha Pravesh',
          duration: '3 Hours',
          date: DateTime(2026, 5, 24),
          time: '12:00 PM',
          location: "Flat 402, Sunshine Apts, Chennai",
          attendees: 30,
          serviceFee: 21000.0,
          materialFee: 3000.0,
          taxAmount: 1000.0,
          totalAmount: 25000.0,
          specialInstructions: 'Need custom pooja materials.',
          status: 'completed',
          otp: '8839',
          actualDurationMinutes: 180,
        ),
        BookingModel(
          id: '4',
          customerName: 'Sunita Menon',
          customerRating: '4.6',
          customerPhone: '+91 98765 43213',
          customerEmail: 'sunita@gmail.com',
          serviceName: 'Satyanarayan Pooja',
          duration: '2 Hours',
          date: DateTime(2026, 5, 24),
          time: '2:00 PM',
          location: "Menon Villa, Bangalore",
          attendees: 25,
          serviceFee: 33000.0,
          materialFee: 4000.0,
          taxAmount: 1000.0,
          totalAmount: 38000.0,
          specialInstructions: 'Require pure brass pooja items.',
          status: 'completed',
          otp: '2987',
          actualDurationMinutes: 120,
        ),
        BookingModel(
          id: '5',
          customerName: 'Vijay Karan',
          customerRating: '4.8',
          customerPhone: '+91 98765 43214',
          customerEmail: 'vijay@gmail.com',
          serviceName: 'Maha Mrityunjaya',
          duration: '4 Hours',
          date: DateTime(2026, 6, 24),
          time: '10:00 AM',
          location: "Karan Mansion, Jaipur",
          attendees: 50,
          serviceFee: 48000.0,
          materialFee: 5000.0,
          taxAmount: 2000.0,
          totalAmount: 55000.0,
          specialInstructions: 'Traditional setup and decorations are needed.',
          status: 'confirmed',
          otp: '7394',
        ),
        BookingModel(
          id: '6',
          customerName: 'Kavitha Nair',
          customerRating: '4.9',
          customerPhone: '+91 98765 43215',
          customerEmail: 'kavitha@gmail.com',
          serviceName: 'Navgrah Pooja',
          duration: '1-2 Hours',
          date: DateTime(2026, 6, 25),
          time: '5:00 PM',
          location: "Flat 101, Palms Heights, Jaipur",
          attendees: 10,
          serviceFee: 7000.0,
          materialFee: 1000.0,
          taxAmount: 500.0,
          totalAmount: 8500.0,
          specialInstructions: 'Simple family event.',
          status: 'pending',
          otp: '6204',
        ),
      ];
      await saveBookings(mockBookings);
    }

    if (_transactionsBox.isEmpty) {
      final mockTransactions = [
        TransactionModel(
          id: 't1',
          title: 'Consultation Fee',
          date: DateTime(2026, 6, 24),
          amount: 25000.0,
          isWithdrawal: false,
        ),
        TransactionModel(
          id: 't2',
          title: 'Griha Pravesh payment',
          date: DateTime(2026, 6, 23),
          amount: 13900.0,
          isWithdrawal: false,
        ),
        TransactionModel(
          id: 't3',
          title: 'Basic Withdrawal',
          date: DateTime(2026, 6, 22),
          amount: 10000.0,
          isWithdrawal: true,
        ),
        TransactionModel(
          id: 't4',
          title: 'Ganesh Homam payment',
          date: DateTime(2026, 6, 20),
          amount: 46000.0,
          isWithdrawal: false,
        ),
        TransactionModel(
          id: 't5',
          title: 'Weekly Withdrawal',
          date: DateTime(2026, 6, 18),
          amount: 20000.0,
          isWithdrawal: true,
        ),
      ];
      for (var tx in mockTransactions) {
        await saveTransaction(tx);
      }
    }
  }
}
