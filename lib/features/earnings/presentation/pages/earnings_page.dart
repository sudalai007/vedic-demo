import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/di/injection_container.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_text.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/primary_button.dart';
import '../bloc/earnings_bloc.dart';
import '../event/earnings_event.dart';
import '../state/earnings_state.dart';

class EarningsPage extends StatelessWidget {
  const EarningsPage({super.key});

  void _showWithdrawDialog(BuildContext context, double currentBalance) {
    final TextEditingController amountController = TextEditingController();
    showDialog(
      context: context,
      builder: (diagContext) {
        return AlertDialog(
          title: const AppText(
            'Withdraw Earnings',
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                'Available Balance: ${NumberFormat.simpleCurrency(locale: 'en_IN', decimalDigits: 0).format(currentBalance)}',
                color: AppColors.grey,
              ),
              const SizedBox(height: AppDimensions.md),
              AppTextField(
                controller: amountController,
                labelText: 'Amount (INR)',
                keyboardType: TextInputType.number,
                prefixIcon: const Icon(
                  Icons.account_balance_wallet,
                  color: AppColors.grey,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(diagContext),
              child: const AppText('Cancel', color: AppColors.errorLight),
            ),
            PrimaryButton(
              text: 'Withdraw',
              gradientColors: AppColors.purpleGradient,
              onPressed: () {
                final amt = double.tryParse(amountController.text) ?? 0.0;
                if (amt > 0 && amt <= currentBalance) {
                  context.read<EarningsBloc>().add(RequestWithdrawalEvent(amt));
                  Navigator.pop(diagContext);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Withdrawal request of ₹${amt.toStringAsFixed(0)} processed successfully.',
                      ),
                      backgroundColor: AppColors.successLight,
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Invalid withdrawal amount.'),
                      backgroundColor: AppColors.errorLight,
                    ),
                  );
                }
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final currencyFormatter = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '₹',
      decimalDigits: 0,
    );

    return BlocProvider(
      create: (_) => sl<EarningsBloc>()..add(LoadEarningsEvent()),
      child: Scaffold(
        body: SafeArea(
          child: BlocConsumer<EarningsBloc, EarningsState>(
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
              if (state.status == EarningsStatus.loading) {
                return const Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                );
              }

              return Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.md,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: AppDimensions.md),
                          // Header title & period dropdown
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              AppText.headlineLarge('Earnings'),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: AppColors.grey.withValues(alpha: 0.3),
                                  ),
                                  borderRadius: BorderRadius.circular(
                                    AppDimensions.radiusSmall,
                                  ),
                                ),
                                child: const Row(
                                  children: [
                                    AppText(
                                      'This Month',
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    Icon(Icons.arrow_drop_down, size: 18),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppDimensions.lg),

                          // Total Net Balance Card
                          _buildBalanceCard(currencyFormatter, state),
                          const SizedBox(height: AppDimensions.lg),

                          // Services breakdown performance
                          AppText.titleLarge('Services Performance'),
                          const SizedBox(height: AppDimensions.md),
                          _buildPerformanceSection(state),
                          const SizedBox(height: AppDimensions.lg),

                          // Recent Transactions title
                          AppText.titleLarge('Recent Transactions'),
                          const SizedBox(height: AppDimensions.md),
                          _buildTransactionsList(currencyFormatter, state),
                        ],
                      ),
                    ),
                  ),
                  // Withdrawal Footer Button
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(AppDimensions.md),
                    decoration: BoxDecoration(
                      color: Theme.of(context).scaffoldBackgroundColor,
                      border: Border(
                        top: BorderSide(
                          color: Theme.of(
                            context,
                          ).dividerColor.withValues(alpha: 0.12),
                          width: 1,
                        ),
                      ),
                    ),
                    child: PrimaryButton(
                      text: 'Withdraw Earnings',
                      gradientColors: AppColors.purpleGradient,
                      onPressed: state.netBalance > 0
                          ? () => _showWithdrawDialog(context, state.netBalance)
                          : null,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildBalanceCard(
    NumberFormat currencyFormatter,
    EarningsState state,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppDimensions.lg),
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
          const AppText(
            'TOTAL NET BALANCE',
            fontSize: 10,
            color: AppColors.white70,
            fontWeight: FontWeight.bold,
          ),
          const SizedBox(height: AppDimensions.xs),
          AppText(
            currencyFormatter.format(state.netBalance),
            fontSize: 32,
            fontWeight: FontWeight.w900,
            color: AppColors.white,
          ),
          const SizedBox(height: 2),
          AppText(
            '+12% payout growth from last month',
            fontSize: 10,
            color: AppColors.green300,
            fontWeight: FontWeight.bold,
          ),
          const SizedBox(height: AppDimensions.lg),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildMiniBalanceDetail(
                'Total Credits',
                currencyFormatter.format(state.totalCredits),
                AppColors.green200,
              ),
              Container(width: 1, height: 28, color: AppColors.white24),
              _buildMiniBalanceDetail(
                'Total Withdrawn',
                currencyFormatter.format(state.totalWithdrawals),
                AppColors.orange200,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMiniBalanceDetail(String label, String value, Color color) {
    return Column(
      children: [
        AppText(label, fontSize: 9, color: AppColors.white60),
        const SizedBox(height: 2),
        AppText(value, fontSize: 15, fontWeight: FontWeight.bold, color: color),
      ],
    );
  }

  Widget _buildPerformanceSection(EarningsState state) {
    final creditsTotal = state.totalCredits > 0 ? state.totalCredits : 1.0;

    return AppCard(
      child: Column(
        children: state.serviceDistribution.entries.map((entry) {
          final percentage = entry.value / creditsTotal;
          Color barColor = AppColors.primary;
          if (entry.key.contains('Pooja')) barColor = AppColors.successLight;
          if (entry.key.contains('Griha')) barColor = AppColors.confirmedLight;
          if (entry.key.contains('Others')) barColor = AppColors.accentGold;

          return Padding(
            padding: const EdgeInsets.only(bottom: AppDimensions.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText.titleMedium(entry.key, fontWeight: FontWeight.bold),
                    Row(
                      children: [
                        AppText.bodyMedium(
                          NumberFormat.simpleCurrency(
                            locale: 'en_IN',
                            decimalDigits: 0,
                          ).format(entry.value),
                          fontWeight: FontWeight.bold,
                        ),
                        const SizedBox(width: 6),
                        AppText.bodySmall(
                          '(${(percentage * 100).toStringAsFixed(0)}%)',
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: AppDimensions.sm),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: percentage,
                    minHeight: 8,
                    backgroundColor: AppColors.grey.withValues(alpha: 0.15),
                    valueColor: AlwaysStoppedAnimation<Color>(barColor),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildTransactionsList(
    NumberFormat currencyFormatter,
    EarningsState state,
  ) {
    if (state.transactions.isEmpty) {
      return AppCard(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: AppDimensions.xl),
          child: const Column(
            children: [
              Icon(Icons.receipt_long, size: 48, color: AppColors.grey),
              SizedBox(height: AppDimensions.md),
              AppText('No transactions found.'),
            ],
          ),
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: state.transactions.length,
      separatorBuilder: (context, index) =>
          const SizedBox(height: AppDimensions.md),
      itemBuilder: (context, index) {
        final tx = state.transactions[index];
        final isWithdrawal = tx.isWithdrawal;

        return AppCard(
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppDimensions.sm),
                decoration: BoxDecoration(
                  color: isWithdrawal
                      ? AppColors.error.withValues(alpha: 0.08)
                      : AppColors.success.withValues(alpha: 0.08),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isWithdrawal ? Icons.arrow_upward : Icons.arrow_downward,
                  color: isWithdrawal
                      ? AppColors.errorLight
                      : AppColors.successLight,
                  size: 20,
                ),
              ),
              const SizedBox(width: AppDimensions.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText.titleMedium(tx.title, fontWeight: FontWeight.bold),
                    AppText.bodySmall(
                      DateFormat('dd MMM yyyy, hh:mm a').format(tx.date),
                    ),
                  ],
                ),
              ),
              AppText(
                '${isWithdrawal ? '-' : '+'}${currencyFormatter.format(tx.amount)}',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                  color: isWithdrawal
                      ? AppColors.errorLight
                      : AppColors.successLight,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
