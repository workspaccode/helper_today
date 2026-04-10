import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:helper_today/core/design_system/tokens/app_spacing.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: TextField(
          controller: _searchController,
          autofocus: true,
          decoration: InputDecoration(
            hintText: 'ابحث في الطلبات والفواتير...',
            hintStyle: TextStyle(color: colorScheme.onSurfaceVariant),
            border: InputBorder.none,
            prefixIcon: Icon(Icons.search, color: colorScheme.onSurfaceVariant),
            suffixIcon: _searchQuery.isNotEmpty
                ? IconButton(
                    icon:
                        Icon(Icons.clear, color: colorScheme.onSurfaceVariant),
                    onPressed: () {
                      _searchController.clear();
                      setState(() => _searchQuery = '');
                    },
                  )
                : null,
          ),
          style: TextStyle(color: colorScheme.onSurface),
          onChanged: (value) => setState(() => _searchQuery = value),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body:
          _searchQuery.isEmpty ? _buildRecentSearches() : _buildSearchResults(),
    );
  }

  Widget _buildRecentSearches() {
    final colorScheme = Theme.of(context).colorScheme;
    final recentSearches = [
      'طلبات الشهر الحالي',
      'فواتير مدفوعة',
      'مصاريف البقالة',
    ];

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.base),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'عمليات البحث الأخيرة',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: colorScheme.onSurface,
                ),
          ),
          const SizedBox(height: AppSpacing.base),
          ...recentSearches.map((search) => _SearchHistoryItem(
                query: search,
                onTap: () {
                  _searchController.text = search;
                  setState(() => _searchQuery = search);
                },
              )),
          const SizedBox(height: AppSpacing.xl),
          Text(
            'تصنيفات سريعة',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: colorScheme.onSurface,
                ),
          ),
          const SizedBox(height: AppSpacing.base),
          Wrap(
            spacing: AppSpacing.base,
            runSpacing: AppSpacing.base,
            children: [
              _FilterChip(label: 'طلبات معلقة', color: colorScheme.secondary),
              _FilterChip(label: 'طلبات مدفوعة', color: colorScheme.primary),
              _FilterChip(label: 'فواتير', color: colorScheme.secondary),
              _FilterChip(label: 'رسائل بنكية', color: colorScheme.tertiary),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResults() {
    return ListView.builder(
      padding: const EdgeInsets.all(AppSpacing.base),
      itemCount: 0,
      itemBuilder: (context, index) {
        return const SizedBox.shrink();
      },
    );
  }
}

class _SearchHistoryItem extends StatelessWidget {
  final String query;
  final VoidCallback onTap;

  const _SearchHistoryItem({
    required this.query,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return ListTile(
      leading: Icon(Icons.history, color: colorScheme.onSurfaceVariant),
      title: Text(
        query,
        style: TextStyle(color: colorScheme.onSurface),
      ),
      trailing: Icon(Icons.arrow_forward_ios,
          size: 16, color: colorScheme.onSurfaceVariant),
      onTap: onTap,
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final Color color;

  const _FilterChip({
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(
        label,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w500,
        ),
      ),
      backgroundColor: color.withValues(alpha: 0.1),
      side: BorderSide.none,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      ),
    );
  }
}
