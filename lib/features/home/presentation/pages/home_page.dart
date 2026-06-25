import 'package:flutter/cupertino.dart';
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
import '../../../../core/widgets/primary_button.dart';
import '../bloc/home_bloc.dart';
import '../event/home_event.dart';
import '../state/home_state.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<HomeBloc>()..add(LoadHomeDataEvent()),
      child: Scaffold(
        body: BlocConsumer<HomeBloc, HomeState>(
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
            if (state.status == HomeStatus.loading) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              );
            }

            if (state.status == HomeStatus.error) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 48,
                      color: AppColors.error,
                    ),
                    const SizedBox(height: AppDimensions.md),
                    const AppText('Failed to load dashboard data.'),
                    const SizedBox(height: AppDimensions.md),
                    PrimaryButton(
                      text: 'Retry',
                      onPressed: () =>
                          context.read<HomeBloc>().add(LoadHomeDataEvent()),
                    ),
                  ],
                ),
              );
            }

            return RefreshIndicator(
              onRefresh: () async {
                context.read<HomeBloc>().add(LoadHomeDataEvent());
              },
              color: AppColors.primary,
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  _buildSliverAppBar(context, state),
                  SliverPadding(
                    padding: const EdgeInsets.all(AppDimensions.md),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        // 2. Today's Overview Title
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            AppText.titleLarge('Today\'s Overview'),
                            GestureDetector(
                              onTap: () {
                                // Navigate to Bookings tab branch
                                context.go('/bookings');
                              },
                              child: AppText.bodyMedium(
                                'View All',
                                color: AppColors.primaryLight,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppDimensions.sm),

                        // 3. Stats Grid
                        _buildStatsGrid(state),
                        const SizedBox(height: AppDimensions.lg),

                        // 4. New Booking Requests Header
                        Row(
                          children: [
                            const Icon(
                              Icons.local_fire_department,
                              size: 24,
                              color: AppColors.accentGold,
                            ),
                            const SizedBox(width: 5),
                            AppText.titleLarge('New Booking Requests'),
                            if (state.pendingRequests.isNotEmpty) ...{
                              const SizedBox(width: 5),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primaryDark,
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: AppText.bodySmall(
                                  '${state.pendingRequests.length} pending',
                                  color: AppColors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            },
                          ],
                        ),
                        const SizedBox(height: AppDimensions.sm),

                        // 5. Requests list
                        _buildRequestsList(context, state),

                        const SizedBox(height: AppDimensions.lg),

                        // 6. Today's Muhurtha
                        _buildMuhurthaCard(),
                      ]),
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

  Widget _buildSliverAppBar(BuildContext context, HomeState state) {
    return SliverAppBar(
      pinned: true,
      expandedHeight: 160,
      backgroundColor: AppColors.primary,
      automaticallyImplyLeading: false,
      elevation: 4,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
      ),

      title: Row(
        children: [
          const Icon(Icons.back_hand_sharp, color: AppColors.accentGold),
          const SizedBox(width: 5),
          const Text(
            "Namaste,",
            style: TextStyle(color: Colors.white70, fontSize: 12),
          ),

          const SizedBox(width: 4),

          const Text(
            "Pandit Iyer",
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),

      actions: [
        AppbarActionButton(
          color: AppColors.accentGold,
          icon: Icons.notifications,
        ),
        AppbarActionButton(
          color: AppColors.white,
          text: "P",
          backgroundColor: AppColors.accentGold,
        ),

        const SizedBox(width: 10),
      ],

      flexibleSpace: FlexibleSpaceBar(
        collapseMode: CollapseMode.parallax,

        background: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, kToolbarHeight + 10, 16, 16),

            child: Container(
              height: 80,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: AppColors.white38,
                borderRadius: BorderRadius.circular(12),
              ),

              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const AppText(
                          "Namaste, Pandit Iyer",
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.white,
                        ),

                        const SizedBox(height: 4),

                        Row(
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: state.isAvailable
                                    ? AppColors.successLight
                                    : AppColors.grey,
                                shape: BoxShape.circle,
                              ),
                            ),

                            const SizedBox(width: 8),

                            AppText.bodySmall(
                              state.isAvailable
                                  ? "Available for Bookings"
                                  : "Unavailable",
                              color: AppColors.white70,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  CupertinoSwitch(
                    value: state.isAvailable,
                    onChanged: (bool value) {
                      context.read<HomeBloc>().add(
                        ToggleAvailabilityEvent(value),
                      );
                    },
                    activeTrackColor: AppColors.successLight,
                    inactiveTrackColor: AppColors.grey.withOpacity(0.4),
                    thumbColor: AppColors.white,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatsGrid(HomeState state) {
    final formatter = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '₹',
      decimalDigits: 0,
    );

    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: AppDimensions.md,
      mainAxisSpacing: AppDimensions.md,
      childAspectRatio: 1.45,
      children: [
        _buildStatCard(
          title: 'Total Bookings',
          value: '${state.totalBookingsCount}',
          subtitle: '+5% up from last week',
          gradient: AppColors.totalBookingsGradient,
        ),
        _buildStatCard(
          title: 'Pending Bookings',
          value: '${state.pendingBookingsCount}',
          subtitle: 'Awaiting Action',
          gradient: AppColors.pendingBookingsGradient,
        ),
        _buildStatCard(
          title: 'Completed Bookings',
          value: '${state.completedBookingsCount}',
          subtitle: 'Delivered services',
          gradient: AppColors.completedBookingsGradient,
        ),
        _buildStatCard(
          title: 'Total Earnings',
          value: formatter.format(state.totalEarnings),
          subtitle: '+12% from last month',
          gradient: AppColors.totalEarningsGradient,
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required String subtitle,
    required List<Color> gradient,
  }) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.md),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
        boxShadow: const [
          BoxShadow(
            color: AppColors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppText.bodySmall(
            title,
            color: AppColors.white70,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                value,
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.white,
              ),
              const SizedBox(height: 2),
              AppText(
                subtitle,
                fontSize: 9,
                color: AppColors.white60,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMuhurthaCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppDimensions.md),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: AppColors.splashGradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
        boxShadow: const [
          BoxShadow(
            color: AppColors.black12,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AppText(
            'TODAY\'S MUHURTHA',
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: AppColors.white,
          ),
          const SizedBox(height: 4),
          const AppText(
            '11:45 AM - 12:32 PM',
            fontSize: 26,
            fontWeight: FontWeight.w900,
            color: AppColors.orange200,
          ),
          const SizedBox(height: 4),
          AppText(
            'Good time to start new rituals/business',
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: AppColors.white60,
          ),
        ],
      ),
    );
  }

  Widget _buildRequestsList(BuildContext context, HomeState state) {
    if (state.pendingRequests.isEmpty) {
      return AppCard(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: AppDimensions.xl),
          child: Column(
            children: [
              const Icon(
                Icons.check_circle_outline,
                size: 48,
                color: AppColors.grey,
              ),
              const SizedBox(height: AppDimensions.md),
              AppText.bodyMedium('All caught up! No pending requests.'),
            ],
          ),
        ),
      );
    }

    final currencyFormatter = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '₹',
      decimalDigits: 0,
    );

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: state.pendingRequests.length,
      separatorBuilder: (context, index) =>
          const SizedBox(height: AppDimensions.md),
      itemBuilder: (context, index) {
        final request = state.pendingRequests[index];
        return AppCard(
          onTap: () {
            context.push('/booking/${request.id}');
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
                    request.customerName[0],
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
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppText.titleMedium(request.customerName),
                              // Row(
                              //   children: [

                              //     const SizedBox(width: 4),
                              //     AppText.bodySmall("New booking"),
                              //   ],
                              // ),
                            ],
                          ),
                        ),
                        AppText.titleLarge(
                          currencyFormatter.format(request.totalAmount),
                          color: AppColors.black,
                        ),
                      ],
                    ),

                    //   const SizedBox(height: AppDimensions.md),
                    Row(
                      children: [
                        const Icon(
                          Icons.local_fire_department,
                          size: 14,
                          color: AppColors.accentGold,
                        ),
                        const SizedBox(width: AppDimensions.xs),
                        Expanded(
                          child: AppText.bodyMedium(
                            '${request.serviceName} • ${request.duration}',
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppDimensions.xs),
                    Row(
                      children: [
                        const Icon(
                          Icons.calendar_today_outlined,
                          size: 16,
                          color: AppColors.grey,
                        ),
                        const SizedBox(width: AppDimensions.sm),
                        AppText.bodySmall(
                          '${DateFormat('dd MMM yyyy').format(request.date)} at ${request.time}',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
