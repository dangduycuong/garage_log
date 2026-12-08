import 'package:material_ui/material_ui.dart';
import 'package:garage_log/core/constants/maintenance_categories.dart';
import 'package:garage_log/core/theme/app_colors.dart';
import 'package:garage_log/core/utils/currency_formatter.dart';
import 'package:garage_log/core/utils/date_helper.dart';
import 'package:garage_log/data/models/reminder_model.dart';
import 'package:garage_log/data/models/vehicle_model.dart';
import 'package:garage_log/l10n/app_localizations.dart';

class ReminderItemCard extends StatelessWidget {
  final ReminderModel reminder;
  final VehicleModel? vehicle;
  final VoidCallback onToggleComplete;
  final VoidCallback onDelete;

  const ReminderItemCard({
    super.key,
    required this.reminder,
    required this.vehicle,
    required this.onToggleComplete,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final category = MaintenanceCategories.findById(reminder.categoryId);
    final daysLeft = DateHelper.daysUntil(reminder.dueDate);

    final Color statusColor = _resolveStatusColor(
      daysLeft,
      reminder.isCompleted,
    );
    final String statusText = _resolveStatusText(
      l10n,
      daysLeft,
      reminder.isCompleted,
    );

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            Checkbox(
              value: reminder.isCompleted,
              onChanged: (_) => onToggleComplete(),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(category.icon, size: 16, color: statusColor),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          reminder.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            decoration: reminder.isCompleted
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  if (vehicle != null)
                    Text(
                      '${vehicle!.year} ${vehicle!.name}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      Text(
                        '${DateHelper.formatDisplay(reminder.dueDate)} ($statusText)',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: statusColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (reminder.dueOdometer != null && vehicle != null)
                        Text(
                          '• ${CurrencyFormatter.formatDistance(reminder.dueOdometer!, unit: vehicle!.distanceUnit)}',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: onDelete,
              icon: const Icon(Icons.delete_outline, size: 20),
              tooltip: l10n.deleteButton,
            ),
          ],
        ),
      ),
    );
  }

  Color _resolveStatusColor(int daysLeft, bool isCompleted) {
    if (isCompleted) return AppColors.success;
    if (daysLeft < 0) return AppColors.error;
    if (daysLeft <= 14) return AppColors.warning;
    return AppColors.primaryLight;
  }

  String _resolveStatusText(
    AppLocalizations l10n,
    int daysLeft,
    bool isCompleted,
  ) {
    if (isCompleted) return l10n.doneStatus;
    if (daysLeft < 0) return '-${daysLeft.abs()}d';
    if (daysLeft == 0) return l10n.dueTodayStatus;
    return '+${daysLeft}d';
  }
}
