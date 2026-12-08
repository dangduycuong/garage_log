import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:garage_log/core/utils/currency_formatter.dart';
import 'package:garage_log/data/models/vehicle_summary.dart';
import 'package:garage_log/l10n/app_localizations.dart';

class VehicleCard extends StatelessWidget {
  final VehicleSummary summary;
  final VoidCallback onTap;
  final VoidCallback onEdit;

  const VehicleCard({
    super.key,
    required this.summary,
    required this.onTap,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final vehicle = summary.vehicle;
    final hasImage =
        vehicle.imagePath != null &&
        vehicle.imagePath!.isNotEmpty &&
        File(vehicle.imagePath!).existsSync();

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: SizedBox(
                  width: 68,
                  height: 68,
                  child: hasImage
                      ? Image.file(File(vehicle.imagePath!), fit: BoxFit.cover)
                      : Container(
                          color: theme.colorScheme.primary.withValues(
                            alpha: 0.1,
                          ),
                          child: Icon(
                            Icons.directions_car,
                            size: 32,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${vehicle.year} ${vehicle.name}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      CurrencyFormatter.formatDistance(
                        vehicle.currentOdometer,
                        unit: vehicle.distanceUnit,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${summary.recordCount} ${l10n.logsCountSuffix} • ${CurrencyFormatter.format(summary.totalSpent)}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: onEdit,
                icon: const Icon(Icons.edit_outlined),
                tooltip: l10n.editTooltip,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
