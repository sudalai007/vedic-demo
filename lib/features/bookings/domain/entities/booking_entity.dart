import 'package:equatable/equatable.dart';

/// BookingEntity represents the pure domain data structure for a booking.
class BookingEntity extends Equatable {
  final String id;
  final String customerName;
  final String customerRating;
  final String customerPhone;
  final String customerEmail;
  final String serviceName;
  final String duration;
  final DateTime date;
  final String time;
  final String location;
  final int attendees;
  final double serviceFee;
  final double materialFee;
  final double taxAmount;
  final double totalAmount;
  final String specialInstructions;
  final String status; // pending, confirmed, completed, cancelled
  final String otp; // 4-digit code
  final int? actualDurationMinutes;
  final bool isLocationVerified;
  final bool isMaterialsReady;

  const BookingEntity({
    required this.id,
    required this.customerName,
    required this.customerRating,
    required this.customerPhone,
    required this.customerEmail,
    required this.serviceName,
    required this.duration,
    required this.date,
    required this.time,
    required this.location,
    required this.attendees,
    required this.serviceFee,
    required this.materialFee,
    required this.taxAmount,
    required this.totalAmount,
    required this.specialInstructions,
    required this.status,
    required this.otp,
    this.actualDurationMinutes,
    this.isLocationVerified = false,
    this.isMaterialsReady = false,
  });

  @override
  List<Object?> get props => [
        id,
        customerName,
        customerRating,
        customerPhone,
        customerEmail,
        serviceName,
        duration,
        date,
        time,
        location,
        attendees,
        serviceFee,
        materialFee,
        taxAmount,
        totalAmount,
        specialInstructions,
        status,
        otp,
        actualDurationMinutes,
        isLocationVerified,
        isMaterialsReady,
      ];
}
