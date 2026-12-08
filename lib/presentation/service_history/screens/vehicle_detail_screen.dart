import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_log/core/utils/share_origin_helper.dart';
import 'package:garage_log/core/widgets/empty_state_widget.dart';
import 'package:garage_log/data/models/service_record_model.dart';
import 'package:garage_log/l10n/app_localizations.dart';
import 'package:garage_log/presentation/garage/cubit/garage_cubit.dart';
import 'package:garage_log/presentation/service_history/cubit/service_history_cubit.dart';
import 'package:garage_log/presentation/service_history/cubit/service_history_state.dart';
import 'package:garage_log/presentation/service_history/screens/add_edit_service_record_screen.dart';
import 'package:garage_log/presentation/service_history/screens/widgets/service_record_item.dart';
import 'package:garage_log/presentation/service_history/screens/widgets/vehicle_overview_banner.dart';

class VehicleDetailScreen extends StatelessWidget {
  const VehicleDetailScreen({super.key});

  Future<void> _openAddOrEditRecord(
    BuildContext context, {
    ServiceRecordModel? record,
  }) async {
    final historyCubit = context.read<ServiceHistoryCubit>();
    final garageCubit = context.read<GarageCubit>();

    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BlocProvider.value(
          value: historyCubit,
          child: AddEditServiceRecordScreen(record: record),
        ),
      ),
    );

    await garageCubit.loadVehicles();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return BlocConsumer<ServiceHistoryCubit, ServiceHistoryState>(
      listener: (context, state) {
        if (state.errorMessage != null) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.errorMessage!)));
        }
      },
      builder: (context, state) {
        final cubit = context.read<ServiceHistoryCubit>();

        return Scaffold(
          appBar: AppBar(
            title: Text(l10n.serviceHistory),
            actions: [
              Builder(
                builder: (btnContext) => IconButton(
                  onPressed: state.isExporting
                      ? null
                      : () => cubit.exportPdfReport(
                          sharePositionOrigin:
                              ShareOriginHelper.getOriginFromContext(
                                btnContext,
                              ),
                        ),
                  icon: state.isExporting
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.picture_as_pdf_outlined),
                  tooltip: l10n.exportPdfReport,
                ),
              ),
            ],
          ),
          body: RefreshIndicator(
            onRefresh: cubit.loadHistory,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                VehicleOverviewBanner(
                  vehicle: state.vehicle,
                  recordCount: state.records.length,
                  totalCost: state.totalCost,
                ),
                if (state.isLoading && state.records.isEmpty)
                  const Padding(
                    padding: EdgeInsets.only(top: 48),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (state.records.isEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 24),
                    child: EmptyStateWidget(
                      icon: Icons.build_circle_outlined,
                      title: 'No Service Logs Yet',
                      subtitle: 'Record oil changes, tire rotations, and repairs to keep a complete history.',
                      actionLabel: l10n.addServiceRecord,
                      onAction: () => _openAddOrEditRecord(context),
                    ),
                  )
                else
                  ...state.records.map(
                    (record) => ServiceRecordItem(
                      record: record,
                      distanceUnit: state.vehicle.distanceUnit,
                      onTap: () =>
                          _openAddOrEditRecord(context, record: record),
                    ),
                  ),
              ],
            ),
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () => _openAddOrEditRecord(context),
            icon: const Icon(Icons.add),
            label: Text(l10n.addServiceRecord),
          ),
        );
      },
    );
  }
}
