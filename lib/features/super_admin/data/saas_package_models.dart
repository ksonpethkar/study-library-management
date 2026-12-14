import 'package:study_library/models/library_model.dart';

enum SaasDiscountType { none, percent, flat, override, founderFree }

class SaasBasePack {
  final String code;
  final String name;
  final String subtitle;
  final double monthlyPrice;
  final int maxStudents;
  final int maxSeats;
  final int maxStaff;
  final int maxBranches;
  final Map<String, bool> includedFeatures;

  const SaasBasePack({
    required this.code,
    required this.name,
    required this.subtitle,
    required this.monthlyPrice,
    required this.maxStudents,
    required this.maxSeats,
    required this.maxStaff,
    required this.maxBranches,
    required this.includedFeatures,
  });

  static const List<SaasBasePack> presets = [
    SaasBasePack(
      code: 'trial',
      name: 'Trial (14 Days)',
      subtitle: '50 Students • 1 Branch',
      monthlyPrice: 0,
      maxStudents: 50,
      maxSeats: 50,
      maxStaff: 2,
      maxBranches: 1,
      includedFeatures: {
        'enableRevenueDashboard': false,
        'enableBulkImport': false,
        'enableDataExport': false,
        'enableQrScan': false,
        'enableMultiBranch': false,
        'enableWaitingList': false,
        'enableRecycleBin': false,
      },
    ),
    SaasBasePack(
      code: 'starter',
      name: 'Starter (Basic)',
      subtitle: '100 Students • 1 Branch',
      monthlyPrice: 499,
      maxStudents: 100,
      maxSeats: 100,
      maxStaff: 2,
      maxBranches: 1,
      includedFeatures: {
        'enableRevenueDashboard': false,
        'enableBulkImport': false,
        'enableDataExport': false,
        'enableQrScan': false,
        'enableMultiBranch': false,
        'enableWaitingList': false,
        'enableRecycleBin': false,
      },
    ),
    SaasBasePack(
      code: 'growth',
      name: 'Growth (Standard)',
      subtitle: '250 Students • Finance & QR',
      monthlyPrice: 999,
      maxStudents: 250,
      maxSeats: 250,
      maxStaff: 5,
      maxBranches: 1,
      includedFeatures: {
        'enableRevenueDashboard': true,
        'enableBulkImport': false,
        'enableDataExport': false,
        'enableQrScan': true,
        'enableMultiBranch': false,
        'enableWaitingList': true,
        'enableRecycleBin': false,
      },
    ),
    SaasBasePack(
      code: 'pro',
      name: 'Pro (Multi-Branch)',
      subtitle: '600 Students • 2 Branches • All Ops',
      monthlyPrice: 1799,
      maxStudents: 600,
      maxSeats: 600,
      maxStaff: 12,
      maxBranches: 2,
      includedFeatures: {
        'enableRevenueDashboard': true,
        'enableBulkImport': true,
        'enableDataExport': true,
        'enableQrScan': true,
        'enableMultiBranch': true,
        'enableWaitingList': true,
        'enableRecycleBin': true,
      },
    ),
    SaasBasePack(
      code: 'enterprise',
      name: 'Enterprise (Dedicated)',
      subtitle: 'Unlimited • 5 Branches • Priority',
      monthlyPrice: 2999,
      maxStudents: 0,
      maxSeats: 0,
      maxStaff: 0,
      maxBranches: 5,
      includedFeatures: {
        'enableRevenueDashboard': true,
        'enableBulkImport': true,
        'enableDataExport': true,
        'enableQrScan': true,
        'enableMultiBranch': true,
        'enableWaitingList': true,
        'enableRecycleBin': true,
      },
    ),
    SaasBasePack(
      code: 'founder',
      name: 'Founder (Grandfathered)',
      subtitle: 'Unlimited • ₹0 Lifetime',
      monthlyPrice: 0,
      maxStudents: 0,
      maxSeats: 0,
      maxStaff: 0,
      maxBranches: 0,
      includedFeatures: {
        'enableRevenueDashboard': true,
        'enableBulkImport': true,
        'enableDataExport': true,
        'enableQrScan': true,
        'enableMultiBranch': true,
        'enableWaitingList': true,
        'enableRecycleBin': true,
      },
    ),
  ];

  static SaasBasePack byCode(String code) {
    final norm = code.trim().toLowerCase();
    return presets.firstWhere(
      (p) => p.code == norm,
      orElse: () => presets[1], // starter
    );
  }
}

class SaasAddonFeature {
  final String key;
  final String title;
  final double monthlyPrice;

  const SaasAddonFeature({
    required this.key,
    required this.title,
    required this.monthlyPrice,
  });

  static const List<SaasAddonFeature> catalog = [
    SaasAddonFeature(
      key: 'enableRevenueDashboard',
      title: 'Finance, Expenses & Profit Pack',
      monthlyPrice: 199,
    ),
    SaasAddonFeature(
      key: 'enableBulkImport',
      title: 'Bulk Excel/CSV Import Pack',
      monthlyPrice: 149,
    ),
    SaasAddonFeature(
      key: 'enableDataExport',
      title: 'CSV Reports & Audit Export Pack',
      monthlyPrice: 99,
    ),
    SaasAddonFeature(
      key: 'enableQrScan',
      title: 'QR Check-In & Scanner Pack',
      monthlyPrice: 99,
    ),
    SaasAddonFeature(
      key: 'enableMultiBranch',
      title: 'Multi-Branch Switcher Pack',
      monthlyPrice: 299,
    ),
    SaasAddonFeature(
      key: 'enableWaitingList',
      title: 'Waiting List & Queue Pack',
      monthlyPrice: 99,
    ),
    SaasAddonFeature(
      key: 'enableRecycleBin',
      title: 'Recycle Bin & Recovery Pack',
      monthlyPrice: 99,
    ),
  ];
}

class SaasPriceBreakdown {
  final double monthlyBase;
  final double monthlyCapacityAddons;
  final double monthlyFeatureAddons;
  final double monthlySubtotal;
  final int cycleMonths;
  final double cycleGross;
  final double cycleDiscountPercent;
  final double cycleDiscountAmount;
  final double afterCycleDiscount;
  final double manualDiscountAmount;
  final double netTaxable;
  final double gstPercent;
  final double gstAmount;
  final double finalPayable;
  final double effectiveMonthly;
  final double? perStudentMonthly;

  const SaasPriceBreakdown({
    required this.monthlyBase,
    required this.monthlyCapacityAddons,
    required this.monthlyFeatureAddons,
    required this.monthlySubtotal,
    required this.cycleMonths,
    required this.cycleGross,
    required this.cycleDiscountPercent,
    required this.cycleDiscountAmount,
    required this.afterCycleDiscount,
    required this.manualDiscountAmount,
    required this.netTaxable,
    required this.gstPercent,
    required this.gstAmount,
    required this.finalPayable,
    required this.effectiveMonthly,
    this.perStudentMonthly,
  });
}

class SaasPackageCalculator {
  SaasPackageCalculator._();

  static const double pricePer50Students = 100;
  static const double pricePer50Seats = 50;
  static const double pricePerExtraBranch = 400;
  static const double pricePer2Staff = 100;

  static double cycleAutoDiscountPercent(int months) {
    if (months >= 12) return 20;
    if (months >= 6) return 10;
    if (months >= 3) return 5;
    return 0;
  }

  static SaasPriceBreakdown calculate({
    required SaasBasePack basePack,
    required int targetMaxStudents,
    required int targetMaxSeats,
    required int targetMaxStaff,
    required int targetMaxBranches,
    required Map<String, bool> selectedFeatures,
    required int cycleMonths,
    required SaasDiscountType discountType,
    required double discountValue,
    double gstPercent = 0,
  }) {
    final monthlyBase = basePack.monthlyPrice;

    double capAddons = 0;
    if (basePack.maxStudents > 0 && (targetMaxStudents == 0 || targetMaxStudents > basePack.maxStudents)) {
      final extraStudents = targetMaxStudents == 0 ? 500 : (targetMaxStudents - basePack.maxStudents);
      capAddons += ((extraStudents + 49) ~/ 50) * pricePer50Students;
    }
    if (basePack.maxSeats > 0 && (targetMaxSeats == 0 || targetMaxSeats > basePack.maxSeats)) {
      final extraSeats = targetMaxSeats == 0 ? 500 : (targetMaxSeats - basePack.maxSeats);
      capAddons += ((extraSeats + 49) ~/ 50) * pricePer50Seats;
    }
    if (basePack.maxBranches > 0 && (targetMaxBranches == 0 || targetMaxBranches > basePack.maxBranches)) {
      final extraBranches = targetMaxBranches == 0 ? 5 : (targetMaxBranches - basePack.maxBranches);
      capAddons += extraBranches * pricePerExtraBranch;
    }
    if (basePack.maxStaff > 0 && (targetMaxStaff == 0 || targetMaxStaff > basePack.maxStaff)) {
      final extraStaff = targetMaxStaff == 0 ? 10 : (targetMaxStaff - basePack.maxStaff);
      capAddons += ((extraStaff + 1) ~/ 2) * pricePer2Staff;
    }

    double featAddons = 0;
    for (final addon in SaasAddonFeature.catalog) {
      final isSelected = selectedFeatures[addon.key] ?? false;
      final isIncludedInBase = basePack.includedFeatures[addon.key] ?? false;
      if (isSelected && !isIncludedInBase) {
        featAddons += addon.monthlyPrice;
      }
    }

    final monthlySubtotal = monthlyBase + capAddons + featAddons;
    final months = cycleMonths < 1 ? 1 : cycleMonths;
    final cycleGross = monthlySubtotal * months;
    final cycleDiscPct = cycleAutoDiscountPercent(months);
    final cycleDiscAmt = (cycleGross * cycleDiscPct / 100).roundToDouble();
    final afterCycle = (cycleGross - cycleDiscAmt).clamp(0.0, double.infinity);

    double manualDiscAmt = 0;
    double netTaxable = afterCycle;
    switch (discountType) {
      case SaasDiscountType.none:
        break;
      case SaasDiscountType.percent:
        final pct = discountValue.clamp(0.0, 100.0);
        manualDiscAmt = (afterCycle * pct / 100).roundToDouble();
        netTaxable = (afterCycle - manualDiscAmt).clamp(0.0, double.infinity);
        break;
      case SaasDiscountType.flat:
        manualDiscAmt = discountValue.clamp(0.0, afterCycle);
        netTaxable = (afterCycle - manualDiscAmt).clamp(0.0, double.infinity);
        break;
      case SaasDiscountType.override:
        final target = discountValue.clamp(0.0, double.infinity);
        manualDiscAmt = (afterCycle - target).clamp(0.0, afterCycle);
        netTaxable = target;
        break;
      case SaasDiscountType.founderFree:
        manualDiscAmt = afterCycle;
        netTaxable = 0;
        break;
    }

    final gstAmt = (netTaxable * gstPercent / 100).roundToDouble();
    final finalPayable = netTaxable + gstAmt;
    final effectiveMonthly = finalPayable / months;
    final perStudentMonthly =
        targetMaxStudents > 0 ? effectiveMonthly / targetMaxStudents : null;

    return SaasPriceBreakdown(
      monthlyBase: monthlyBase,
      monthlyCapacityAddons: capAddons,
      monthlyFeatureAddons: featAddons,
      monthlySubtotal: monthlySubtotal,
      cycleMonths: months,
      cycleGross: cycleGross,
      cycleDiscountPercent: cycleDiscPct,
      cycleDiscountAmount: cycleDiscAmt,
      afterCycleDiscount: afterCycle,
      manualDiscountAmount: manualDiscAmt,
      netTaxable: netTaxable,
      gstPercent: gstPercent,
      gstAmount: gstAmt,
      finalPayable: finalPayable,
      effectiveMonthly: effectiveMonthly,
      perStudentMonthly: perStudentMonthly,
    );
  }

  /// Summarizes a library's active plan & caps for display in Renew/Super Admin UI.
  static String formatCapLabel(int value) => value <= 0 ? 'Unlimited' : '$value';

  static String summarizeLibraryPack(LibraryModel lib) {
    return '${lib.saasPlan.toUpperCase()} • ${formatCapLabel(lib.maxStudents)} Students • ${formatCapLabel(lib.maxSeats)} Seats • ${formatCapLabel(lib.maxBranches)} Branch(es)';
  }
}
