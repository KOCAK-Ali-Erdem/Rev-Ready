import 'package:dto/dto.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/models/maintenance_task.dart';
import 'package:revready_app/styles/formats.dart';

String maintenanceName(MaintenanceType type, AppLocalizations texts) {
  return switch (type) {
    MaintenanceType.oil => texts.oilName,
    MaintenanceType.tires => texts.tiresName,
    MaintenanceType.brakeFluid => texts.brakeFluidName,
    MaintenanceType.chain => texts.chainName,
    MaintenanceType.coolant => texts.coolantName,
    MaintenanceType.airFilter => texts.airFilterName,
    MaintenanceType.sparkPlugs => texts.sparkPlugsName,
    MaintenanceType.valves => texts.valvesName,
    MaintenanceType.other => texts.otherName,
  };
}

// The description replaces "Other"
String maintenanceTitle(Maintenance maintenance, AppLocalizations texts) {
  final description = maintenance.description;
  if (maintenance.type == MaintenanceType.other && description != null) {
    return description;
  }
  return maintenanceName(maintenance.type, texts);
}

// For the small cards of the form
String maintenanceShortName(MaintenanceType type, AppLocalizations texts) {
  return switch (type) {
    MaintenanceType.oil => texts.oilShort,
    MaintenanceType.brakeFluid => texts.brakeFluidShort,
    MaintenanceType.coolant => texts.coolantShort,
    MaintenanceType.valves => texts.valvesShort,
    _ => maintenanceName(type, texts),
  };
}

IconData maintenanceIcon(MaintenanceType type) {
  return switch (type) {
    MaintenanceType.oil => Icons.water_drop,
    MaintenanceType.tires => Icons.trip_origin,
    MaintenanceType.brakeFluid => Icons.speed,
    MaintenanceType.chain => Icons.build,
    MaintenanceType.coolant => Icons.thermostat,
    MaintenanceType.airFilter => Icons.air,
    MaintenanceType.sparkPlugs => Icons.bolt,
    MaintenanceType.valves => Icons.settings,
    MaintenanceType.other => Icons.add,
  };
}

String formatDate(DateTime date, AppLocalizations texts) {
  return DateFormat.yMMMMd(texts.localeName).format(date);
}

String formatKm(int km, AppLocalizations texts) {
  return '${formatNumber(km, texts.localeName)} km';
}

// "10 000 km or 12 months"
String intervalText(MaintenanceInterval interval, AppLocalizations texts) {
  final km = interval.km;
  final months = interval.months;
  return [
    if (km != null) formatKm(km, texts),
    if (months != null) texts.monthCount(months),
  ].join(' ${texts.orLabel} ');
}

// "In 783 km", "12 days late"...
String remainingText(MaintenanceTask task, AppLocalizations texts) {
  if (task.isToDo) {
    return task.isKmFirst
        ? texts.lateKm(formatKm(-task.remainingKm, texts))
        : texts.lateDays(-task.remainingDays);
  }
  return task.isKmFirst
      ? texts.inKm(formatKm(task.remainingKm, texts))
      : formatDate(task.dueDate!, texts);
}
