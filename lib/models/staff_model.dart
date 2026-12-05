enum StaffRole { owner, admin, manager, operator, viewer }

class StaffModel {
  final String id;
  final String libraryId;
  final String userId;
  final String email;
  final String name;
  final StaffRole role;
  final bool canManageSeats;
  final bool canRecordPayments;
  final bool canManageStudents;
  final bool canDeleteStudents;
  final bool canViewRevenue;
  final bool canManageSettings;
  final bool canManagePlans;
  final bool canExportData;
  final bool canManageRequests;
  final bool canViewAuditLog;
  final bool canVoidReceipts;
  final bool canEditAdmissionDates;
  final DateTime createdAt;
  final DateTime? updatedAt;

  StaffModel({
    required this.id,
    required this.libraryId,
    required this.userId,
    required this.email,
    required this.name,
    required this.role,
    required this.canManageSeats,
    required this.canRecordPayments,
    required this.canManageStudents,
    required this.canDeleteStudents,
    required this.canViewRevenue,
    required this.canManageSettings,
    this.canManagePlans = true,
    this.canExportData = false,
    this.canManageRequests = true,
    this.canViewAuditLog = false,
    this.canVoidReceipts = false,
    this.canEditAdmissionDates = false,
    required this.createdAt,
    this.updatedAt,
  });

  factory StaffModel.defaultForRole({
    required String id,
    required String libraryId,
    required String userId,
    required String email,
    required String name,
    required StaffRole role,
  }) {
    switch (role) {
      case StaffRole.owner:
      case StaffRole.admin:
        return StaffModel(
          id: id,
          libraryId: libraryId,
          userId: userId,
          email: email,
          name: name,
          role: role,
          canManageSeats: true,
          canRecordPayments: true,
          canManageStudents: true,
          canDeleteStudents: true,
          canViewRevenue: true,
          canManageSettings: true,
          canManagePlans: true,
          canExportData: true,
          canManageRequests: true,
          canViewAuditLog: true,
          canVoidReceipts: true,
          canEditAdmissionDates: true,
          createdAt: DateTime.now(),
        );
      case StaffRole.manager:
        return StaffModel(
          id: id,
          libraryId: libraryId,
          userId: userId,
          email: email,
          name: name,
          role: role,
          canManageSeats: true,
          canRecordPayments: true,
          canManageStudents: true,
          canDeleteStudents: false,
          canViewRevenue: true,
          canManageSettings: false,
          canManagePlans: true,
          canExportData: false,
          canManageRequests: true,
          canViewAuditLog: true,
          canVoidReceipts: false,
          canEditAdmissionDates: true,
          createdAt: DateTime.now(),
        );
      case StaffRole.operator:
        return StaffModel(
          id: id,
          libraryId: libraryId,
          userId: userId,
          email: email,
          name: name,
          role: role,
          canManageSeats: true,
          canRecordPayments: true,
          canManageStudents: false,
          canDeleteStudents: false,
          canViewRevenue: false,
          canManageSettings: false,
          canManagePlans: false,
          canExportData: false,
          canManageRequests: false,
          canViewAuditLog: false,
          canVoidReceipts: false,
          canEditAdmissionDates: false,
          createdAt: DateTime.now(),
        );
      case StaffRole.viewer:
        return StaffModel(
          id: id,
          libraryId: libraryId,
          userId: userId,
          email: email,
          name: name,
          role: role,
          canManageSeats: false,
          canRecordPayments: false,
          canManageStudents: false,
          canDeleteStudents: false,
          canViewRevenue: true,
          canManageSettings: false,
          canManagePlans: false,
          canExportData: false,
          canManageRequests: false,
          canViewAuditLog: true,
          canVoidReceipts: false,
          canEditAdmissionDates: false,
          createdAt: DateTime.now(),
        );
    }
  }

  factory StaffModel.fromJson(Map<String, dynamic> json) {
    final role = _parseRole(json['role'] as String?);
    return StaffModel(
      id: json['id'] as String? ?? '',
      libraryId: json['libraryId'] as String? ?? '',
      userId: json['userId'] as String? ?? '',
      email: json['email'] as String? ?? '',
      name: json['name'] as String? ?? '',
      role: role,
      canManageSeats: json['canManageSeats'] as bool? ?? true,
      canRecordPayments: json['canRecordPayments'] as bool? ?? true,
      canManageStudents: json['canManageStudents'] as bool? ?? true,
      canDeleteStudents: json['canDeleteStudents'] as bool? ?? false,
      canViewRevenue: json['canViewRevenue'] as bool? ?? false,
      canManageSettings: json['canManageSettings'] as bool? ?? false,
      canManagePlans: json['canManagePlans'] as bool? ??
          (role == StaffRole.owner || role == StaffRole.admin || role == StaffRole.manager),
      canExportData: json['canExportData'] as bool? ??
          (role == StaffRole.owner || role == StaffRole.admin),
      canManageRequests: json['canManageRequests'] as bool? ??
          (role != StaffRole.operator),
      canViewAuditLog: json['canViewAuditLog'] as bool? ??
          (role == StaffRole.owner || role == StaffRole.admin || role == StaffRole.manager || role == StaffRole.viewer),
      canVoidReceipts: json['canVoidReceipts'] as bool? ??
          (role == StaffRole.owner || role == StaffRole.admin),
      canEditAdmissionDates: json['canEditAdmissionDates'] as bool? ??
          (role == StaffRole.owner || role == StaffRole.admin || role == StaffRole.manager),
      createdAt: _parseDate(json['createdAt']) ?? DateTime.now(),
      updatedAt: _parseDate(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'libraryId': libraryId,
      'userId': userId,
      'email': email,
      'name': name,
      'role': role.name,
      'canManageSeats': canManageSeats,
      'canRecordPayments': canRecordPayments,
      'canManageStudents': canManageStudents,
      'canDeleteStudents': canDeleteStudents,
      'canViewRevenue': canViewRevenue,
      'canManageSettings': canManageSettings,
      'canManagePlans': canManagePlans,
      'canExportData': canExportData,
      'canManageRequests': canManageRequests,
      'canViewAuditLog': canViewAuditLog,
      'canVoidReceipts': canVoidReceipts,
      'canEditAdmissionDates': canEditAdmissionDates,
      'createdAt': createdAt.toIso8601String(),
      if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
    };
  }

  StaffModel copyWith({
    String? id,
    String? libraryId,
    String? userId,
    String? email,
    String? name,
    StaffRole? role,
    bool? canManageSeats,
    bool? canRecordPayments,
    bool? canManageStudents,
    bool? canDeleteStudents,
    bool? canViewRevenue,
    bool? canManageSettings,
    bool? canManagePlans,
    bool? canExportData,
    bool? canManageRequests,
    bool? canViewAuditLog,
    bool? canVoidReceipts,
    bool? canEditAdmissionDates,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return StaffModel(
      id: id ?? this.id,
      libraryId: libraryId ?? this.libraryId,
      userId: userId ?? this.userId,
      email: email ?? this.email,
      name: name ?? this.name,
      role: role ?? this.role,
      canManageSeats: canManageSeats ?? this.canManageSeats,
      canRecordPayments: canRecordPayments ?? this.canRecordPayments,
      canManageStudents: canManageStudents ?? this.canManageStudents,
      canDeleteStudents: canDeleteStudents ?? this.canDeleteStudents,
      canViewRevenue: canViewRevenue ?? this.canViewRevenue,
      canManageSettings: canManageSettings ?? this.canManageSettings,
      canManagePlans: canManagePlans ?? this.canManagePlans,
      canExportData: canExportData ?? this.canExportData,
      canManageRequests: canManageRequests ?? this.canManageRequests,
      canViewAuditLog: canViewAuditLog ?? this.canViewAuditLog,
      canVoidReceipts: canVoidReceipts ?? this.canVoidReceipts,
      canEditAdmissionDates: canEditAdmissionDates ?? this.canEditAdmissionDates,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  static StaffRole _parseRole(String? val) {
    switch (val) {
      case 'owner':
        return StaffRole.owner;
      case 'admin':
        return StaffRole.admin;
      case 'manager':
        return StaffRole.manager;
      case 'viewer':
        return StaffRole.viewer;
      case 'operator':
      default:
        return StaffRole.operator;
    }
  }

  static DateTime? _parseDate(dynamic val) {
    if (val == null) return null;
    if (val is String) return DateTime.tryParse(val);
    return null;
  }
}
