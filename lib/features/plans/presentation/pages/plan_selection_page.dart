import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:helper_today/core/design_system/tokens/app_spacing.dart';
import 'package:helper_today/features/plans/domain/entities/user_plan_entity.dart';
import 'package:helper_today/features/plans/presentation/cubit/plan_cubit.dart';
import 'package:helper_today/features/settings/domain/repositories/settings_repository.dart';

class PlanSelectionPage extends StatelessWidget {
  const PlanSelectionPage({super.key, this.onComplete});
  final VoidCallback? onComplete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: BlocBuilder<PlanCubit, PlanState>(
        builder: (context, state) {
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: AppSpacing.xxl),
                  Text(
                    'اختر خطتك',
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: theme.colorScheme.onSurface,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    'كيف تريد استخدام التطبيق؟',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  Expanded(
                    child: _PlanCard(
                      title: 'خطة عادية',
                      subtitle: 'إدارة المصروفات المحلية',
                      description: 'مثالي للاستخدام اليومي بالريال السعودي',
                      icon: Icons.home_outlined,
                      color: theme.colorScheme.primary,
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
                  ),
                  const SizedBox(height: AppSpacing.base),
                  Expanded(
                    child: _PlanCard(
                      title: 'خطة المغترب',
                      subtitle: 'دعم متعدد العملات',
                      description: 'للتحويلات الدولية والعملات المختلفة',
                      icon: Icons.flight_outlined,
                      color: theme.colorScheme.secondary,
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
                  ),
                  const SizedBox(height: AppSpacing.base),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: theme.colorScheme.onSurfaceVariant,
                        side: BorderSide(color: theme.colorScheme.outline),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusLg),
                        ),
                      ),
                      onPressed: () => _skipPlan(context),
                      child: Text(
                        'تخطي للآن',
                        style: theme.textTheme.titleMedium,
                      ),
                    ),
                  ),
                ],
              ),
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

    final settingsRepo = context.read<SettingsRepository>();
    await settingsRepo.setPlanSelected(true);
    await settingsRepo
        .setPlanType(type == PlanType.normal ? 'normal' : 'expat');
    await settingsRepo.setMonthlyBudget(5000.0);

    if (context.mounted) {
      context.go('/onboarding/permissions');
    }
  }

  Future<void> _skipPlan(BuildContext context) async {
    final settingsRepo = context.read<SettingsRepository>();
    await settingsRepo.setPlanSelected(true);
    if (context.mounted) {
      context.go('/onboarding/permissions');
    }
  }
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({
    required this.title,
    required this.subtitle,
    this.description,
    required this.icon,
    required this.color,
    required this.features,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final String? description;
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
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          Text(
                            subtitle,
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurfaceVariant,
                                    ),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.chevron_right, color: color),
                  ],
                ),
                if (description != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    description!,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
                ],
                const SizedBox(height: AppSpacing.base),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: features
                          .map(
                            (f) => Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: AppSpacing.xxs,
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.check_circle,
                                      color: color, size: 16),
                                  const SizedBox(width: AppSpacing.sm),
                                  Text(
                                    f,
                                    style:
                                        Theme.of(context).textTheme.bodyMedium,
                                  ),
                                ],
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
}
