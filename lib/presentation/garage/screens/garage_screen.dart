import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_log/core/constants/app_constants.dart';
import 'package:garage_log/core/widgets/empty_state_widget.dart';
import 'package:garage_log/data/models/vehicle_model.dart';
import 'package:garage_log/l10n/app_localizations.dart';
import 'package:garage_log/presentation/garage/cubit/garage_cubit.dart';
import 'package:garage_log/presentation/garage/cubit/garage_state.dart';
import 'package:garage_log/presentation/garage/screens/add_edit_vehicle_screen.dart';
import 'package:garage_log/presentation/garage/screens/widgets/garage_summary_header.dart';
import 'package:garage_log/presentation/garage/screens/widgets/vehicle_card.dart';
import 'package:garage_log/presentation/service_history/cubit/service_history_cubit.dart';
import 'package:garage_log/presentation/service_history/screens/vehicle_detail_screen.dart';
import 'package:garage_log/presentation/settings/cubit/settings_cubit.dart';

class GarageScreen extends StatelessWidget {
  const GarageScreen({super.key});

  void _openAddOrEditVehicle(BuildContext context, {VehicleModel? vehicle}) {
    final garageState = context.read<GarageCubit>().state;
    final isPro = context.read<SettingsCubit>().state.isPro;

    if (vehicle == null &&
        !isPro &&
        garageState.vehicles.length >= AppConstants.freeVehicleLimit) {
      _showProLimitDialog(context);
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => AddEditVehicleScreen(vehicle: vehicle),
      ),
    );
  }

  void _openVehicleDetail(BuildContext context, VehicleModel vehicle) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BlocProvider(
          create: (_) => ServiceHistoryCubit(vehicle: vehicle)..loadHistory(),
          child: const VehicleDetailScreen(),
        ),
      ),
    );
  }

  void _showProLimitDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.upgradePro),
        content: const Text(
          'Free plan includes 1 vehicle. Upgrade to GarageLog Pro to manage unlimited vehicles and export PDF reports.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.cancelButton),
          ),
          FilledButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              context.read<SettingsCubit>().toggleProDebug(true);
            },
            child: Text(l10n.upgradePro),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.garageTitle),
        actions: [
          IconButton(
            onPressed: () => _openAddOrEditVehicle(context),
            icon: const Icon(Icons.add),
            tooltip: l10n.addVehicle,
          ),
        ],
      ),
      body: BlocBuilder<GarageCubit, GarageState>(
        builder: (context, state) {
          if (state.isLoading && state.vehicles.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.vehicles.isEmpty) {
            return EmptyStateWidget(
              icon: Icons.directions_car_outlined,
              title: l10n.noVehiclesTitle,
              subtitle: l10n.noVehiclesSubtitle,
              actionLabel: l10n.addVehicle,
              onAction: () => _openAddOrEditVehicle(context),
            );
          }

          return RefreshIndicator(
            onRefresh: context.read<GarageCubit>().loadVehicles,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                GarageSummaryHeader(
                  vehicleCount: state.vehicles.length,
                  totalRecords: state.totalRecordsCount,
                  totalSpent: state.totalGarageSpent,
                ),
                ...state.vehicles.map(
                  (summary) => VehicleCard(
                    summary: summary,
                    onTap: () => _openVehicleDetail(context, summary.vehicle),
                    onEdit: () => _openAddOrEditVehicle(
                      context,
                      vehicle: summary.vehicle,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openAddOrEditVehicle(context),
        icon: const Icon(Icons.add),
        label: Text(l10n.addVehicle),
      ),
    );
  }
}
