import 'package:study_library/core/utils/firestore_parse.dart';

enum DurationUnit { days, weeks, months }

class PlanModel {
  final String id;
  final String libraryId;
  final String name;
  final int duration;
  final DurationUnit durationUnit;
  final double price;
  final double? originalPrice; // MRP / Cut price for discount display (e.g. ~~₹2400~~ ₹2000)
  final bool hasSecurityDeposit; // Optional refundable security deposit configured by admin
  final double? securityDepositAmount; // Amount in ₹ (e.g. ₹500 or ₹1000)
  final String description;
  final int gracePeriodDays;
  final bool isActive;
  final bool isFeatured;
  final DateTime? availableFrom;
  final DateTime? availableTo;
  final int displayOrder;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? deletedAt;

  PlanModel({
    required this.id,
    required this.libraryId,
    required this.name,
    required this.duration,
    required this.durationUnit,
    required this.price,
    this.originalPrice,
    this.hasSecurityDeposit = false,
    this.securityDepositAmount,
    required this.description,
    required this.gracePeriodDays,
    required this.isActive,
    required this.isFeatured,
    this.availableFrom,
    this.availableTo,
    required this.displayOrder,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  factory PlanModel.fromJson(Map<String, dynamic> json) {
    final depositAmt = FirestoreParse.nullableDouble(json['securityDepositAmount']) ??
        FirestoreParse.nullableDouble(json['securityDeposit']);
    return PlanModel(
      id: FirestoreParse.str(json['id']),
      libraryId: FirestoreParse.str(json['libraryId']),
      name: FirestoreParse.str(json['name']),
      duration: FirestoreParse.intVal(json['duration'], 1),
      durationUnit: _parseDurationUnit(FirestoreParse.nullableStr(json['durationUnit'])),
      price: FirestoreParse.doubleVal(json['price']),
      originalPrice: FirestoreParse.nullableDouble(json['originalPrice']) ??
          FirestoreParse.nullableDouble(json['cutPrice']) ??
          FirestoreParse.nullableDouble(json['mrp']),
      hasSecurityDeposit: FirestoreParse.boolVal(
        json['hasSecurityDeposit'],
        (depositAmt ?? 0.0) > 0,
      ),
      securityDepositAmount: depositAmt,
      description: FirestoreParse.str(json['description']),
      gracePeriodDays: FirestoreParse.intVal(json['gracePeriodDays']),
      isActive: FirestoreParse.boolVal(json['isActive'], true),
      isFeatured: FirestoreParse.boolVal(json['isFeatured']),
      availableFrom: FirestoreParse.date(json['availableFrom']),
      availableTo: FirestoreParse.date(json['availableTo']),
      displayOrder: FirestoreParse.intVal(json['displayOrder']),
      createdAt: FirestoreParse.date(json['createdAt']),
      updatedAt: FirestoreParse.date(json['updatedAt']),
      deletedAt: FirestoreParse.date(json['deletedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'libraryId': libraryId,
      'name': name,
      'duration': duration,
      'durationUnit': durationUnit.name,
      'price': price,
      if (originalPrice != null) 'originalPrice': originalPrice,
      'hasSecurityDeposit': hasSecurityDeposit,
      if (securityDepositAmount != null) 'securityDepositAmount': securityDepositAmount,
      'description': description,
      'gracePeriodDays': gracePeriodDays,
      'isActive': isActive,
      'isFeatured': isFeatured,
      if (availableFrom != null) 'availableFrom': availableFrom!.toIso8601String(),
      if (availableTo != null) 'availableTo': availableTo!.toIso8601String(),
      'displayOrder': displayOrder,
      if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
      if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
      if (deletedAt != null) 'deletedAt': deletedAt!.toIso8601String(),
    };
  }

  PlanModel copyWith({
    String? id,
    String? libraryId,
    String? name,
    int? duration,
    DurationUnit? durationUnit,
    double? price,
    double? originalPrice,
    bool? hasSecurityDeposit,
    double? securityDepositAmount,
    bool clearSecurityDeposit = false,
    String? description,
    int? gracePeriodDays,
    bool? isActive,
    bool? isFeatured,
    DateTime? availableFrom,
    DateTime? availableTo,
    int? displayOrder,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
  }) {
    return PlanModel(
      id: id ?? this.id,
      libraryId: libraryId ?? this.libraryId,
      name: name ?? this.name,
      duration: duration ?? this.duration,
      durationUnit: durationUnit ?? this.durationUnit,
      price: price ?? this.price,
      originalPrice: originalPrice ?? this.originalPrice,
      hasSecurityDeposit: hasSecurityDeposit ?? this.hasSecurityDeposit,
      securityDepositAmount: clearSecurityDeposit
          ? null
          : (securityDepositAmount ?? this.securityDepositAmount),
      description: description ?? this.description,
      gracePeriodDays: gracePeriodDays ?? this.gracePeriodDays,
      isActive: isActive ?? this.isActive,
      isFeatured: isFeatured ?? this.isFeatured,
      availableFrom: availableFrom ?? this.availableFrom,
      availableTo: availableTo ?? this.availableTo,
      displayOrder: displayOrder ?? this.displayOrder,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
    );
  }

  /// Total upfront collection required for fresh admission (Plan Price + Refundable Security Deposit)
  double get totalInitialAdmissionFee {
    final deposit = (hasSecurityDeposit && securityDepositAmount != null) ? securityDepositAmount! : 0.0;
    return price + deposit;
  }

  /// Returns a clean display name, automatically normalizing common typos like "Quaterly" -> "Quarterly"
  String get displayName {
    final trimmed = name.trim();
    if (trimmed.toLowerCase() == 'quaterly') {
      return 'Quarterly';
    }
    return trimmed.isNotEmpty ? trimmed : 'Plan';
  }

  /// Returns the effective original (cut) price:
  /// Either the explicitly set originalPrice, or if not set,
  /// calculated from baseMonthlyPrice * duration (if multi-month).
  double? getEffectiveOriginalPrice({double? baseMonthlyPrice}) {
    if (originalPrice != null && originalPrice! > price) {
      return originalPrice;
    }
    if (baseMonthlyPrice != null && baseMonthlyPrice > 0) {
      int months = 1;
      if (durationUnit == DurationUnit.months) {
        months = duration;
      } else if (durationUnit == DurationUnit.weeks) {
        months = (duration / 4).round();
      } else if (durationUnit == DurationUnit.days) {
        months = (duration / 30).round();
      }
      if (months > 1) {
        final regular = baseMonthlyPrice * months;
        if (regular > price) return regular;
      }
    }
    return null;
  }

  /// Calculates discount percentage (e.g. 17 for 17% OFF)
  int? getDiscountPercent({double? baseMonthlyPrice}) {
    final orig = getEffectiveOriginalPrice(baseMonthlyPrice: baseMonthlyPrice);
    if (orig != null && orig > price && orig > 0) {
      return (((orig - price) / orig) * 100).round();
    }
    return null;
  }

  /// Calculates amount saved (e.g. 400 for Save ₹400)
  double? getSavingsAmount({double? baseMonthlyPrice}) {
    final orig = getEffectiveOriginalPrice(baseMonthlyPrice: baseMonthlyPrice);
    if (orig != null && orig > price) {
      return orig - price;
    }
    return null;
  }

  static DurationUnit _parseDurationUnit(String? u) {
    switch (u) {
      case 'weeks':
        return DurationUnit.weeks;
      case 'months':
        return DurationUnit.months;
      case 'days':
      default:
        return DurationUnit.days;
    }
  }

}
