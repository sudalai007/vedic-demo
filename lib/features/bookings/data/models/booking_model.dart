import '../../domain/entities/booking_entity.dart';

/// BookingModel is the data representation of BookingEntity, incorporating JSON map serialization.
class BookingModel extends BookingEntity {
  const BookingModel({
    required super.id,
    required super.customerName,
    required super.customerRating,
    required super.customerPhone,
    required super.customerEmail,
    required super.serviceName,
    required super.duration,
    required super.date,
    required super.time,
    required super.location,
    required super.attendees,
    required super.serviceFee,
    required super.materialFee,
    required super.taxAmount,
    required super.totalAmount,
    required super.specialInstructions,
    required super.status,
    required super.otp,
    super.actualDurationMinutes,
    super.isLocationVerified,
    super.isMaterialsReady,
  });

  factory BookingModel.fromMap(Map<dynamic, dynamic> map) {
    return BookingModel(
      id: map['id'] ?? '',
      customerName: map['customerName'] ?? '',
      customerRating: map['customerRating'] ?? '5.0',
      customerPhone: map['customerPhone'] ?? '',
      customerEmail: map['customerEmail'] ?? '',
      serviceName: map['serviceName'] ?? '',
      duration: map['duration'] ?? '',
      date: DateTime.tryParse(map['date'] ?? '') ?? DateTime.now(),
      time: map['time'] ?? '',
      location: map['location'] ?? '',
      attendees: map['attendees'] ?? 1,
      serviceFee: (map['serviceFee'] as num?)?.toDouble() ?? 0.0,
      materialFee: (map['materialFee'] as num?)?.toDouble() ?? 0.0,
      taxAmount: (map['taxAmount'] as num?)?.toDouble() ?? 0.0,
      totalAmount: (map['totalAmount'] as num?)?.toDouble() ?? 0.0,
      specialInstructions: map['specialInstructions'] ?? '',
      status: map['status'] ?? 'pending',
      otp: map['otp'] ?? '',
      actualDurationMinutes: map['actualDurationMinutes'],
      isLocationVerified: map['isLocationVerified'] ?? false,
      isMaterialsReady: map['isMaterialsReady'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'customerName': customerName,
      'customerRating': customerRating,
      'customerPhone': customerPhone,
      'customerEmail': customerEmail,
      'serviceName': serviceName,
      'duration': duration,
      'date': date.toIso8601String(),
      'time': time,
      'location': location,
      'attendees': attendees,
      'serviceFee': serviceFee,
      'materialFee': materialFee,
      'taxAmount': taxAmount,
      'totalAmount': totalAmount,
      'specialInstructions': specialInstructions,
      'status': status,
      'otp': otp,
      'actualDurationMinutes': actualDurationMinutes,
      'isLocationVerified': isLocationVerified,
      'isMaterialsReady': isMaterialsReady,
    };
  }

  BookingModel copyWith({
    String? status,
    int? actualDurationMinutes,
    bool? isLocationVerified,
    bool? isMaterialsReady,
  }) {
    return BookingModel(
      id: id,
      customerName: customerName,
      customerRating: customerRating,
      customerPhone: customerPhone,
      customerEmail: customerEmail,
      serviceName: serviceName,
      duration: duration,
      date: date,
      time: time,
      location: location,
      attendees: attendees,
      serviceFee: serviceFee,
      materialFee: materialFee,
      taxAmount: taxAmount,
      totalAmount: totalAmount,
      specialInstructions: specialInstructions,
      status: status ?? this.status,
      otp: otp,
      actualDurationMinutes: actualDurationMinutes ?? this.actualDurationMinutes,
      isLocationVerified: isLocationVerified ?? this.isLocationVerified,
      isMaterialsReady: isMaterialsReady ?? this.isMaterialsReady,
    );
  }
}
