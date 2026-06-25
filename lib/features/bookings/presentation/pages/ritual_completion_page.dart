import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/di/injection_container.dart';
import '../../../../core/widgets/app_avatar.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_text.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/primary_button.dart';
import '../bloc/booking_details_bloc.dart';
import '../event/booking_details_event.dart';
import '../state/booking_details_state.dart';

class RitualCompletionPage extends StatefulWidget {
  final String bookingId;

  const RitualCompletionPage({super.key, required this.bookingId});

  @override
  State<RitualCompletionPage> createState() => _RitualCompletionPageState();
}

class _RitualCompletionPageState extends State<RitualCompletionPage> {
  final TextEditingController _durationController = TextEditingController(
    text: '105',
  ); // Default elapsed (1 hr 45 min)
  bool _confirmCheck = true;

  void _onComplete(BuildContext context) {
    final mins = int.tryParse(_durationController.text) ?? 105;

    // Complete ritual (updates DB status and registers credit payment log)
    context.read<BookingDetailsBloc>().add(CompleteRitualDetailsEvent(mins));

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Ritual marked as completed! Payment credited.'),
        backgroundColor: AppColors.successLight,
      ),
    );

    // Navigate back to Dashboard Home
    context.go('/home');
  }

  @override
  void dispose() {
    _durationController.dispose();
    super.dispose();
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
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => context.pop(),
          ),
          title: const AppText(
            'End Ritual',
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
          centerTitle: true,
        ),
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
              padding: const EdgeInsets.all(AppDimensions.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Service Brief Card
                  AppCard(
                    backgroundColor: AppColors.primary.withValues(alpha: 0.05),
                    borderColor: AppColors.primaryLight.withValues(alpha: 0.2),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppText(
                              'SERVICE DELIVERED',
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

                  // Title Section
                  AppText.titleLarge(
                    'Ritual Completed',
                    fontWeight: FontWeight.bold,
                  ),
                  const SizedBox(height: AppDimensions.sm),
                  const AppText(
                    'Confirm the final elapsed duration and ritual details to submit for verification and process payment.',
                    color: AppColors.grey,
                  ),
                  const SizedBox(height: AppDimensions.xl),

                  // Duration Input
                  AppTextField(
                    controller: _durationController,
                    labelText: 'Actual Duration (Minutes)',
                    keyboardType: TextInputType.number,
                    prefixIcon: const Icon(Icons.timer, color: AppColors.grey),
                  ),
                  const SizedBox(height: AppDimensions.md),
                  AppText.bodySmall(
                    'Customer was estimated: ${booking.duration}. Set actual elapsed time above.',
                    color: AppColors.grey,
                  ),
                  const SizedBox(height: AppDimensions.xl),

                  // Customer Summary Info Card
                  AppCard(
                    child: Row(
                      children: [
                        AppAvatar(name: booking.customerName, radius: 18),
                        const SizedBox(width: AppDimensions.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppText.bodyMedium(
                                booking.customerName,
                                fontWeight: FontWeight.bold,
                              ),
                              AppText.bodySmall(
                                'Location: ${booking.location.split(',').first}',
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.check_circle,
                          color: AppColors.successLight,
                          size: 20,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppDimensions.xl),

                  // Confirm check
                  CheckboxListTile(
                    title: const AppText(
                      'I confirm the ritual is successfully complete',
                      fontWeight: FontWeight.w600,
                    ),
                    subtitle: const AppText(
                      'By completing, you authorize the charge and payment release.',
                      fontSize: 11,
                    ),
                    value: _confirmCheck,
                    activeColor: AppColors.primaryLight,
                    onChanged: (val) {
                      setState(() {
                        _confirmCheck = val ?? false;
                      });
                    },
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                  ),
                  const SizedBox(height: AppDimensions.xl),

                  // End Button
                  SizedBox(
                    width: double.infinity,
                    child: PrimaryButton(
                      text: 'Complete Ritual & Release Funds',
                      gradientColors: AppColors.accentGreenGradient,
                      onPressed:
                          _confirmCheck && _durationController.text.isNotEmpty
                          ? () => _onComplete(context)
                          : null,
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
}
