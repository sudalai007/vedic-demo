import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_text.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/secondary_button.dart';

class SubscriptionPage extends StatelessWidget {
  const SubscriptionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: const AppText(
          'Membership Plans',
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppDimensions.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Icon(Icons.stars, color: AppColors.accentGold, size: 64),
              const SizedBox(height: AppDimensions.md),
              AppText.headlineMedium('Upgrade Your Sacred Journey'),
              const SizedBox(height: AppDimensions.sm),
              const AppText(
                'Reach more devotees, reduce commissions, and amplify your service.',
                textAlign: TextAlign.center,
                color: AppColors.grey,
              ),
              const SizedBox(height: AppDimensions.xl),

              // Plan 1: Sacred Basic
              _buildBasicPlan(context),
              const SizedBox(height: AppDimensions.lg),

              // Plan 2: Sacred Pro (Featured / Most Popular)
              _buildProPlan(context),
              const SizedBox(height: AppDimensions.lg),

              // Plan 3: Sacred Elite
              _buildElitePlan(context),
              const SizedBox(height: AppDimensions.xl),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBasicPlan(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppText.titleLarge('Sacred Basic', fontWeight: FontWeight.bold),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.grey.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const AppText(
                  'CURRENT PLAN',
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.sm),
          AppText.headlineLarge('Free', color: AppColors.primaryLight),
          const SizedBox(height: AppDimensions.md),
          const Divider(),
          const SizedBox(height: AppDimensions.md),
          _buildPlanFeature(Icons.check, 'Up to 10 bookings/month'),
          _buildPlanFeature(Icons.check, '10% platform commission fee'),
          _buildPlanFeature(Icons.check, 'Basic profile directory listing'),
          const SizedBox(height: AppDimensions.lg),
          SizedBox(
            width: double.infinity,
            child: SecondaryButton(text: 'Active', onPressed: () {}),
          ),
        ],
      ),
    );
  }

  Widget _buildProPlan(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
        gradient: const LinearGradient(
          colors: AppColors.purpleGradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: const [
          BoxShadow(
            color: AppColors.black12,
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: AppCard(
        backgroundColor: AppColors.transparent,
        borderColor: AppColors.transparent,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const AppText(
                  'Sacred Pro',
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.white,
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.accentGold,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    'MOST POPULAR',
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.sm),
            const AppText(
              '₹999 / month',
              fontSize: 28,
              fontWeight: FontWeight.w900,
              color: AppColors.white,
            ),
            const SizedBox(height: AppDimensions.md),
            const Divider(color: AppColors.white24),
            const SizedBox(height: AppDimensions.md),
            _buildPlanFeature(
              Icons.check,
              'Unlimited monthly bookings',
              color: AppColors.white,
              iconColor: AppColors.accentGold,
            ),
            _buildPlanFeature(
              Icons.check,
              'Only 5% platform commission fee',
              color: AppColors.white,
              iconColor: AppColors.accentGold,
            ),
            _buildPlanFeature(
              Icons.check,
              'Featured profile & priority searches',
              color: AppColors.white,
              iconColor: AppColors.accentGold,
            ),
            _buildPlanFeature(
              Icons.check,
              '24/7 dedicated support priority lines',
              color: AppColors.white,
              iconColor: AppColors.accentGold,
            ),
            const SizedBox(height: AppDimensions.lg),
            SizedBox(
              width: double.infinity,
              child: PrimaryButton(
                text: 'Upgrade to Pro',
                gradientColors: AppColors.goldGradient,
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Payment process simulated. Upgraded to Pro!',
                      ),
                      backgroundColor: AppColors.successLight,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildElitePlan(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppText.titleLarge('Sacred Elite', fontWeight: FontWeight.bold),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.accentGold.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const AppText(
                  'PREMIUM',
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                  color: AppColors.accentGold,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.sm),
          AppText.headlineLarge(
            '₹2,499 / month',
            color: AppColors.primaryLight,
          ),
          const SizedBox(height: AppDimensions.md),
          const Divider(),
          const SizedBox(height: AppDimensions.md),
          _buildPlanFeature(Icons.check, 'Everything in Pro tier benefits'),
          _buildPlanFeature(Icons.check, 'Only 1% platform commission fee'),
          _buildPlanFeature(Icons.check, 'Dedicated personal account manager'),
          _buildPlanFeature(
            Icons.check,
            'Verified Member badge & promo features',
          ),
          const SizedBox(height: AppDimensions.lg),
          SizedBox(
            width: double.infinity,
            child: PrimaryButton(
              text: 'Upgrade to Elite',
              gradientColors: AppColors.purpleGradient,
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Payment process simulated. Upgraded to Elite!',
                    ),
                    backgroundColor: AppColors.successLight,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanFeature(
    IconData icon,
    String text, {
    Color? color,
    Color? iconColor,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.sm),
      child: Row(
        children: [
          Icon(icon, size: 18, color: iconColor ?? AppColors.primaryLight),
          const SizedBox(width: AppDimensions.sm),
          Expanded(
            child: AppText(
              text,
              style: TextStyle(color: color, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}
