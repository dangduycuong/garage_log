import 'package:material_ui/material_ui.dart';
import 'package:garage_log/core/utils/currency_formatter.dart';
import 'package:garage_log/l10n/app_localizations.dart';

class GarageSummaryHeader extends StatelessWidget {
  final int vehicleCount;
  final int totalRecords;
  final double totalSpent;

  const GarageSummaryHeader({
    super.key,
    required this.vehicleCount,
    required this.totalRecords,
    required this.totalSpent,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: _StatColumn(
                label: l10n.vehiclesStatLabel,
                value: vehicleCount.toString(),
                theme: theme,
              ),
            ),
            _VerticalDivider(theme: theme),
            Expanded(
              child: _StatColumn(
                label: l10n.servicesStatLabel,
                value: totalRecords.toString(),
                theme: theme,
              ),
            ),
            _VerticalDivider(theme: theme),
            Expanded(
              flex: 2,
              child: _StatColumn(
                label: l10n.totalSpentStatLabel,
                value: CurrencyFormatter.format(totalSpent),
                theme: theme,
                highlight: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatColumn extends StatelessWidget {
  final String label;
  final String value;
  final ThemeData theme;
  final bool highlight;

  const _StatColumn({
    required this.label,
    required this.value,
    required this.theme,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: highlight ? theme.colorScheme.primary : null,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _VerticalDivider extends StatelessWidget {
  final ThemeData theme;

  const _VerticalDivider({required this.theme});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 32,
      width: 1,
      color: theme.dividerColor.withValues(alpha: 0.4),
    );
  }
}
