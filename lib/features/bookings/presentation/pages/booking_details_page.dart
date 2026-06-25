import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:vedic/core/widgets/appbar_action_button.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/di/injection_container.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_text.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/secondary_button.dart';
import '../../../../core/widgets/status_badge.dart';
import '../bloc/booking_details_bloc.dart';
import '../event/booking_details_event.dart';
import '../state/booking_details_state.dart';

class BookingDetailsPage extends StatelessWidget {
  final String bookingId;

  const BookingDetailsPage({super.key, required this.bookingId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          sl<BookingDetailsBloc>()..add(LoadBookingDetailsEvent(bookingId)),
      child: Scaffold(
        body: BlocConsumer<BookingDetailsBloc, BookingDetailsState>(
          listener: (context, state) {
            if (state.errorMessage != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.errorMessage!),
                  backgroundColor: AppColors.error,
                ),
              );
            }
          },
          builder: (context, state) {
            if (state.status == BookingDetailsStatus.loading) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              );
            }

            final booking = state.booking;
            if (booking == null) {
              return const Center(child: AppText('Booking not found.'));
            }

            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        appbarHeader(context, booking),
                        SizedBox(height: AppDimensions.md),
                        Padding(
                          padding: const EdgeInsets.all(
                            AppDimensions.md,
                          ).copyWith(top: 0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // // State Badge Header
                              // _buildStatusHeader(booking),
                              // const SizedBox(height: AppDimensions.md),

                              // Ongoing Timer (if state is ongoing)
                              if (booking.status == 'ongoing') ...[
                                _buildOngoingTimer(),
                                const SizedBox(height: AppDimensions.md),
                              ],

                              // Customer Details
                              _buildCustomerCard(booking),
                              const SizedBox(height: AppDimensions.md),

                              // Booking Details Info
                              _buildInfoCard(booking),
                              const SizedBox(height: AppDimensions.md),

                              // Payments Summary
                              _buildPaymentCard(booking),
                              const SizedBox(height: AppDimensions.md),

                              // // Map View Frame
                              // _buildMapFrame(booking),
                              // const SizedBox(height: AppDimensions.md),

                              // Special Instructions
                              _buildInstructionsCard(booking),
                              const SizedBox(height: AppDimensions.md),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Persistent Footer Buttons based on State
                _buildFooterButtons(context, booking),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildStatusHeader(dynamic booking) {
    String sub = 'Waiting Your Confirmation';
    if (booking.status == 'confirmed') sub = 'Upcoming Ritual Session';
    if (booking.status == 'ongoing') sub = 'Ritual Currently in Progress';
    if (booking.status == 'completed') sub = 'Ritual Successfully Completed';
    if (booking.status == 'cancelled') sub = 'Ritual Cancelled';

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText.bodySmall('STATUS'),
            AppText.titleMedium(sub, fontWeight: FontWeight.bold),
          ],
        ),
        StatusBadge(status: booking.status),
      ],
    );
  }

  Widget _buildOngoingTimer() {
    return AppCard(
      backgroundColor: AppColors.primary.withValues(alpha: 0.08),
      borderColor: AppColors.primaryLight.withValues(alpha: 0.3),
      child: Row(
        children: [
          const Icon(
            Icons.play_circle_outline,
            color: AppColors.primaryLight,
            size: 28,
          ),
          const SizedBox(width: AppDimensions.md),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  'ELAPSED DURATION',
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryLight,
                ),
                SizedBox(height: 2),
                AppText(
                  '01 hr 45 min',
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.success.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Row(
              children: [
                Icon(Icons.check, size: 12, color: AppColors.successLight),
                SizedBox(width: 4),
                AppText(
                  'ACTIVE',
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: AppColors.successLight,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerCard(dynamic booking) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText.bodySmall('CUSTOMER DETAILS', fontWeight: FontWeight.bold),
          const SizedBox(height: AppDimensions.md),
          Row(
            children: [
              Container(
                height: 45,
                width: 45,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: AppColors.primary,
                ),
                child: Center(
                  child: AppText.titleLarge(
                    booking.serviceName[0],
                    color: AppColors.white,
                  ),
                ),
              ),
              const SizedBox(width: AppDimensions.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText.titleMedium(booking.customerName),
                    Row(
                      children: [
                        const Icon(
                          Icons.star,
                          size: 14,
                          color: AppColors.accentGold,
                        ),
                        const SizedBox(width: 4),
                        AppText.bodySmall(
                          '${booking.customerRating} (14 bookings)',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: AppDimensions.sm),
          _buildInfoRow(Icons.phone_outlined, '+91 9080123456', ""),
          const SizedBox(height: AppDimensions.sm),
          _buildInfoRow(Icons.email_outlined, 'Service@gmail.com', ""),
          const SizedBox(height: AppDimensions.sm),
          _buildInfoRow(Icons.location_on_outlined, 'Chennai', ""),
          const SizedBox(height: AppDimensions.sm),
        ],
      ),
    );
  }

  Widget _buildInfoCard(dynamic booking) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText.bodySmall('BOOKING DETAILS', fontWeight: FontWeight.bold),
          const SizedBox(height: AppDimensions.md),
          _buildInfoRow(Icons.spa_outlined, 'Service', booking.serviceName),
          const SizedBox(height: AppDimensions.sm),
          _buildInfoRow(Icons.timer_outlined, 'Duration', booking.duration),
          const SizedBox(height: AppDimensions.sm),
          _buildInfoRow(
            Icons.calendar_today_outlined,
            'Date',
            DateFormat('dd MMMM yyyy').format(booking.date),
          ),
          const SizedBox(height: AppDimensions.sm),
          _buildInfoRow(Icons.access_time, 'Time', booking.time),
          const SizedBox(height: AppDimensions.sm),
          _buildInfoRow(Icons.place_outlined, 'Location', booking.location),
          const SizedBox(height: AppDimensions.sm),
          _buildInfoRow(
            Icons.people_outline,
            'Attendees',
            '~${booking.attendees} persons',
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: AppColors.grey),
        const SizedBox(width: AppDimensions.md),
        AppText(label, color: AppColors.grey, fontWeight: FontWeight.w500),
        if (value != "") ...{
          const Spacer(),
          Expanded(
            flex: 3,
            child: AppText(
              value,
              textAlign: TextAlign.right,
              fontWeight: FontWeight.bold,
            ),
          ),
        },
      ],
    );
  }

  Widget _buildPaymentCard(dynamic booking) {
    final currencyFormatter = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '₹',
      decimalDigits: 0,
    );
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText.bodySmall('PAYMENT DETAILS', fontWeight: FontWeight.bold),
          const SizedBox(height: AppDimensions.md),
          _buildPaymentRow(
            'Service Fee',
            currencyFormatter.format(booking.serviceFee),
          ),
          const SizedBox(height: AppDimensions.sm),
          _buildPaymentRow(
            'Material Fee',
            currencyFormatter.format(booking.materialFee),
          ),
          const SizedBox(height: AppDimensions.sm),
          _buildPaymentRow(
            'GST (18%)',
            currencyFormatter.format(booking.taxAmount),
          ),
          const SizedBox(height: AppDimensions.sm),
          const Divider(),
          const SizedBox(height: AppDimensions.sm),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppText.titleMedium('Total Amount', fontWeight: FontWeight.bold),
              AppText.headlineMedium(
                currencyFormatter.format(booking.totalAmount),
                color: AppColors.primaryLight,
                fontWeight: FontWeight.bold,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentRow(String label, String val) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AppText(label, color: AppColors.grey),
        AppText(val, fontWeight: FontWeight.w600),
      ],
    );
  }

  // Widget _buildMapFrame(dynamic booking) {
  //   return AppCard(
  //     padding: EdgeInsets.zero,
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Padding(
  //           padding: const EdgeInsets.only(
  //             left: AppDimensions.md,
  //             top: AppDimensions.md,
  //             bottom: AppDimensions.sm,
  //           ),
  //           child: AppText.bodySmall(
  //             'LOCATION PREVIEW',
  //             fontWeight: FontWeight.bold,
  //           ),
  //         ),
  //         Container(
  //           height: 120,
  //           width: double.infinity,
  //           color: AppColors.grey200,
  //           child: Stack(
  //             children: [
  //               // Grid/Striped details mockup for map background
  //               Positioned.fill(
  //                 child: Opacity(
  //                   opacity: 0.1,
  //                   child: GridPaper(
  //                     color: AppColors.primary,
  //                     divisions: 2,
  //                     subdivisions: 2,
  //                   ),
  //                 ),
  //               ),
  //               Center(
  //                 child: Column(
  //                   mainAxisAlignment: MainAxisAlignment.center,
  //                   children: [
  //                     const Icon(
  //                       Icons.location_on,
  //                       color: AppColors.errorLight,
  //                       size: 36,
  //                     ),
  //                     const SizedBox(height: 4),
  //                     AppText(
  //                       booking.location.split(',').first,
  //                       fontSize: 12,
  //                       fontWeight: FontWeight.bold,
  //                       color: AppColors.black87,
  //                     ),
  //                   ],
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  Widget _buildInstructionsCard(dynamic booking) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText.bodySmall(
            'SPECIAL INSTRUCTIONS',
            fontWeight: FontWeight.bold,
          ),
          const SizedBox(height: AppDimensions.md),
          AppText.bodyMedium(booking.specialInstructions),
        ],
      ),
    );
  }

  Widget _buildFooterButtons(BuildContext context, dynamic booking) {
    if (booking.status == 'confirmed') {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppDimensions.md),
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          border: Border(
            top: BorderSide(
              color: Theme.of(context).dividerColor.withValues(alpha: 0.12),
              width: 1,
            ),
          ),
        ),
        child: PrimaryButton(
          text: 'Start Ritual',
          gradientColors: AppColors.purpleGradient,
          onPressed: () async {
            // Push to Verification page, refresh details on pop
            await context.push('/booking/${booking.id}/verify');
            if (context.mounted) {
              context.read<BookingDetailsBloc>().add(
                LoadBookingDetailsEvent(booking.id),
              );
            }
          },
        ),
      );
    }

    if (booking.status == 'ongoing') {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppDimensions.md),
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          border: Border(
            top: BorderSide(
              color: Theme.of(context).dividerColor.withValues(alpha: 0.12),
              width: 1,
            ),
          ),
        ),
        child: PrimaryButton(
          text: 'End Ritual',
          gradientColors: AppColors.accentRedGradient,
          onPressed: () async {
            // Push to Completion page, refresh on pop
            await context.push('/booking/${booking.id}/complete');
            if (context.mounted) {
              context.read<BookingDetailsBloc>().add(
                LoadBookingDetailsEvent(booking.id),
              );
            }
          },
        ),
      );
    }

    return const SizedBox.shrink(); // No footer actions for completed or cancelled bookings
  }

  Widget appbarHeader(BuildContext context, dynamic booking) {
    return Container(
      height: 160,
      padding: const EdgeInsets.only(top: 30, left: 16, right: 16),
      decoration: const BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppbarActionButton(
            icon: Icons.arrow_back,
            color: Colors.white,
            onTap: () => Navigator.pop(context),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "BKG-2847 • 03 MAY 2026",
                  style: TextStyle(color: Colors.white70, fontSize: 11),
                ),

                SizedBox(height: 4),

                Text(
                  "Ganesh Homam",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                // if (booking.status == 'pending') ...{
                SizedBox(height: AppDimensions.md),
                Row(
                  children: [
                    Expanded(
                      child: SecondaryButton(
                        text: 'Accept',
                        backgroundColor: AppColors.green300,
                        textColor: AppColors.white,
                        onPressed: () {
                          context.read<BookingDetailsBloc>().add(
                            AcceptBookingDetailsEvent(),
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: AppDimensions.md),
                    Expanded(
                      child: SecondaryButton(
                        text: 'Decline',
                        borderColor: AppColors.error,
                        textColor: AppColors.errorLight,
                        onPressed: () {
                          context.read<BookingDetailsBloc>().add(
                            DeclineBookingDetailsEvent(),
                          );
                        },
                      ),
                    ),
                  ],
                ),
                //  },
              ],
            ),
          ),
        ],
      ),
    );
  }
}
