import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:study_library/core/utils/firestore_parse.dart';

enum Gender { male, female, other }
enum GovIdType {
  aadhaar,
  pan,
  drivingLicence,
  voterId,
  passport,
  collegeId,
  other,
}

extension GovIdTypeExtension on GovIdType {
  String get displayName {
    switch (this) {
      case GovIdType.aadhaar:
        return 'Aadhaar Card';
      case GovIdType.pan:
        return 'PAN Card';
      case GovIdType.drivingLicence:
        return 'Driving Licence';
      case GovIdType.voterId:
        return 'Voter ID (EPIC)';
      case GovIdType.passport:
        return 'Passport';
      case GovIdType.collegeId:
        return 'College / Student ID';
      case GovIdType.other:
        return 'Other Govt. Photo ID';
    }
  }

  String get shortCode {
    switch (this) {
      case GovIdType.aadhaar:
        return 'AADHAAR';
      case GovIdType.pan:
        return 'PAN';
      case GovIdType.drivingLicence:
        return 'DL';
      case GovIdType.voterId:
        return 'VOTER ID';
      case GovIdType.passport:
        return 'PASSPORT';
      case GovIdType.collegeId:
        return 'COLLEGE ID';
      case GovIdType.other:
        return 'GOV ID';
    }
  }

  String get placeholder {
    switch (this) {
      case GovIdType.aadhaar:
        return 'XXXX XXXX 1234 (12 digits)';
      case GovIdType.pan:
        return 'ABCDE1234F (10 chars)';
      case GovIdType.drivingLicence:
        return 'MH12 20210001234';
      case GovIdType.voterId:
        return 'ABC1234567 (10 chars)';
      case GovIdType.passport:
        return 'A1234567 (8 chars)';
      case GovIdType.collegeId:
        return 'Roll No / Enrollment No';
      case GovIdType.other:
        return 'Govt ID Document Number';
    }
  }

  String get helperText {
    switch (this) {
      case GovIdType.aadhaar:
        return '12-digit UIDAI number (e.g. 1234 5678 9012)';
      case GovIdType.pan:
        return '10-character alphanumeric (e.g. ABCDE1234F)';
      case GovIdType.drivingLicence:
        return '15-16 character state RTO number';
      case GovIdType.voterId:
        return '10-character EPIC number (3 letters + 7 digits)';
      case GovIdType.passport:
        return '8-character passport number (1 letter + 7 digits)';
      case GovIdType.collegeId:
        return 'Student roll number or college registration number';
      case GovIdType.other:
        return 'Official government issued identity card number';
    }
  }

  bool get requiresTwoSides {
    return this == GovIdType.aadhaar ||
        this == GovIdType.drivingLicence ||
        this == GovIdType.passport ||
        this == GovIdType.voterId;
  }
}
enum MembershipStatus { active, expired, grace, pending, inactive, archived, blocked }

class StudentModel {
  final String id;
  final String name;
  final String fatherName;
  final String phone;
  final String email;
  final DateTime? dob;
  final Gender gender;
  final String address;
  final String pincode;
  final GovIdType govIdType;
  final String govIdNumber; // encrypted ideally
  final String govIdImageUrl;
  final String? govIdBackImageUrl;
  final String? govIdFilterMode;
  final bool? govIdShowWatermark;
  final int? govIdRotation;
  final bool kycVerified;
  final DateTime? kycVerifiedAt;
  final String? kycVerifiedBy;
  final String photoUrl;
  final String avatarType; // 'photo', 'initials', or ''
  final String college;
  final String course;
  final String year;
  final String emergencyContact;
  final String? seatId;
  final String? sectionId;
  final String? previousSeatId;
  final String? previousSectionId;
  final String? planId;
  final String? customPlanName;
  final double? customPlanFee;
  final bool isStickyCustomPrice;
  final String? customDiscountReason;
  final DateTime? admissionDate; // Historical enrollment / admission date (decoupled from server insertion)
  final DateTime? planStartDate;
  final DateTime? planEndDate;
  final DateTime? graceEndDate;
  final bool advanceRenewalActive;
  final DateTime? advanceStartDate;
  final DateTime? advanceEndDate;
  final MembershipStatus membershipStatus;
  final Map<String, dynamic> customFields;
  final String? notes;
  final String? userId;
  final String? idCardUrl;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? deletedAt;
  final String? membershipNumber; // e.g. "CC20260001"
  final String? bloodGroup;       // e.g. "A+"
  final String? rollNumber;       // college roll number
  final String? blockedReason;
  final double? pendingDueBalance;
  final String? dueCycleLabel;      // e.g. "Dec 2026" (zero-read cycle attribution)
  final DateTime? dueCycleStart;
  final DateTime? dueCycleEnd;
  final String? dueReason;          // 'partial_payment' | 'manual_adjust' | 'next_cycle'
  final bool pinResetByAdmin;
  final double? securityDepositAmount; // Optional refundable deposit held
  final bool isDepositRefunded;
  final DateTime? depositRefundedAt;
  final DateTime? targetExamDate;
  final String? targetExamName;
  final bool isFrozen;
  final DateTime? freezeStartDate;
  final DateTime? freezeEndDate;
  final String? freezeReason;
  final bool hasPowerSurcharge;
  final double? powerSurchargeAmount;
  final double? walletBalance;
  final String? scheduledPlanId;
  final String? scheduledPlanName;
  final DateTime? lastScannedAt;
  final DateTime? paymentDueSince;
  final DateTime? lastAcceptedPolicyAt;
  final String? acceptedPolicyVersion;
  final List<String> remindedStages;

  /// Evaluates whether the student is currently on an active study vacation / membership freeze
  bool get isCurrentlyFrozen {
    if (!isFrozen) return false;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    if (freezeStartDate != null && freezeEndDate != null) {
      final start = DateTime(freezeStartDate!.year, freezeStartDate!.month, freezeStartDate!.day);
      final end = DateTime(freezeEndDate!.year, freezeEndDate!.month, freezeEndDate!.day, 23, 59, 59, 999);
      return (today.isAfter(start) || today.isAtSameMomentAs(start)) &&
             (now.isBefore(end) || now.isAtSameMomentAs(end));
    }
    return isFrozen;
  }

  /// Effective Target Exam Name (defaults to student's course or 'Competitive Exam')
  String get effectiveTargetExamName {
    if (targetExamName != null && targetExamName!.trim().isNotEmpty) {
      return targetExamName!.trim();
    }
    if (course.trim().isNotEmpty) {
      return course.trim();
    }
    return 'Competitive Exam';
  }

  /// Official effective admission date with backward-compatible fallback to cycle start or creation timestamp
  DateTime get effectiveAdmissionDate => admissionDate ?? planStartDate ?? createdAt ?? DateTime.now();

  /// Automatic smart fallback date resolution if student has not set a specific custom date.
  /// Looks at known competitive exams in India to provide an intelligent countdown target.
  DateTime? get effectiveTargetExamDate {
    if (targetExamDate != null) return targetExamDate;
    final c = course.toLowerCase().trim();
    final now = DateTime.now();

    if (c.contains('upsc') || c.contains('civil services') || c.contains('ias')) {
      var targetYear = now.year;
      var examDate = DateTime(targetYear, 5, 24);
      if (examDate.isBefore(now)) examDate = DateTime(targetYear + 1, 5, 24);
      return examDate;
    } else if (c.contains('neet')) {
      var targetYear = now.year;
      var examDate = DateTime(targetYear, 5, 3);
      if (examDate.isBefore(now)) examDate = DateTime(targetYear + 1, 5, 3);
      return examDate;
    } else if (c.contains('gate')) {
      var targetYear = now.year;
      var examDate = DateTime(targetYear, 2, 8);
      if (examDate.isBefore(now)) examDate = DateTime(targetYear + 1, 2, 8);
      return examDate;
    } else if (c.contains('jee')) {
      var targetYear = now.year;
      var examDate = DateTime(targetYear, 4, 5);
      if (examDate.isBefore(now)) examDate = DateTime(targetYear + 1, 4, 5);
      return examDate;
    } else if (c.contains('ca ') || c.contains('chartered') || c.contains('icai')) {
      final mayExam = DateTime(now.year, 5, 2);
      final novExam = DateTime(now.year, 11, 2);
      if (now.isBefore(mayExam)) return mayExam;
      if (now.isBefore(novExam)) return novExam;
      return DateTime(now.year + 1, 5, 2);
    } else if (c.contains('mpsc')) {
      var targetYear = now.year;
      var examDate = DateTime(targetYear, 7, 20);
      if (examDate.isBefore(now)) examDate = DateTime(targetYear + 1, 7, 20);
      return examDate;
    } else if (c.contains('ssc') || c.contains('cgl')) {
      var targetYear = now.year;
      var examDate = DateTime(targetYear, 9, 10);
      if (examDate.isBefore(now)) examDate = DateTime(targetYear + 1, 9, 10);
      return examDate;
    } else if (c.contains('banking') || c.contains('ibps') || c.contains('sbi')) {
      var targetYear = now.year;
      var examDate = DateTime(targetYear, 10, 15);
      if (examDate.isBefore(now)) examDate = DateTime(targetYear + 1, 10, 15);
      return examDate;
    }

    return null;
  }

  /// Days remaining until the target examination (clamped to >= 0)
  int? get daysUntilExam {
    final target = effectiveTargetExamDate;
    if (target == null) return null;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final examDay = DateTime(target.year, target.month, target.day);
    final diff = examDay.difference(today).inDays;
    return diff >= 0 ? diff : 0;
  }

  StudentModel({
    required this.id,
    required this.name,
    required this.fatherName,
    required this.phone,
    required this.email,
    this.dob,
    required this.gender,
    required this.address,
    required this.pincode,
    required this.govIdType,
    required this.govIdNumber,
    required this.govIdImageUrl,
    this.govIdBackImageUrl,
    this.govIdFilterMode,
    this.govIdShowWatermark,
    this.govIdRotation,
    this.kycVerified = false,
    this.kycVerifiedAt,
    this.kycVerifiedBy,
    required this.photoUrl,
    this.avatarType = '',
    required this.college,
    required this.course,
    required this.year,
    required this.emergencyContact,
    this.seatId,
    this.sectionId,
    this.previousSeatId,
    this.previousSectionId,
    this.planId,
    this.customPlanName,
    this.customPlanFee,
    this.isStickyCustomPrice = false,
    this.customDiscountReason,
    this.admissionDate,
    this.planStartDate,
    this.planEndDate,
    this.graceEndDate,
    this.advanceRenewalActive = false,
    this.advanceStartDate,
    this.advanceEndDate,
    required this.membershipStatus,
    required this.customFields,
    this.notes,
    this.userId,
    this.idCardUrl,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.membershipNumber,
    this.bloodGroup,
    this.rollNumber,
    this.blockedReason,
    this.pendingDueBalance,
    this.dueCycleLabel,
    this.dueCycleStart,
    this.dueCycleEnd,
    this.dueReason,
    this.pinResetByAdmin = false,
    this.securityDepositAmount,
    this.isDepositRefunded = false,
    this.depositRefundedAt,
    this.targetExamDate,
    this.targetExamName,
    this.isFrozen = false,
    this.freezeStartDate,
    this.freezeEndDate,
    this.freezeReason,
    this.hasPowerSurcharge = false,
    this.powerSurchargeAmount,
    this.walletBalance = 0.0,
    this.scheduledPlanId,
    this.scheduledPlanName,
    this.lastScannedAt,
    this.paymentDueSince,
    this.lastAcceptedPolicyAt,
    this.acceptedPolicyVersion,
    this.remindedStages = const [],
  });

  factory StudentModel.fromJson(Map<String, dynamic> json) {
    return StudentModel(
      id: FirestoreParse.str(json['id']),
      name: FirestoreParse.str(json['name']),
      fatherName: FirestoreParse.str(json['fatherName']),
      phone: FirestoreParse.str(json['phone']),
      email: FirestoreParse.str(json['email']),
      dob: _parseDate(json['dob']),
      gender: _parseGender(FirestoreParse.nullableStr(json['gender'])),
      address: FirestoreParse.str(json['address']),
      pincode: FirestoreParse.str(json['pincode']),
      govIdType: _parseGovIdType(FirestoreParse.nullableStr(json['govIdType'])),
      govIdNumber: FirestoreParse.str(json['govIdNumber']),
      govIdImageUrl: FirestoreParse.str(json['govIdImageUrl'] ??
              json['govIdDataUrl'] ??
              json['govIdImagePath'] ??
              json['govIdFrontUrl'] ??
              json['govIdFrontDataUrl'] ??
              json['idProofUrl'] ??
              json['documentUrl'] ??
              json['idProof'] ??
              json['govIdUrl'] ??
              json['idCardFrontUrl'] ??
              json['panCardUrl'] ??
              json['aadhaarUrl'] ??
              json['idCardUrl']),
      govIdBackImageUrl: FirestoreParse.nullableStr(json['govIdBackImageUrl'] ??
              json['govIdBackDataUrl'] ??
              json['govIdBackImagePath'] ??
              json['govIdBackUrl'] ??
              json['idProofBackUrl'] ??
              json['documentBackUrl'] ??
              json['idCardBackUrl'] ??
              json['aadhaarBackUrl']),
      govIdFilterMode: FirestoreParse.nullableStr(json['govIdFilterMode']),
      govIdShowWatermark: FirestoreParse.nullableBool(json['govIdShowWatermark']),
      govIdRotation: FirestoreParse.nullableInt(json['govIdRotation']),
      kycVerified: FirestoreParse.boolVal(json['kycVerified']),
      kycVerifiedAt: FirestoreParse.date(json['kycVerifiedAt']),
      kycVerifiedBy: FirestoreParse.nullableStr(json['kycVerifiedBy']),
      photoUrl: FirestoreParse.str(json['photoUrl'] ??
              json['photo'] ??
              json['avatarUrl'] ??
              json['avatar'] ??
              json['profilePhoto'] ??
              json['profilePhotoUrl'] ??
              json['studentPhoto'] ??
              json['studentPhotoUrl'] ??
              json['imageUrl'] ??
              json['image'] ??
              json['userPhoto']),
      avatarType: FirestoreParse.str(json['avatarType']),
      college: FirestoreParse.str(json['college']),
      course: FirestoreParse.str(json['course']),
      year: FirestoreParse.str(json['year']),
      emergencyContact: FirestoreParse.str(json['emergencyContact']),
      seatId: () {
        final raw = json.containsKey('seatId')
            ? json['seatId']
            : (json['seatNumber'] ?? json['seat'] ?? json['assignedSeat']);
        if (raw == null) return null;
        final s = raw.toString().trim();
        return s.isEmpty ? null : s;
      }(),
      sectionId: () {
        final raw = json.containsKey('sectionId') ? json['sectionId'] : json['requestedSectionId'];
        if (raw == null) return null;
        final s = raw.toString().trim();
        return s.isEmpty ? null : s;
      }(),
      previousSeatId: json['previousSeatId'] as String?,
      previousSectionId: json['previousSectionId'] as String?,
      planId: json['planId'] as String?,
      customPlanName: json['customPlanName'] as String?,
      customPlanFee: (json['customPlanFee'] as num?)?.toDouble() ?? (json['customFee'] as num?)?.toDouble(),
      isStickyCustomPrice: json['isStickyCustomPrice'] == true,
      customDiscountReason: json['customDiscountReason'] as String?,
      admissionDate: _parseDate(json['admissionDate']) ?? _parseDate(json['joiningDate']),
      planStartDate: _parseDate(json['planStartDate']),
      planEndDate: _parseDate(json['planEndDate']),
      graceEndDate: _parseDate(json['graceEndDate']),
      advanceRenewalActive: json['advanceRenewalActive'] == true,
      advanceStartDate: _parseDate(json['advanceStartDate']),
      advanceEndDate: _parseDate(json['advanceEndDate']),
      membershipStatus: _parseMembershipStatus(json['membershipStatus'] as String?),
      customFields: (json['customFields'] as Map<String, dynamic>?) ?? {},
      notes: json['notes'] as String?,
      userId: json['userId'] as String?,
      idCardUrl: json['idCardUrl'] as String?,
      createdAt: _parseDate(json['createdAt']),
      updatedAt: _parseDate(json['updatedAt']),
      deletedAt: _parseDate(json['deletedAt']),
      membershipNumber: json['membershipNumber'] as String?,
      bloodGroup: json['bloodGroup'] as String?,
      rollNumber: json['rollNumber'] as String?,
      blockedReason: json['blockedReason'] as String?,
      pendingDueBalance: (json['pendingDueBalance'] as num?)?.toDouble(),
      dueCycleLabel: json['dueCycleLabel'] as String?,
      dueCycleStart: _parseDate(json['dueCycleStart']),
      dueCycleEnd: _parseDate(json['dueCycleEnd']),
      dueReason: json['dueReason'] as String?,
      pinResetByAdmin: json['pinResetByAdmin'] == true,
      securityDepositAmount: (json['securityDepositAmount'] as num?)?.toDouble() ?? (json['securityDeposit'] as num?)?.toDouble(),
      isDepositRefunded: json['isDepositRefunded'] == true,
      depositRefundedAt: _parseDate(json['depositRefundedAt']),
      targetExamDate: _parseDate(json['targetExamDate']),
      targetExamName: json['targetExamName'] as String?,
      isFrozen: json['isFrozen'] == true,
      freezeStartDate: _parseDate(json['freezeStartDate']),
      freezeEndDate: _parseDate(json['freezeEndDate']),
      freezeReason: json['freezeReason'] as String?,
      hasPowerSurcharge: json['hasPowerSurcharge'] == true,
      powerSurchargeAmount: (json['powerSurchargeAmount'] as num?)?.toDouble(),
      walletBalance: (json['walletBalance'] as num?)?.toDouble() ?? 0.0,
      scheduledPlanId: json['scheduledPlanId'] as String?,
      scheduledPlanName: json['scheduledPlanName'] as String?,
      lastScannedAt: _parseDate(json['lastScannedAt']),
      paymentDueSince: _parseDate(json['paymentDueSince']),
      lastAcceptedPolicyAt: _parseDate(json['lastAcceptedPolicyAt'] ?? (json['customFields'] as Map?)?['lastAcceptedPolicyAt']),
      acceptedPolicyVersion: json['acceptedPolicyVersion'] as String? ?? (json['customFields'] as Map?)?['acceptedPolicyVersion'] as String?,
      remindedStages: (json['remindedStages'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'fatherName': fatherName,
      'phone': phone,
      'email': email,
      if (dob != null) 'dob': dob!.toIso8601String(),
      'gender': gender.name,
      'address': address,
      'pincode': pincode,
      'govIdType': govIdType.name,
      'govIdNumber': govIdNumber,
      'govIdImageUrl': govIdImageUrl,
      if (govIdBackImageUrl != null) 'govIdBackImageUrl': govIdBackImageUrl,
      if (govIdFilterMode != null) 'govIdFilterMode': govIdFilterMode,
      if (govIdShowWatermark != null) 'govIdShowWatermark': govIdShowWatermark,
      if (govIdRotation != null) 'govIdRotation': govIdRotation,
      'kycVerified': kycVerified,
      if (kycVerifiedAt != null) 'kycVerifiedAt': kycVerifiedAt!.toIso8601String(),
      if (kycVerifiedBy != null) 'kycVerifiedBy': kycVerifiedBy,
      'photoUrl': photoUrl,
      if (avatarType.isNotEmpty) 'avatarType': avatarType,
      'college': college,
      'course': course,
      'year': year,
      'emergencyContact': emergencyContact,
      if (seatId != null) 'seatId': seatId,
      if (sectionId != null) 'sectionId': sectionId,
      if (previousSeatId != null) 'previousSeatId': previousSeatId,
      if (previousSectionId != null) 'previousSectionId': previousSectionId,
      if (planId != null) 'planId': planId,
      if (customPlanName != null) 'customPlanName': customPlanName,
      if (customPlanFee != null) 'customPlanFee': customPlanFee,
      if (isStickyCustomPrice) 'isStickyCustomPrice': true,
      if (customDiscountReason != null) 'customDiscountReason': customDiscountReason,
      if (admissionDate != null) 'admissionDate': admissionDate!.toIso8601String(),
      if (planStartDate != null) 'planStartDate': planStartDate!.toIso8601String(),
      if (planEndDate != null) 'planEndDate': planEndDate!.toIso8601String(),
      if (graceEndDate != null) 'graceEndDate': graceEndDate!.toIso8601String(),
      'membershipStatus': membershipStatus.name,
      'customFields': customFields,
      if (notes != null) 'notes': notes,
      if (userId != null) 'userId': userId,
      if (idCardUrl != null) 'idCardUrl': idCardUrl,
      if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
      if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
      if (deletedAt != null) 'deletedAt': deletedAt!.toIso8601String(),
      if (membershipNumber != null) 'membershipNumber': membershipNumber,
      if (bloodGroup != null) 'bloodGroup': bloodGroup,
      if (rollNumber != null) 'rollNumber': rollNumber,
      if (blockedReason != null) 'blockedReason': blockedReason,
      if (pendingDueBalance != null) 'pendingDueBalance': pendingDueBalance,
      if (dueCycleLabel != null && dueCycleLabel!.isNotEmpty) 'dueCycleLabel': dueCycleLabel,
      if (dueCycleStart != null) 'dueCycleStart': dueCycleStart!.toIso8601String(),
      if (dueCycleEnd != null) 'dueCycleEnd': dueCycleEnd!.toIso8601String(),
      if (dueReason != null && dueReason!.isNotEmpty) 'dueReason': dueReason,
      if (pinResetByAdmin) 'pinResetByAdmin': true,
      if (securityDepositAmount != null) 'securityDepositAmount': securityDepositAmount,
      if (isDepositRefunded) 'isDepositRefunded': true,
      if (depositRefundedAt != null) 'depositRefundedAt': depositRefundedAt!.toIso8601String(),
      if (targetExamDate != null) 'targetExamDate': targetExamDate!.toIso8601String(),
      if (targetExamName != null) 'targetExamName': targetExamName,
      if (isFrozen) 'isFrozen': true,
      if (freezeStartDate != null) 'freezeStartDate': freezeStartDate!.toIso8601String(),
      if (freezeEndDate != null) 'freezeEndDate': freezeEndDate!.toIso8601String(),
      if (freezeReason != null) 'freezeReason': freezeReason,
      if (hasPowerSurcharge) 'hasPowerSurcharge': true,
      if (powerSurchargeAmount != null) 'powerSurchargeAmount': powerSurchargeAmount,
      if (walletBalance != null && walletBalance! > 0) 'walletBalance': walletBalance,
      if (scheduledPlanId != null) 'scheduledPlanId': scheduledPlanId,
      if (scheduledPlanName != null) 'scheduledPlanName': scheduledPlanName,
      if (lastScannedAt != null) 'lastScannedAt': lastScannedAt!.toIso8601String(),
      if (paymentDueSince != null) 'paymentDueSince': paymentDueSince!.toIso8601String(),
      if (lastAcceptedPolicyAt != null) 'lastAcceptedPolicyAt': lastAcceptedPolicyAt!.toIso8601String(),
      if (acceptedPolicyVersion != null) 'acceptedPolicyVersion': acceptedPolicyVersion,
      if (remindedStages.isNotEmpty) 'remindedStages': remindedStages,
    };
  }

  StudentModel copyWith({
    String? id,
    String? name,
    String? fatherName,
    String? phone,
    String? email,
    DateTime? dob,
    Gender? gender,
    String? address,
    String? pincode,
    GovIdType? govIdType,
    String? govIdNumber,
    String? govIdImageUrl,
    String? govIdBackImageUrl,
    String? govIdFilterMode,
    bool? govIdShowWatermark,
    int? govIdRotation,
    bool? kycVerified,
    DateTime? kycVerifiedAt,
    String? kycVerifiedBy,
    String? photoUrl,
    String? avatarType,
    String? college,
    String? course,
    String? year,
    String? emergencyContact,
    String? seatId,
    String? sectionId,
    bool clearSeat = false,
    String? previousSeatId,
    String? previousSectionId,
    String? planId,
    String? customPlanName,
    double? customPlanFee,
    bool? isStickyCustomPrice,
    String? customDiscountReason,
    DateTime? admissionDate,
    DateTime? planStartDate,
    DateTime? planEndDate,
    DateTime? graceEndDate,
    MembershipStatus? membershipStatus,
    Map<String, dynamic>? customFields,
    String? notes,
    String? userId,
    String? idCardUrl,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
    String? membershipNumber,
    String? bloodGroup,
    String? rollNumber,
    String? blockedReason,
    double? pendingDueBalance,
    String? dueCycleLabel,
    DateTime? dueCycleStart,
    DateTime? dueCycleEnd,
    String? dueReason,
    bool? pinResetByAdmin,
    double? securityDepositAmount,
    bool? isDepositRefunded,
    DateTime? depositRefundedAt,
    DateTime? targetExamDate,
    String? targetExamName,
    bool? isFrozen,
    DateTime? freezeStartDate,
    DateTime? freezeEndDate,
    String? freezeReason,
    bool clearFreeze = false,
    bool? hasPowerSurcharge,
    double? powerSurchargeAmount,
    double? walletBalance,
    String? scheduledPlanId,
    String? scheduledPlanName,
    bool clearScheduledPlan = false,
    DateTime? lastScannedAt,
    DateTime? paymentDueSince,
    DateTime? lastAcceptedPolicyAt,
    String? acceptedPolicyVersion,
    bool clearPolicyAccepted = false,
    List<String>? remindedStages,
    bool clearRemindedStages = false,
  }) {
    return StudentModel(
      id: id ?? this.id,
      name: name ?? this.name,
      fatherName: fatherName ?? this.fatherName,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      dob: dob ?? this.dob,
      gender: gender ?? this.gender,
      address: address ?? this.address,
      pincode: pincode ?? this.pincode,
      govIdType: govIdType ?? this.govIdType,
      govIdNumber: govIdNumber ?? this.govIdNumber,
      govIdImageUrl: govIdImageUrl ?? this.govIdImageUrl,
      govIdBackImageUrl: govIdBackImageUrl ?? this.govIdBackImageUrl,
      govIdFilterMode: govIdFilterMode ?? this.govIdFilterMode,
      govIdShowWatermark: govIdShowWatermark ?? this.govIdShowWatermark,
      govIdRotation: govIdRotation ?? this.govIdRotation,
      kycVerified: kycVerified ?? this.kycVerified,
      kycVerifiedAt: kycVerifiedAt ?? this.kycVerifiedAt,
      kycVerifiedBy: kycVerifiedBy ?? this.kycVerifiedBy,
      photoUrl: photoUrl ?? this.photoUrl,
      avatarType: avatarType ?? this.avatarType,
      college: college ?? this.college,
      course: course ?? this.course,
      year: year ?? this.year,
      emergencyContact: emergencyContact ?? this.emergencyContact,
      seatId: clearSeat ? null : (seatId ?? this.seatId),
      sectionId: clearSeat ? null : (sectionId ?? this.sectionId),
      previousSeatId: previousSeatId ?? this.previousSeatId,
      previousSectionId: previousSectionId ?? this.previousSectionId,
      planId: planId ?? this.planId,
      customPlanName: customPlanName ?? this.customPlanName,
      customPlanFee: customPlanFee ?? this.customPlanFee,
      isStickyCustomPrice: isStickyCustomPrice ?? this.isStickyCustomPrice,
      customDiscountReason: customDiscountReason ?? this.customDiscountReason,
      admissionDate: admissionDate ?? this.admissionDate,
      planStartDate: planStartDate ?? this.planStartDate,
      planEndDate: planEndDate ?? this.planEndDate,
      graceEndDate: graceEndDate ?? this.graceEndDate,
      membershipStatus: membershipStatus ?? this.membershipStatus,
      customFields: customFields ?? this.customFields,
      notes: notes ?? this.notes,
      userId: userId ?? this.userId,
      idCardUrl: idCardUrl ?? this.idCardUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      membershipNumber: membershipNumber ?? this.membershipNumber,
      bloodGroup: bloodGroup ?? this.bloodGroup,
      rollNumber: rollNumber ?? this.rollNumber,
      blockedReason: blockedReason ?? this.blockedReason,
      pendingDueBalance: pendingDueBalance ?? this.pendingDueBalance,
      dueCycleLabel: dueCycleLabel ?? this.dueCycleLabel,
      dueCycleStart: dueCycleStart ?? this.dueCycleStart,
      dueCycleEnd: dueCycleEnd ?? this.dueCycleEnd,
      dueReason: dueReason ?? this.dueReason,
      pinResetByAdmin: pinResetByAdmin ?? this.pinResetByAdmin,
      securityDepositAmount: securityDepositAmount ?? this.securityDepositAmount,
      isDepositRefunded: isDepositRefunded ?? this.isDepositRefunded,
      depositRefundedAt: depositRefundedAt ?? this.depositRefundedAt,
      targetExamDate: targetExamDate ?? this.targetExamDate,
      targetExamName: targetExamName ?? this.targetExamName,
      isFrozen: clearFreeze ? false : (isFrozen ?? this.isFrozen),
      freezeStartDate: clearFreeze ? null : (freezeStartDate ?? this.freezeStartDate),
      freezeEndDate: clearFreeze ? null : (freezeEndDate ?? this.freezeEndDate),
      freezeReason: clearFreeze ? null : (freezeReason ?? this.freezeReason),
      hasPowerSurcharge: hasPowerSurcharge ?? this.hasPowerSurcharge,
      powerSurchargeAmount: powerSurchargeAmount ?? this.powerSurchargeAmount,
      walletBalance: walletBalance ?? this.walletBalance,
      scheduledPlanId: clearScheduledPlan ? null : (scheduledPlanId ?? this.scheduledPlanId),
      scheduledPlanName: clearScheduledPlan ? null : (scheduledPlanName ?? this.scheduledPlanName),
      lastScannedAt: lastScannedAt ?? this.lastScannedAt,
      paymentDueSince: paymentDueSince ?? this.paymentDueSince,
      lastAcceptedPolicyAt: clearPolicyAccepted ? null : (lastAcceptedPolicyAt ?? this.lastAcceptedPolicyAt),
      acceptedPolicyVersion: clearPolicyAccepted ? null : (acceptedPolicyVersion ?? this.acceptedPolicyVersion),
      remindedStages: clearRemindedStages ? const [] : (remindedStages ?? this.remindedStages),
    );
  }

  static Gender _parseGender(String? g) {
    switch (g) {
      case 'female':
        return Gender.female;
      case 'other':
        return Gender.other;
      case 'male':
      default:
        return Gender.male;
    }
  }

  static GovIdType _parseGovIdType(String? t) {
    switch (t?.toLowerCase()) {
      case 'pan':
        return GovIdType.pan;
      case 'drivinglicence':
      case 'drivinglicense':
      case 'dl':
        return GovIdType.drivingLicence;
      case 'voterid':
      case 'voter':
      case 'epic':
        return GovIdType.voterId;
      case 'passport':
        return GovIdType.passport;
      case 'collegeid':
      case 'college':
      case 'studentid':
        return GovIdType.collegeId;
      case 'other':
        return GovIdType.other;
      case 'aadhaar':
      default:
        return GovIdType.aadhaar;
    }
  }

  static MembershipStatus _parseMembershipStatus(String? s) {
    switch (s) {
      case 'expired':
        return MembershipStatus.expired;
      case 'grace':
        return MembershipStatus.grace;
      case 'pending':
        return MembershipStatus.pending;
      case 'inactive':
        return MembershipStatus.inactive;
      case 'archived':
        return MembershipStatus.archived;
      case 'blocked':
        return MembershipStatus.blocked;
      case 'active':
      default:
        return MembershipStatus.active;
    }
  }

  static DateTime? _parseDate(dynamic date) {
    if (date == null) return null;
    if (date is DateTime) return date;
    if (date is Timestamp) return date.toDate();
    if (date is int) return DateTime.fromMillisecondsSinceEpoch(date);
    if (date is String) return DateTime.tryParse(date);
    try {
      final dynamic d = date;
      final res = d.toDate();
      if (res is DateTime) return res;
    } catch (_) { /* intentionally silent */ }
    return null;
  }

  /// Public alias for _parseDate — allows external callers to reuse date parsing logic.
  static DateTime? parseDateStatic(dynamic date) => _parseDate(date);

  /// Real-time dynamic evaluation of student membership status.
  /// Re-evaluates based on current wall-clock time and planEndDate even if
  /// the stored Firestore string has not been updated yet.
  MembershipStatus get effectiveMembershipStatus => effectiveStatusWithGrace(0);

  /// Real-time dynamic evaluation of student membership status using library [gracePeriodDays].
  /// Starts grace immediately at midnight after [planEndDate] for [gracePeriodDays] days.
  MembershipStatus effectiveStatusWithGrace(int gracePeriodDays) {
    if (membershipStatus == MembershipStatus.blocked) return MembershipStatus.blocked;
    if (membershipStatus == MembershipStatus.pending) return MembershipStatus.pending;
    if (membershipStatus == MembershipStatus.inactive || membershipStatus == MembershipStatus.archived) {
      return membershipStatus;
    }
    final now = DateTime.now();
    if (planEndDate != null) {
      final planEndInclusive = DateTime(
        planEndDate!.year,
        planEndDate!.month,
        planEndDate!.day,
        23, 59, 59, 999,
      );
      if (now.isAfter(planEndInclusive)) {
        if (gracePeriodDays > 0) {
          final autoGraceEnd = DateTime(
            planEndDate!.year,
            planEndDate!.month,
            planEndDate!.day + gracePeriodDays,
            23, 59, 59, 999,
          );
          if (now.isBefore(autoGraceEnd) || now.isAtSameMomentAs(autoGraceEnd)) {
            return MembershipStatus.grace;
          }
          return MembershipStatus.expired;
        } else if (graceEndDate != null) {
          final graceEndInclusive = DateTime(
            graceEndDate!.year,
            graceEndDate!.month,
            graceEndDate!.day,
            23, 59, 59, 999,
          );
          if (now.isBefore(graceEndInclusive) || now.isAtSameMomentAs(graceEndInclusive)) {
            return MembershipStatus.grace;
          }
          return MembershipStatus.expired;
        } else if (membershipStatus == MembershipStatus.grace) {
          return MembershipStatus.grace;
        }
        return MembershipStatus.expired;
      }
    }
    if (membershipStatus == MembershipStatus.grace) {
      return MembershipStatus.grace;
    }
    return MembershipStatus.active;
  }

  /// Dynamic evaluation: student is genuinely active ONLY if:
  /// 1. Not currently frozen on study leave
  /// 2. Status is marked active or grace
  /// 3. Plan end date is in the future (or within grace period)
  bool get isEffectivelyActive {
    if (isCurrentlyFrozen) return false;
    if (membershipStatus != MembershipStatus.active &&
        membershipStatus != MembershipStatus.grace) {
      return false;
    }
    if (planEndDate == null) return false;
    final now = DateTime.now();
    final planEndInclusive = DateTime(
      planEndDate!.year,
      planEndDate!.month,
      planEndDate!.day,
      23, 59, 59, 999,
    );
    if (now.isBefore(planEndInclusive) || now.isAtSameMomentAs(planEndInclusive)) {
      return true;
    }
    if (graceEndDate != null) {
      final graceEndInclusive = DateTime(
        graceEndDate!.year,
        graceEndDate!.month,
        graceEndDate!.day,
        23, 59, 59, 999,
      );
      if (now.isBefore(graceEndInclusive) || now.isAtSameMomentAs(graceEndInclusive)) {
        return true;
      }
    } else if (membershipStatus == MembershipStatus.grace) {
      return true;
    }
    return false;
  }

  /// Grace-aware active check using live library [gracePeriodDays].
  bool isEffectivelyActiveWithGrace(int gracePeriodDays) {
    if (isCurrentlyFrozen || planEndDate == null) return false;
    final eff = effectiveStatusWithGrace(gracePeriodDays);
    return eff == MembershipStatus.active || eff == MembershipStatus.grace;
  }

  /// Grace-aware expiry check using live library [gracePeriodDays].
  bool isExpiredWithGrace(int gracePeriodDays) {
    return effectiveStatusWithGrace(gracePeriodDays) == MembershipStatus.expired;
  }

  /// True if the student's plan has expired based on current time and grace period
  bool get isExpired {
    if (membershipStatus == MembershipStatus.expired) return true;
    if (planEndDate == null) return false;
    final now = DateTime.now();
    if (graceEndDate != null) {
      final graceEndInclusive = DateTime(
        graceEndDate!.year,
        graceEndDate!.month,
        graceEndDate!.day,
        23, 59, 59, 999,
      );
      if (now.isBefore(graceEndInclusive) || now.isAtSameMomentAs(graceEndInclusive)) {
        return false;
      }
    } else if (membershipStatus == MembershipStatus.grace) {
      return false;
    }
    final planEndInclusive = DateTime(
      planEndDate!.year,
      planEndDate!.month,
      planEndDate!.day,
      23, 59, 59, 999,
    );
    return now.isAfter(planEndInclusive);
  }

  /// Days remaining until plan expires (negative if already expired)
  int? get daysRemaining {
    if (planEndDate == null) return null;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final end = DateTime(planEndDate!.year, planEndDate!.month, planEndDate!.day);
    return end.difference(today).inDays;
  }

  /// Single source of truth for remaining grace days.
  /// Prioritizes live [gracePeriodDays] from admin settings over stored [graceEndDate].
  int graceDaysRemainingWith(int gracePeriodDays) {
    final days = daysRemaining;
    if (days != null && days < 0 && gracePeriodDays > 0) {
      return (gracePeriodDays + days).clamp(0, gracePeriodDays);
    }
    final now = DateTime.now();
    final todayMid = DateTime(now.year, now.month, now.day);
    if (graceEndDate != null) {
      final gEndMid = DateTime(graceEndDate!.year, graceEndDate!.month, graceEndDate!.day);
      return gEndMid.difference(todayMid).inDays.clamp(0, 999);
    }
    return 0;
  }

  /// Evaluates whether the student has predictive churn risk using live [gracePeriodDays].
  /// Risk factors per Blueprint Section 4:
  /// 1. Currently in grace period
  /// 2. Has outstanding fee balance (> 0)
  /// 3. Plan expired without renewal
  bool isAtChurnRiskWith(int gracePeriodDays) {
    final eff = effectiveStatusWithGrace(gracePeriodDays);
    if (eff == MembershipStatus.grace || membershipStatus == MembershipStatus.grace) {
      return true;
    }
    if (eff == MembershipStatus.expired || membershipStatus == MembershipStatus.expired || isExpired) {
      return true;
    }
    final due = pendingDueBalance ?? 0;
    if (due > 0) return true;
    return false;
  }

  /// Current 1-indexed day inside the grace window (e.g., Day 2 of 3).
  int graceDayNumberWith(int gracePeriodDays) {
    final days = daysRemaining;
    if (days != null && days < 0 && gracePeriodDays > 0) {
      return (-days).clamp(1, gracePeriodDays);
    }
    return 1;
  }

  /// Evaluates whether the student has predictive churn risk.
  bool get isAtChurnRisk => isAtChurnRiskWith(0);

  /// Explanatory reason for churn risk
  String? get churnRiskReason => churnRiskReasonWithGrace(3);

  String? churnRiskReasonWithGrace(int gracePeriodDays) {
    final effStatus = effectiveStatusWithGrace(gracePeriodDays);
    if (membershipStatus == MembershipStatus.grace || effStatus == MembershipStatus.grace) {
      final days = graceDaysRemainingWith(gracePeriodDays);
      if (graceEndDate != null || (daysRemaining != null && daysRemaining! < 0)) {
        return days <= 0 ? 'Grace period ending today' : 'In grace period ($days days left)';
      }
      return 'In grace period';
    }
    if (membershipStatus == MembershipStatus.expired || isExpired) {
      final days = daysRemaining;
      return days != null && days < 0
          ? 'Expired ${-days}d ago without renewal'
          : 'Membership expired without renewal';
    }
    final due = pendingDueBalance ?? 0;
    if (due > 0) {
      return 'Unpaid dues ₹${due.toStringAsFixed(0)} pending';
    }
    return null;
  }
}
