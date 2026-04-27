import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:helper_today/app/di/injection.dart';
import 'package:helper_today/core/design_system/tokens/app_spacing.dart';
import 'package:helper_today/core/services/receipt_ocr_service.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

class ScanReceiptPage extends StatefulWidget {
  const ScanReceiptPage({super.key});

  @override
  State<ScanReceiptPage> createState() => _ScanReceiptPageState();
}

class _ScanReceiptPageState extends State<ScanReceiptPage> {
  final _ocr = getIt<ReceiptOcrService>();
  final _picker = ImagePicker();

  File? _image;
  OcrResult? _result;
  bool _scanning = false;
  String? _error;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'مسح إيصال',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildImageArea(theme),
            const SizedBox(height: AppSpacing.lg),
            _buildPickButtons(),
            if (_scanning) ...[
              const SizedBox(height: AppSpacing.xl),
              const Center(child: CircularProgressIndicator()),
              const SizedBox(height: AppSpacing.sm),
              Center(
                child: Text('جارٍ استخراج البيانات...',
                    style: theme.textTheme.bodyMedium),
              ),
            ],
            if (_error != null) ...[
              const SizedBox(height: AppSpacing.base),
              _buildErrorCard(theme),
            ],
            if (_result != null && !_scanning) ...[
              const SizedBox(height: AppSpacing.lg),
              _buildResultCard(theme),
              const SizedBox(height: AppSpacing.lg),
              _buildCreateOrderButton(context),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildImageArea(ThemeData theme) {
    return Container(
      height: 220,
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.3),
          width: 2,
          style: _image == null ? BorderStyle.solid : BorderStyle.none,
        ),
      ),
      child: _image != null
          ? ClipRRect(
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              child: Image.file(_image!, fit: BoxFit.cover),
            )
          : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.receipt_long_outlined,
                    size: 56,
                    color: theme.colorScheme.onSurfaceVariant),
                const SizedBox(height: AppSpacing.base),
                Text(
                  'اختر صورة الإيصال',
                  style: theme.textTheme.bodyLarge?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant),
                ),
              ],
            ),
    );
  }

  Widget _buildPickButtons() {
    return Row(
      children: [
        Expanded(
          child: FilledButton.icon(
            onPressed: _scanning ? null : () => _pickImage(ImageSource.camera),
            icon: const Icon(Icons.camera_alt_outlined),
            label: const Text('كاميرا'),
          ),
        ),
        const SizedBox(width: AppSpacing.base),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: _scanning ? null : () => _pickImage(ImageSource.gallery),
            icon: const Icon(Icons.photo_library_outlined),
            label: const Text('المعرض'),
          ),
        ),
      ],
    );
  }

  Widget _buildErrorCard(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.base),
      decoration: BoxDecoration(
        color: theme.colorScheme.error.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline, color: theme.colorScheme.error),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(_error!,
                style: TextStyle(color: theme.colorScheme.error)),
          ),
        ],
      ),
    );
  }

  Widget _buildResultCard(ThemeData theme) {
    final result = _result!;
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.auto_awesome, color: colorScheme.primary, size: 20),
              const SizedBox(width: AppSpacing.sm),
              Text(
                'البيانات المستخرجة',
                style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.base),
          const Divider(),
          const SizedBox(height: AppSpacing.sm),
          if (result.merchantName != null)
            _buildResultRow(
              theme, Icons.store_outlined, 'المتجر', result.merchantName!),
          if (result.amount != null)
            _buildResultRow(
              theme,
              Icons.attach_money,
              'المبلغ',
              '${result.amount!.toStringAsFixed(2)} ر.س',
              highlight: true,
            ),
          if (result.date != null)
            _buildResultRow(
              theme,
              Icons.calendar_today,
              'التاريخ',
              DateFormat('EEEE، d MMMM yyyy', 'ar').format(result.date!),
            ),
          if (!result.hasAmount)
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.sm),
              child: Text(
                'لم يتم استخراج مبلغ. يمكنك إدخاله يدوياً.',
                style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildResultRow(
    ThemeData theme,
    IconData icon,
    String label,
    String value, {
    bool highlight = false,
  }) {
    final colorScheme = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            ),
            child: Icon(icon, size: 16, color: colorScheme.primary),
          ),
          const SizedBox(width: AppSpacing.base),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant)),
              Text(
                value,
                style: highlight
                    ? theme.textTheme.titleMedium?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.w700)
                    : theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCreateOrderButton(BuildContext context) {
    return FilledButton.icon(
      onPressed: () => _navigateToOrderForm(context),
      icon: const Icon(Icons.add),
      label: const Text(
        'إنشاء طلب من هذا الإيصال',
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
      style: FilledButton.styleFrom(
        minimumSize: const Size(double.infinity, 56),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        ),
      ),
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final picked = await _picker.pickImage(
        source: source,
        imageQuality: 90,
        maxWidth: 1800,
      );
      if (picked == null) return;

      setState(() {
        _image = File(picked.path);
        _result = null;
        _error = null;
        _scanning = true;
      });

      final result = await _ocr.scanImage(_image!);
      if (mounted) {
        setState(() {
          _result = result;
          _scanning = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _scanning = false;
          _error = 'فشل المسح: ${e.toString()}';
        });
      }
    }
  }

  void _navigateToOrderForm(BuildContext context) {
    final result = _result;
    if (result == null) return;

    // Pass OCR data as query params to order form
    final params = <String, String>{};
    if (result.merchantName != null) params['title'] = result.merchantName!;
    if (result.amount != null) params['amount'] = result.amount.toString();
    if (result.date != null) {
      params['date'] = result.date!.toIso8601String();
    }

    final query = params.entries.map((e) => '${e.key}=${Uri.encodeComponent(e.value)}').join('&');
    context.push('/orders/new${query.isNotEmpty ? '?$query' : ''}');
  }
}
