import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:helper_today/core/design_system/tokens/app_colors.dart';
import 'package:helper_today/core/design_system/tokens/app_spacing.dart';
import 'package:helper_today/features/plans/domain/entities/user_plan_entity.dart';
import 'package:helper_today/features/plans/presentation/cubit/plan_cubit.dart';

class PlanSelectionPage extends StatelessWidget {
  const PlanSelectionPage({super.key, this.onComplete});
  final VoidCallback? onComplete;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('اختر خطتك')),
      body: BlocBuilder<PlanCubit, PlanState>(
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(AppSpacing.base),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'كيف تريد استخدام التطبيق؟',
                  style: Theme.of(context).textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.xxl),
                _PlanCard(
                  title: 'خطة عادية',
                  subtitle: 'إدارة المصروفات المحلية بالريال السعودي',
                  icon: Icons.home_outlined,
                  color: AppColors.primary,
                  features: const [
                    'متابعة الطلبات اليومية',
                    'فواتير بالريال السعودي',
                    'إحصائيات شهرية',
                    'قراءة رسائل البنوك',
                  ],
                  onTap: () => _selectPlan(
                    context,
                    PlanType.normal,
                    'SAR',
                  ),
                ),
                const SizedBox(height: AppSpacing.base),
                _PlanCard(
                  title: 'خطة المغترب',
                  subtitle: 'دعم متعدد العملات والتحويلات الدولية',
                  icon: Icons.flight_outlined,
                  color: AppColors.secondary,
                  features: const [
                    'دعم متعدد العملات',
                    'متابعة التحويلات الدولية',
                    'حد شهري للمصروفات',
                    'إحصائيات بالعملات',
                  ],
                  onTap: () => _selectPlan(
                    context,
                    PlanType.expat,
                    'USD',
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _selectPlan(
    BuildContext context,
    PlanType type,
    String currency,
  ) async {
    await context.read<PlanCubit>().switchPlan(
          planType: type,
          monthlyBudget: 5000.0,
          currency: currency,
        );
    onComplete?.call();
  }
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.features,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final List<String> features;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Card(
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.1),
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusMd),
                      ),
                      child: Icon(icon, color: color, size: 28),
                    ),
                    const SizedBox(width: AppSpacing.base),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          Text(
                            subtitle,
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                  color: AppColors.textSecondary,
                                ),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.chevron_right, color: color),
                  ],
                ),
                const SizedBox(height: AppSpacing.base),
                ...features.map(
                  (f) => Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: AppSpacing.xxs,
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.check_circle, color: color, size: 16),
                        const SizedBox(width: AppSpacing.sm),
                        Text(
                          f,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
}
