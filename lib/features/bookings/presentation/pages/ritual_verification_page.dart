import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:vedic/core/widgets/appbar_action_button.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/di/injection_container.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_text.dart';
import '../../../../core/widgets/otp_input_field.dart';
import '../../../../core/widgets/primary_button.dart';
import '../bloc/booking_details_bloc.dart';
import '../event/booking_details_event.dart';
import '../state/booking_details_state.dart';

class RitualVerificationPage extends StatefulWidget {
  final String bookingId;

  const RitualVerificationPage({super.key, required this.bookingId});

  @override
  State<RitualVerificationPage> createState() => _RitualVerificationPageState();
}

class _RitualVerificationPageState extends State<RitualVerificationPage> {
  String _enteredOtp = '';
  bool _locationVerified = true;
  bool _materialsReady = true;
  bool _showError = false;

  void _onVerify(BuildContext context, String correctOtp) {
    if (_enteredOtp == correctOtp) {
      // Correct! Trigger start ritual and pop
      context.read<BookingDetailsBloc>().add(StartRitualDetailsEvent());
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Verification Successful! Ritual started.'),
          backgroundColor: AppColors.successLight,
        ),
      );
      context.pop(true);
    } else {
      setState(() {
        _showError = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final currencyFormatter = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '₹',
      decimalDigits: 0,
    );

    return BlocProvider(
      create: (_) =>
          sl<BookingDetailsBloc>()
            ..add(LoadBookingDetailsEvent(widget.bookingId)),
      child: Scaffold(
        // appBar: AppBar(
        //   leading: IconButton(
        //     icon: const Icon(Icons.arrow_back),
        //     onPressed: () => context.pop(),
        //   ),
        //   title: const AppText(
        //     'Start Ritual',
        //     fontSize: 18,
        //     fontWeight: FontWeight.bold,
        //   ),
        //   centerTitle: true,
        // ),
        body: BlocBuilder<BookingDetailsBloc, BookingDetailsState>(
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

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  appbarHeader(context),
                  Padding(
                    padding: const EdgeInsets.all(AppDimensions.md),
                    child: Column(
                      children: [
                        // Service Brief Card
                        AppCard(
                          backgroundColor: AppColors.primary.withValues(
                            alpha: 0.05,
                          ),
                          borderColor: AppColors.primaryLight.withValues(
                            alpha: 0.2,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppText(
                                    'RITUAL SERVICE',
                                    fontSize: 10,
                                    color: AppColors.grey,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  const SizedBox(height: 2),
                                  AppText.titleMedium(
                                    booking.serviceName,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ],
                              ),
                              AppText.titleLarge(
                                currencyFormatter.format(booking.totalAmount),
                                color: AppColors.primaryLight,
                                fontWeight: FontWeight.bold,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppDimensions.xl),

                        // Verification Subtitle
                        AppText.titleLarge(
                          'Verification Code',
                          fontWeight: FontWeight.bold,
                        ),
                        const SizedBox(height: AppDimensions.sm),
                        const AppText(
                          'Enter the 4-digit OTP provided by the customer to start the ritual.',
                          color: AppColors.grey,
                        ),
                        const SizedBox(height: AppDimensions.xl),

                        // OTP inputs
                        OTPInputField(
                          onCompleted: (otp) {
                            setState(() {
                              _enteredOtp = otp;
                              _showError = false;
                            });
                          },
                        ),
                        const SizedBox(height: AppDimensions.md),

                        // Error Text
                        if (_showError)
                          const Center(
                            child: AppText(
                              'Invalid verification code. Please check and try again.',
                              color: AppColors.errorLight,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        const SizedBox(height: AppDimensions.xl),

                        // Checklist Section
                        const AppText(
                          'PRE-RITUAL CHECKLIST',
                          fontSize: 10,
                          color: AppColors.grey,
                          fontWeight: FontWeight.bold,
                        ),
                        const SizedBox(height: AppDimensions.md),
                        CheckboxListTile(
                          title: const AppText(
                            'Location Verified',
                            fontWeight: FontWeight.w600,
                          ),
                          subtitle: const AppText(
                            'Arrived at customer\'s designated venue.',
                            fontSize: 11,
                          ),
                          value: _locationVerified,
                          activeColor: AppColors.primaryLight,
                          onChanged: (val) {
                            setState(() {
                              _locationVerified = val ?? false;
                            });
                          },
                          controlAffinity: ListTileControlAffinity.leading,
                          contentPadding: EdgeInsets.zero,
                        ),
                        CheckboxListTile(
                          title: const AppText(
                            'Materials Ready',
                            fontWeight: FontWeight.w600,
                          ),
                          subtitle: const AppText(
                            'All backup samagri items arranged and setup.',
                            fontSize: 11,
                          ),
                          value: _materialsReady,
                          activeColor: AppColors.primaryLight,
                          onChanged: (val) {
                            setState(() {
                              _materialsReady = val ?? false;
                            });
                          },
                          controlAffinity: ListTileControlAffinity.leading,
                          contentPadding: EdgeInsets.zero,
                        ),
                        const SizedBox(height: AppDimensions.xl),

                        // Submit Button
                        SizedBox(
                          width: double.infinity,
                          child: PrimaryButton(
                            text: 'Verify and Start Ritual',
                            gradientColors: AppColors.purpleGradient,
                            onPressed:
                                _enteredOtp.length == 4 &&
                                    _locationVerified &&
                                    _materialsReady
                                ? () => _onVerify(context, booking.otp)
                                : null,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget appbarHeader(BuildContext context) {
    return Container(
      height: 90,
      padding: const EdgeInsets.only(left: 16, right: 16, top: 30),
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
            child: Text(
              'Start Ritual',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
