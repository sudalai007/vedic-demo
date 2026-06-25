import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:vedic/core/widgets/appbar_action_button.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/widgets/app_avatar.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_text.dart';
import '../../../../core/widgets/status_badge.dart';
import '../bloc/bookings_bloc.dart';
import '../event/bookings_event.dart';
import '../state/bookings_state.dart';

class BookingsPage extends StatefulWidget {
  const BookingsPage({super.key});

  @override
  State<BookingsPage> createState() => _BookingsPageState();
}

class _BookingsPageState extends State<BookingsPage> {
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounceTimer;

  @override
  void initState() {
    super.initState();
    context.read<BookingsBloc>().add(LoadBookingsEvent());
  }

  @override
  void dispose() {
    _searchController.dispose();
    _debounceTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BookingsBloc, BookingsState>(
      builder: (context, state) {
        return Scaffold(
          body: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              _buildSliverAppBar(context, state),

              const SliverToBoxAdapter(child: SizedBox(height: 60)),

              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    children: [
                      _buildFilterTabs(context, state),

                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),

              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: _buildBookingsSliverList(context, state),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFilterTabs(BuildContext context, BookingsState state) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildChip(
            context,
            label: 'All',
            value: 'all',
            count: state.allCount,
            selected: state.statusFilter == 'all',
          ),
          const SizedBox(width: AppDimensions.sm),
          _buildChip(
            context,
            label: 'Pending',
            value: 'pending',
            count: state.pendingCount,
            selected: state.statusFilter == 'pending',
          ),
          const SizedBox(width: AppDimensions.sm),
          _buildChip(
            context,
            label: 'Confirmed',
            value: 'confirmed',
            count: state.confirmedCount,
            selected: state.statusFilter == 'confirmed',
          ),
          const SizedBox(width: AppDimensions.sm),
          _buildChip(
            context,
            label: 'Completed',
            value: 'completed',
            count: state.completedCount,
            selected: state.statusFilter == 'completed',
          ),
        ],
      ),
    );
  }

  Widget _buildChip(
    BuildContext context, {
    required String label,
    required String value,
    required int count,
    required bool selected,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Color fill = selected
        ? (isDark ? AppColors.primaryLight : AppColors.primary)
        : AppColors.transparent;

    Color border = selected
        ? AppColors.transparent
        : (isDark ? AppColors.dividerDark : AppColors.dividerLight);

    Color textColor = selected
        ? AppColors.white
        : (isDark ? AppColors.textDarkPrimary : AppColors.textLightPrimary);

    return InkWell(
      onTap: () {
        context.read<BookingsBloc>().add(FilterStatusChangedEvent(value));
      },
      borderRadius: BorderRadius.circular(AppDimensions.radiusCircular),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.md - 2,
          vertical: AppDimensions.sm,
        ),
        decoration: BoxDecoration(
          color: fill,
          borderRadius: BorderRadius.circular(AppDimensions.radiusCircular),
          border: Border.all(color: border, width: 1.2),
        ),
        child: Row(
          children: [
            AppText(
              label,
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: selected
                    ? AppColors.white24
                    : (isDark ? AppColors.dividerDark : AppColors.dividerLight),
                shape: BoxShape.circle,
              ),
              child: Text(
                '$count',
                style: TextStyle(
                  color: selected
                      ? AppColors.white
                      : (isDark
                            ? AppColors.textDarkSecondary
                            : AppColors.textLightSecondary),
                  fontWeight: FontWeight.w900,
                  fontSize: 9,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context, BookingsState state) {
    return SliverAppBar(
      pinned: true,
      expandedHeight: 110,
      backgroundColor: AppColors.primary,
      elevation: 0,
      clipBehavior: Clip.none, // Allow overflow
      automaticallyImplyLeading: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
      ),

      title: const AppText(
        "My Bookings",
        color: Colors.white,
        fontWeight: FontWeight.bold,
        fontSize: 22,
      ),

      actions: [
        AppbarActionButton(icon: Icons.search, color: AppColors.white),
        AppbarActionButton(
          icon: Icons.notifications_none_outlined,
          color: AppColors.white,
        ),
        const SizedBox(width: 16),
      ],

      flexibleSpace: Stack(
        clipBehavior: Clip.none,
        children: [
          /// Purple background
          Container(
            decoration: const BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
            ),
          ),

          /// Floating statistics card
          Positioned(
            left: 16,
            right: 16,
            bottom: -35,
            child: Material(
              elevation: 8,
              borderRadius: BorderRadius.circular(18),
              child: _buildStatsCard(state),
            ),
          ),
        ],
      ),
    );
  }

  // Widget _buildSliverAppBar(BuildContext context, BookingsState state) {
  //   return SliverAppBar(
  //     pinned: true,
  //     expandedHeight: 150,
  //     backgroundColor: AppColors.primary,
  //     elevation: 0,
  //     automaticallyImplyLeading: false,
  //     shape: const RoundedRectangleBorder(
  //       borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
  //     ),
  //     title: const AppText(
  //       "My Bookings",
  //       color: Colors.white,
  //       fontWeight: FontWeight.bold,
  //       fontSize: 22,
  //     ),
  //     actions: [
  //       AppbarActionButton(icon: Icons.search, color: AppColors.accentGold),

  //       AppbarActionButton(
  //         icon: Icons.notifications_none_outlined,
  //         color: AppColors.accentGold,
  //       ),

  //       const SizedBox(width: 16),
  //     ],

  //     flexibleSpace: Stack(
  //       children: [
  //         /// Floating Card
  //         Positioned(
  //           left: 16,
  //           right: 16,
  //           top: 118,
  //           child: IgnorePointer(
  //             ignoring: false,
  //             child: _buildStatsCard(state),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  Widget _buildStatDetailColumn(
    BuildContext context, {
    required String value,
    required String label,
    required Color valueColor,
  }) {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppText(
            value,
            fontSize: 22,
            fontWeight: FontWeight.w900,
            color: valueColor,
          ),
          const SizedBox(height: 2),
          AppText.bodySmall(label, fontWeight: FontWeight.bold),
        ],
      ),
    );
  }

  Widget _buildVerticalDivider(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: 1,
      height: 36,
      color: isDark ? AppColors.dividerDark : AppColors.dividerLight,
    );
  }

  Widget _buildBookingsSliverList(BuildContext context, BookingsState state) {
    if (state.status == BookingsStatus.loading) {
      return const SliverToBoxAdapter(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: AppDimensions.xl),
            child: CircularProgressIndicator(color: AppColors.primary),
          ),
        ),
      );
    }

    if (state.filteredBookings.isEmpty) {
      return SliverToBoxAdapter(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: AppDimensions.xxl),
            const Icon(Icons.search_off, size: 64, color: AppColors.grey),
            const SizedBox(height: AppDimensions.md),
            AppText.titleLarge('No Bookings Found'),
            const SizedBox(height: AppDimensions.sm),
            const AppText('Try adjusting your filters or search keywords.'),
            const SizedBox(height: AppDimensions.xxl),
          ],
        ),
      );
    }

    final currencyFormatter = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '₹',
      decimalDigits: 0,
    );

    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        final booking = state.filteredBookings[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: AppDimensions.md),
          child: AppCard(
            onTap: () async {
              await context.push('/booking/${booking.id}');
              if (context.mounted) {
                context.read<BookingsBloc>().add(LoadBookingsEvent());
              }
            },
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AppText.titleMedium(
                            booking.serviceName,
                            color: AppColors.bgDark,
                          ),
                          AppText.titleMedium(
                            currencyFormatter.format(booking.totalAmount),
                            color: AppColors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ],
                      ),
                      const SizedBox(height: AppDimensions.sm),
                      Row(
                        children: [
                          Expanded(
                            child: AppText.bodyMedium(
                              booking.customerName,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          StatusBadge(status: booking.status),
                        ],
                      ),
                      const SizedBox(height: AppDimensions.sm),
                      Row(
                        children: [
                          const Icon(
                            Icons.calendar_today_outlined,
                            size: 14,
                            color: AppColors.grey,
                          ),
                          const SizedBox(width: AppDimensions.sm),
                          Expanded(
                            child: AppText.bodySmall(
                              '${DateFormat('dd MMM yyyy').format(booking.date)} at ${booking.time} • ${booking.duration}',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      }, childCount: state.filteredBookings.length),
    );
  }

  Widget _buildStatsCard(BookingsState state) {
    return Material(
      elevation: 10,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        height: 80,
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            Expanded(
              child: _buildStatDetailColumn(
                context,
                value: "${state.allCount}",
                label: "Total",
                valueColor: AppColors.primary,
              ),
            ),

            _buildVerticalDivider(context),

            Expanded(
              child: _buildStatDetailColumn(
                context,
                value: "${state.completedCount}",
                label: "Completed",
                valueColor: AppColors.success,
              ),
            ),

            _buildVerticalDivider(context),

            Expanded(
              child: _buildStatDetailColumn(
                context,
                value: "${state.pendingCount}",
                label: "Pending",
                valueColor: AppColors.pending,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
