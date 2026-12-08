import 'package:garage_log/l10n/app_localizations.dart';

class CategoryL10nHelper {
  CategoryL10nHelper._();

  static String getLabel(AppLocalizations l10n, String categoryId) {
    switch (categoryId) {
      case 'oil_change':
        return l10n.catOilChange;
      case 'tires':
        return l10n.catTires;
      case 'brakes':
        return l10n.catBrakes;
      case 'battery':
        return l10n.catBattery;
      case 'fluids':
        return l10n.catFluids;
      case 'filters':
        return l10n.catFilters;
      case 'engine':
        return l10n.catEngine;
      case 'inspection':
        return l10n.catInspection;
      case 'other':
      default:
        return l10n.catOther;
    }
  }
}
