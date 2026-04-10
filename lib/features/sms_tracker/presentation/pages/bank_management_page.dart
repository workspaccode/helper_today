import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:helper_today/core/design_system/tokens/app_spacing.dart';

class BankManagementPage extends StatelessWidget {
  const BankManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final banks = [
      _BankInfo(
        name: 'AlRajhi Bank',
        senderId: 'AlRajhiBank',
        isActive: true,
        color: const Color(0xFF7B1FA2),
      ),
      _BankInfo(
        name: 'SNB - الأهلي',
        senderId: 'SNB',
        isActive: true,
        color: const Color(0xFF1565C0),
      ),
      _BankInfo(
        name: 'Alinma Bank',
        senderId: 'AlinmaBank',
        isActive: false,
        color: const Color(0xFF2E7D32),
      ),
      _BankInfo(
        name: 'Riyad Bank',
        senderId: 'RiyadBank',
        isActive: false,
        color: const Color(0xFFC62828),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Text(
          'إدارة البنوك',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
            color: theme.colorScheme.onSurface,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.base),
        children: [
          _buildInfoCard(context),
          const SizedBox(height: AppSpacing.lg),
          Text(
            'البنوك المدعومة',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: AppSpacing.base),
          ...banks.map((bank) => _BankCard(bank: bank)),
          const SizedBox(height: AppSpacing.xl),
          _buildTestSection(context),
        ],
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            colorScheme.secondaryContainer.withValues(alpha: 0.5),
            colorScheme.secondaryContainer.withValues(alpha: 0.2)
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: colorScheme.surface,
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            ),
            child: Icon(Icons.account_balance, color: colorScheme.secondary),
          ),
          const SizedBox(width: AppSpacing.base),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'مزامنة البنوك',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: colorScheme.onSurface,
                  ),
                ),
                Text(
                  'قم بتفعيل البنوك لقراءة رسائلها تلقائياً',
                  style: TextStyle(
                    color: colorScheme.onSurfaceVariant,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTestSection(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'اختبار الربط',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: AppSpacing.base),
        Container(
          padding: const EdgeInsets.all(AppSpacing.base),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            border: Border.all(color: colorScheme.outline),
          ),
          child: Column(
            children: [
              ListTile(
                leading: Icon(Icons.sync, color: colorScheme.primary),
                title: const Text('مزامنة الرسائل'),
                subtitle: const Text('جلب آخر 50 رسالة'),
                trailing: FilledButton(
                  onPressed: () {},
                  child: const Text('مزامنة'),
                ),
              ),
              const Divider(),
              ListTile(
                leading: Icon(Icons.verified, color: colorScheme.tertiary),
                title: const Text('اختبار النمط'),
                subtitle: const Text('التحقق من قراءة المبالغ'),
                trailing: TextButton(
                  onPressed: () {},
                  child: const Text('اختبار'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _BankInfo {
  final String name;
  final String senderId;
  final bool isActive;
  final Color color;

  _BankInfo({
    required this.name,
    required this.senderId,
    required this.isActive,
    required this.color,
  });
}

class _BankCard extends StatefulWidget {
  final _BankInfo bank;

  const _BankCard({required this.bank});

  @override
  State<_BankCard> createState() => _BankCardState();
}

class _BankCardState extends State<_BankCard> {
  late bool isActive;

  @override
  void initState() {
    super.initState();
    isActive = widget.bank.isActive;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.base),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(
          color: isActive
              ? widget.bank.color.withValues(alpha: 0.5)
              : colorScheme.outline,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.base),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: widget.bank.color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              ),
              child: Center(
                child: Text(
                  widget.bank.name.substring(0, 1),
                  style: TextStyle(
                    color: widget.bank.color,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.base),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.bank.name,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  Text(
                    widget.bank.senderId,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                  ),
                ],
              ),
            ),
            Switch(
              value: isActive,
              onChanged: (value) => setState(() => isActive = value),
              activeThumbColor: widget.bank.color,
            ),
          ],
        ),
      ),
    );
  }
}
