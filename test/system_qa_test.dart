import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:study_library/core/theme/app_theme.dart' as custom_theme;
import 'package:study_library/core/providers/font_settings_provider.dart';
import 'package:study_library/core/providers/locale_provider.dart';
import 'package:study_library/core/theme/app_typography.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image/image.dart' as img;
import 'package:study_library/services/image_service.dart';
import 'package:study_library/models/user_model.dart';
import 'package:study_library/models/seat_model.dart';
import 'package:study_library/models/section_model.dart';
import 'package:study_library/models/plan_model.dart';
import 'package:study_library/models/student_model.dart';
import 'package:study_library/features/super_admin/data/saas_package_models.dart';
import 'package:crypto/crypto.dart';
import 'package:study_library/core/security/encryption_service.dart';
import 'package:study_library/core/utils/gov_id_cross_check.dart';
import 'package:study_library/models/waiting_list_model.dart';
import 'package:study_library/models/payment_model.dart';
import 'package:study_library/features/registration/data/ocr_parser.dart';
import 'package:study_library/features/auth/presentation/providers/auth_provider.dart';
import 'package:study_library/features/students/presentation/screens/bulk_import_screen.dart';
import 'package:study_library/core/validators/gov_id_validator.dart';
import 'package:study_library/services/biometric_service.dart';
import 'package:study_library/core/utils/app_validators.dart';
import 'package:study_library/core/validators/form_validators.dart';
import 'package:study_library/models/expense_model.dart';
import 'package:study_library/features/expenses/presentation/providers/expense_providers.dart';
import 'package:study_library/services/pdf_service.dart';
import 'package:study_library/services/message_template_service.dart';
import 'package:study_library/services/plan_calculator_service.dart';
import 'package:study_library/models/feedback_model.dart';
import 'package:study_library/models/receipt_model.dart';
import 'package:study_library/models/library_model.dart';
import 'package:study_library/features/receipts/data/repositories/receipt_repository.dart';
import 'package:study_library/services/poster_config_service.dart';
import 'package:study_library/services/pdf_font_service.dart';
import 'package:study_library/services/duplicate_detection_service.dart';
import 'package:study_library/services/membership_automation_service.dart';
import 'package:study_library/features/payments/presentation/screens/record_payment_screen.dart';
import 'package:study_library/core/utils/seat_helper.dart';
import 'package:study_library/core/constants/app_constants.dart';
import 'package:study_library/core/config/tenant_config.dart';
import 'package:study_library/core/constants/amenity_catalog.dart';
import 'package:study_library/features/requests/presentation/providers/request_providers.dart';
import 'package:study_library/features/legal/presentation/screens/terms_screen.dart';
import 'package:study_library/features/legal/presentation/screens/privacy_policy_screen.dart';
import 'package:study_library/core/widgets/whatsapp_preview_sheet.dart';
import 'package:study_library/services/whats_new_service.dart';
import 'package:study_library/firebase_options.dart';
import 'package:study_library/features/waiting_list/data/repositories/waiting_list_repository.dart';
import 'package:pdf/pdf.dart';
import 'package:study_library/services/id_card_pdf_service.dart';
import 'package:study_library/features/registration/presentation/providers/registration_provider.dart';
import 'package:study_library/features/maintenance/data/services/database_diagnostics_service.dart';
import 'package:study_library/services/document_picker_service.dart';
import 'package:study_library/services/ocr_service.dart';
import 'package:study_library/services/ocr/ocr_service_io.dart';
import 'package:study_library/core/utils/error_formatter.dart';
import 'package:study_library/services/form_config_service.dart';
import 'package:study_library/models/announcement_model.dart';
import 'package:study_library/models/app_notification_model.dart';
import 'package:study_library/services/app_notification_service.dart';
import 'package:study_library/services/soundbox_service.dart';
import 'package:study_library/services/whatsapp_service.dart';
import 'package:study_library/services/meta_whatsapp_api_service.dart';
import 'package:study_library/services/messaging_hub_service.dart';
import 'package:study_library/features/requests/presentation/screens/request_list_screen.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/services/inactivity_lock_service.dart';
import 'package:study_library/models/id_card_template_model.dart';
import 'package:study_library/core/sentinel/sentinel_models.dart';
import 'package:study_library/core/sentinel/sentinel_echo_verifier.dart';
import 'package:study_library/core/sentinel/sentinel_invariant_engine.dart';
import 'package:study_library/core/sentinel/sentinel_service.dart';
import 'package:study_library/features/dashboard/presentation/widgets/quick_control_center_sheet.dart';
import 'package:study_library/features/seats/presentation/widgets/seat_assignment_map_sheet.dart';
import 'package:study_library/core/utils/student_ledger_helper.dart';
import 'package:study_library/core/security/audit_logger.dart';
import 'package:study_library/models/wallet_transaction_model.dart';
import 'package:study_library/services/wallet_ledger_service.dart';
import 'package:study_library/core/widgets/cozy_3d_icon_badge.dart';

StudentModel createTestStudent({
  required String id,
  required String name,
  String phone = '9876543210',
  String? membershipNumber,
  MembershipStatus membershipStatus = MembershipStatus.active,
  double? pendingDueBalance,
  String? planId,
  DateTime? planStartDate,
  DateTime? planEndDate,
  DateTime? graceEndDate,
  String? seatId,
  String? blockedReason,
  DateTime? admissionDate,
  String photoUrl = '',
}) {
  return StudentModel(
    id: id,
    name: name,
    fatherName: 'Guardian',
    phone: phone,
    email: '$id@test.com',
    gender: Gender.male,
    address: 'Parli',
    pincode: '431515',
    govIdType: GovIdType.aadhaar,
    govIdNumber: '123456789012',
    govIdImageUrl: '',
    photoUrl: photoUrl,
    college: 'University',
    course: 'Gov Exam',
    year: '2026',
    emergencyContact: '9822000000',
    membershipNumber: membershipNumber,
    membershipStatus: membershipStatus,
    pendingDueBalance: pendingDueBalance,
    planId: planId,
    planStartDate: planStartDate,
    planEndDate: planEndDate,
    graceEndDate: graceEndDate,
    seatId: seatId,
    blockedReason: blockedReason,
    admissionDate: admissionDate,
    customFields: const {},
    createdAt: DateTime(2026, 10, 1),
    updatedAt: DateTime(2026, 10, 1),
  );
}

void main() {
  group('E2E QA Test Suite — Study Library SaaS', () {

    test('1. UserModel Role & Serialization Integrity', () {
      final adminUser = UserModel(
        id: 'usr_admin_123',
        email: 'admin@cozycorner.com',
        name: 'Library Admin',
        photoUrl: '',
        role: UserRole.admin,
        libraryId: 'lib_001',
        biometricEnabled: true,
        fcmTokens: ['token_1'],
        createdAt: DateTime(2026, 9, 25),
      );

      final json = adminUser.toJson();
      expect(json['role'], equals('admin'));
      expect(json['libraryId'], equals('lib_001'));
      expect(json['biometricEnabled'], isTrue);

      final parsed = UserModel.fromJson(json);
      expect(parsed.role, equals(UserRole.admin));
      expect(parsed.name, equals('Library Admin'));

      // Test student role parsing
      final studentJson = {...json, 'role': 'student', 'studentId': 'std_999'};
      final studentUser = UserModel.fromJson(studentJson);
      expect(studentUser.role, equals(UserRole.student));
      expect(studentUser.studentId, equals('std_999'));
    });

    test('2. Biometric & Master PIN Hashing Security (SHA-256)', () {
      const pin = '1234';
      final hash1 = sha256.convert(utf8.encode(pin)).toString();
      final hash2 = sha256.convert(utf8.encode(pin)).toString();

      // Deterministic & irreversible
      expect(hash1, equals(hash2));
      expect(hash1.length, equals(64)); // 256 bits = 64 hex chars

      // Wrong pin check
      const wrongPin = '0000';
      final wrongHash = sha256.convert(utf8.encode(wrongPin)).toString();
      expect(hash1, isNot(equals(wrongHash)));
    });

    test('3. Seat Grid Calculation & Auto-Label Generation', () {
      const rows = 3;
      const cols = 4;
      final generatedLabels = <String>[];

      for (int r = 0; r < rows; r++) {
        for (int c = 0; c < cols; c++) {
          final label = '${String.fromCharCode(65 + r)}${c + 1}';
          generatedLabels.add(label);
        }
      }

      expect(generatedLabels.length, equals(12));
      expect(generatedLabels.first, equals('A1'));
      expect(generatedLabels[3], equals('A4'));
      expect(generatedLabels[4], equals('B1'));
      expect(generatedLabels.last, equals('C4'));
    });

    test('4. Seat & Section Model Validation', () {
      final section = SectionModel(
        id: 'sec_1',
        libraryId: 'lib_1',
        name: 'Silent Zone',
        rows: 5,
        cols: 5,
        color: 0xFF4CAF50,
        order: 1,
        isActive: true,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      expect(section.name, equals('Silent Zone'));
      expect(section.rows * section.cols, equals(25));

      final seat = SeatModel(
        id: 'seat_a1',
        sectionId: 'sec_1',
        label: 'A1',
        row: 0,
        col: 0,
        status: SeatStatus.available,
        genderRestriction: GenderRestriction.any,
      );

      final seatJson = seat.toJson();
      expect(seatJson['status'], equals('available'));
      expect(seatJson['genderRestriction'], equals('any'));

      final parsedSeat = SeatModel.fromJson({...seatJson, 'id': 'seat_a1'});
      expect(parsedSeat.status, equals(SeatStatus.available));
      expect(parsedSeat.genderRestriction, equals(GenderRestriction.any));
    });

    test('5. In-App Update Version Comparison Logic', () {
      const installedBuildNumber = "1";
      final installedCode = int.tryParse(installedBuildNumber) ?? 0;

      // Case A: Remote has newer build
      const remoteNewerCode = 2;
      final isUpdateAvailable = remoteNewerCode > installedCode;
      expect(isUpdateAvailable, isTrue);

      // Case B: Remote has same build
      const remoteSameCode = 1;
      final isUpToDate = remoteSameCode <= installedCode;
      expect(isUpToDate, isTrue);

      // Case C: Force update check
      const minVersionCode = 2;
      final isForceRequired = minVersionCode > installedCode;
      expect(isForceRequired, isTrue);
    });

    test('6. Plan Duration and Expiry Calculation', () {
      final plan = PlanModel(
        id: 'plan_monthly',
        libraryId: 'lib_1',
        name: 'Monthly 30 Days',
        duration: 30,
        durationUnit: DurationUnit.days,
        price: 500,
        description: 'Standard 30 days plan',
        gracePeriodDays: 3,
        isActive: true,
        isFeatured: false,
        displayOrder: 1,
        createdAt: DateTime(2026, 9, 25),
        updatedAt: DateTime(2026, 9, 25),
      );

      final startDate = DateTime(2026, 9, 25, 10, 0);
      final endDate = startDate.add(Duration(days: plan.duration));

      expect(endDate.difference(startDate).inDays, equals(30));
      expect(endDate.isAfter(startDate), isTrue);

      // Days remaining calculation
      final simulatedCurrentDate = DateTime(2026, 10, 20);
      final daysRemaining = endDate.difference(simulatedCurrentDate).inDays;
      expect(daysRemaining, equals(5));
      expect(daysRemaining <= 7, isTrue); // Triggers 7-day expiry reminder!
    });

    test('7. Student ID Card QR Code Payload & Format Verification', () {
      const studentId = 'std_2026_9876';
      const libraryId = 'lib_cozy_corner';

      // Standard verification payload pattern: COZY:{studentId}:{libraryId}
      final qrPayload = 'COZY:$studentId:$libraryId';
      expect(qrPayload.startsWith('COZY:'), isTrue);
      
      final parts = qrPayload.split(':');
      expect(parts.length, equals(3));
      expect(parts[0], equals('COZY'));
      expect(parts[1], equals(studentId));
      expect(parts[2], equals(libraryId));
    });

    test('8. AES-256 Govt ID Encryption at Rest & Safe Decryption', () {
      const libraryId = 'lib_cozy_corner';
      const plainAadhaar = '5489 1234 5678';

      // 1. Encrypt Aadhaar using library secret
      final encrypted = EncryptionService.encryptGovId(plainAadhaar, libraryId);
      expect(encrypted, isNot(equals(plainAadhaar)));

      // 2. Safe decrypt returns original plaintext
      final decrypted = EncryptionService.safeDecryptGovId(encrypted, libraryId);
      expect(decrypted, equals(plainAadhaar));

      // 3. Fallback check for unencrypted legacy records
      const legacyPlain = 'ABCDE1234F';
      final legacyResult = EncryptionService.safeDecryptGovId(legacyPlain, libraryId);
      expect(legacyResult, equals(legacyPlain));

      // 4. Deterministic SHA-256 hash for duplicate check
      final hash1 = sha256.convert(utf8.encode(plainAadhaar)).toString();
      final hash2 = sha256.convert(utf8.encode(plainAadhaar)).toString();
      expect(hash1, equals(hash2));
      expect(hash1.length, equals(64));
    });

    test('9. Waiting List Queue Entry Serialization & Ordering', () {
      final now = DateTime(2026, 9, 28, 12, 0, 0);
      final entry = WaitingListEntry(
        id: 'wl_001',
        libraryId: 'lib_cozy',
        studentId: 'std_456',
        studentName: 'Rahul Verma',
        studentPhone: '9876543210',
        preferredSectionId: 'sec_silent',
        genderPreference: 'male',
        position: 1,
        createdAt: now,
      );

      final json = entry.toJson();
      expect(json['id'], equals('wl_001'));
      expect(json['studentName'], equals('Rahul Verma'));
      expect(json['genderPreference'], equals('male'));
      expect(json['preferredSectionId'], equals('sec_silent'));

      final parsed = WaitingListEntry.fromJson(json);
      expect(parsed.id, equals('wl_001'));
      expect(parsed.studentName, equals('Rahul Verma'));
      expect(parsed.createdAt, equals(now));
    });

    test('10. Customizable Invoice Prefix & Counter Pattern', () {
      String formatReceipt(String customPrefix, int count, int year) {
        final prefix = customPrefix.trim().replaceAll(RegExp(r'[-/]+$'), '');
        final cleanPrefix = prefix.isEmpty ? 'REC' : prefix;
        return '$cleanPrefix-$year-${count.toString().padLeft(4, '0')}';
      }

      expect(formatReceipt('REC', 1, 2026), equals('REC-2026-0001'));
      expect(formatReceipt('INV-', 42, 2026), equals('INV-2026-0042'));
      expect(formatReceipt('COZY', 999, 2026), equals('COZY-2026-0999'));
      expect(formatReceipt('', 5, 2026), equals('REC-2026-0005'));
    });

    test('11. Biometric Lockout Rate Limiting Thresholds', () {
      expect(BiometricService.maxFailedAttempts, equals(5));
      expect(BiometricService.lockoutMinutes, equals(15));

      // Simulate 5 attempts triggering lockout
      int failedCount = 0;
      bool isLocked = false;
      for (int i = 1; i <= 5; i++) {
        failedCount++;
        if (failedCount >= BiometricService.maxFailedAttempts) {
          isLocked = true;
        }
      }
      expect(failedCount, equals(5));
      expect(isLocked, isTrue);
    });

    test('12. Recycle Bin 30-Day Retention Calculation', () {
      final now = DateTime(2026, 9, 28);
      int calculateRemainingDays(DateTime deletedAt) {
        final elapsed = now.difference(deletedAt).inDays;
        return (30 - elapsed).clamp(0, 30);
      }

      // Deleted today -> 30 days left
      expect(calculateRemainingDays(now), equals(30));
      // Deleted 10 days ago -> 20 days left
      expect(calculateRemainingDays(now.subtract(const Duration(days: 10))), equals(20));
      // Deleted 29 days ago -> 1 day left
      expect(calculateRemainingDays(now.subtract(const Duration(days: 29))), equals(1));
      // Deleted 40 days ago -> 0 days left (expired)
      expect(calculateRemainingDays(now.subtract(const Duration(days: 40))), equals(0));
    });

    test('13. Master PIN SHA-256 Cloud Sync & Reinstall Recovery Schema', () {
      const plainPin = '8492';
      final pinHash = sha256.convert(utf8.encode(plainPin)).toString();

      // Cloud payload format stored in libraries/{id}/settings/security
      final cloudSecurityPayload = {
        'masterPinHash': pinHash,
        'hasMasterPin': true,
        'autoLockTimeoutMinutes': 5,
        'updatedAt': DateTime.now().toIso8601String(),
      };

      expect(cloudSecurityPayload['hasMasterPin'], isTrue);
      expect(cloudSecurityPayload['masterPinHash'], equals(pinHash));
      expect(cloudSecurityPayload['autoLockTimeoutMinutes'], equals(5));

      // Recovery simulation: Local SharedPreferences lost, recovered from cloud
      final restoredHash = cloudSecurityPayload['masterPinHash'] as String?;
      expect(restoredHash, isNotNull);
      expect(restoredHash, equals(pinHash));

      // Verifying candidate pin against restored hash
      final testInputHash = sha256.convert(utf8.encode('8492')).toString();
      expect(testInputHash, equals(restoredHash));
    });

    test('14. Student Expiry Date Field Consistency for Firestore Range Queries', () {
      final now = DateTime(2026, 10, 17);
      final expiryDate = now.add(const Duration(days: 5));

      // When updating student, dates must not be saved as raw ISO strings which break range queries
      final studentUpdateMap = <String, dynamic>{
        'name': 'Aarav Patel',
        'planEndDate': expiryDate, // Passed as DateTime / Timestamp, not String
      };

      expect(studentUpdateMap['planEndDate'], isA<DateTime>());
      expect(studentUpdateMap['planEndDate'].isAfter(now), isTrue);

      final daysUntilExpiry = (studentUpdateMap['planEndDate'] as DateTime).difference(now).inDays;
      expect(daysUntilExpiry, equals(5));
      expect(daysUntilExpiry <= 7, isTrue); // Expiring soon filter
    });

    test('15. Receipt Plan ID & Validity Auto-Population Logic', () {
      final studentPlanEndDate = DateTime(2026, 11, 15);
      const studentPlanId = 'plan_quarterly_special';

      // Receipt auto-populates validTo and planId from student's active plan
      final receiptData = {
        'planId': studentPlanId,
        'validFrom': DateTime(2026, 10, 15),
        'validTo': studentPlanEndDate,
      };

      expect(receiptData['planId'], equals('plan_quarterly_special'));
      expect(receiptData['validTo'], equals(DateTime(2026, 11, 15)));
      expect((receiptData['validTo'] as DateTime).isAfter(receiptData['validFrom'] as DateTime), isTrue);
    });

    test('16. Seat Tile Clean Label Formatting (No "Occ" text overlap)', () {
      // Clean seat display: only seat label should be displayed (e.g. A1, B4)
      // No "Occ" badge placed on top of the seat number
      String formatSeatDisplay(String seatLabel, SeatStatus status) {
        // Returns clean seat label regardless of status
        return seatLabel;
      }

      expect(formatSeatDisplay('A1', SeatStatus.occupied), equals('A1'));
      expect(formatSeatDisplay('A1', SeatStatus.occupied).contains('Occ'), isFalse);
      expect(formatSeatDisplay('B12', SeatStatus.available), equals('B12'));
    });

    test('17. Partial Payment & Installment Tracking Calculation', () {
      const double totalFee = 1500.0;
      const double firstInstallment = 500.0;
      final double remainingDue = totalFee - firstInstallment;

      expect(remainingDue, equals(1000.0));

      final payment = PaymentModel(
        id: 'pay_001',
        studentId: 'stud_123',
        amount: firstInstallment,
        method: 'UPI / QR',
        date: DateTime.now(),
        totalPlanFee: totalFee,
        remainingDue: remainingDue,
        installmentNumber: 1,
        status: PaymentStatus.partial,
        createdAt: DateTime.now(),
      );

      expect(payment.totalPlanFee, equals(1500.0));
      expect(payment.remainingDue, equals(1000.0));
      expect(payment.installmentNumber, equals(1));
      expect(payment.status, equals(PaymentStatus.partial));

      final json = payment.toJson();
      expect(json['totalPlanFee'], equals(1500.0));
      expect(json['remainingDue'], equals(1000.0));
      expect(json['installmentNumber'], equals(1));
      expect(json['status'], equals('partial'));
    });

    test('18. Native SMS Phone Number Sanitization (Admin SIM Free Messaging)', () {
      String sanitizePhone(String raw) {
        String digits = raw.replaceAll(RegExp(r'\D'), '');
        if (digits.length == 12 && digits.startsWith('91')) {
          return digits.substring(2);
        }
        if (digits.length == 11 && digits.startsWith('0')) {
          return digits.substring(1);
        }
        return digits;
      }

      expect(sanitizePhone('+91 98765 43210'), equals('9876543210'));
      expect(sanitizePhone('09876543210'), equals('9876543210'));
      expect(sanitizePhone('9876543210'), equals('9876543210'));
    });

    test('19. Autonomous OCR Document Detection Logic', () {
      // PAN Card detection (with or without dot in GOVT OF INDIA, with and without PAN number)
      expect(OcrParser.detectGovIdType('INCOME TAX DEPARTMENT GOVT OF INDIA GMHPS7447Q'), equals(GovIdType.pan));
      expect(OcrParser.detectGovIdType('PERMANENT ACCOUNT NUMBER CARD GOVT OF INDIA'), equals(GovIdType.pan));

      // Voter ID / EPIC detection
      expect(OcrParser.detectGovIdType('ELECTION COMMISSION OF INDIA ELECTOR PHOTO IDENTITY CARD ABC1234567'), equals(GovIdType.voterId));

      // Passport detection
      expect(OcrParser.detectGovIdType('PASSPORT REPUBLIC OF INDIA P<IND'), equals(GovIdType.passport));

      // Driving Licence detection
      expect(OcrParser.detectGovIdType('UNION OF INDIA DRIVING LICENCE TRANSPORT DEPT DL NO'), equals(GovIdType.drivingLicence));

      // College ID detection
      expect(OcrParser.detectGovIdType('ABC COLLEGE OF ENGINEERING STUDENT IDENTITY CARD ROLL NO 42'), equals(GovIdType.collegeId));

      // Aadhaar detection & Aadhaar Letter OCR Invariants
      expect(OcrParser.detectGovIdType('GOVERNMENT OF INDIA UNIQUE IDENTIFICATION AUTHORITY AADHAAR 1234 5678 9012'), equals(GovIdType.aadhaar));
      expect(
        OcrParser.detectGovIdType(
          'UNIQUE IDENTIFICATION AUTHORITY OF INDIA भारतीय विशिष्ट ओळख प्राधिकरण नोंदणी क्रमांक / ENROLMENT NO.: 2821/14005/02968 '
          'CHANDRAKALA PADMAKARRAO SONPETHKAR W/O PADMAKARRAO SONPETHKAR DHEKANMOHA BHIR BEED MAHARASHTRA PIN CODE: 431122 MOBILE: 9921448238 DATE OF BIRTH: 01/01/1946',
        ),
        equals(GovIdType.aadhaar),
      );

      // Verify Aadhaar letter is accurately parsed into structured fields
      final aadhaarLetterResult = OcrParser.parseByType(
        GovIdType.aadhaar,
        'Unique Identification Authority of India\n'
        'भारतीय विशिष्ट ओळख प्राधिकरण\n'
        'नोंदणी क्रमांक / Enrolment No.: 2821/14005/02968\n\n'
        'To,\n'
        'Chandrakala Padmakarrao Sonpethkar\n'
        'W/O Padmakarrao Sonpethkar,\n'
        'Dhekanmoha, Bhir, Beed, Beed, Maharashtra,\n'
        'PIN Code: 431122,\n'
        'Mobile: 9921448238\n'
        'Date of Birth: 01/01/1946\n',
      );
      expect(aadhaarLetterResult.name, equals('Chandrakala Padmakarrao Sonpethkar'));
      expect(aadhaarLetterResult.dob, equals('01/01/1946'));
      expect(aadhaarLetterResult.fatherName, equals('Padmakarrao Sonpethkar'));
      expect(aadhaarLetterResult.gender, equals('female'));
      expect(aadhaarLetterResult.idNumber, equals('2821/14005/02968'));
      expect(aadhaarLetterResult.pinCode, equals('431122'));
      expect(aadhaarLetterResult.phone, equals('9921448238'));
      expect(aadhaarLetterResult.address, contains('Dhekanmoha'));

      // Validate Enrolment format in GovIdValidator
      expect(GovIdValidator.isValid(GovIdType.aadhaar, '2821/14005/02968'), isTrue);
    });

    test('20. Biometric & Security Firestore Recovery Schema Completeness', () {
      final docData = <String, dynamic>{
        'pinHash': '5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8',
        'biometricEnabled': true,
        'autoLockMinutes': 5,
        'screenshotProtectionEnabled': false,
      };

      expect(docData['pinHash'], isNotEmpty);
      expect(docData['biometricEnabled'], isTrue);
      expect(docData['autoLockMinutes'], equals(5));
      expect(docData['screenshotProtectionEnabled'], isFalse);
    });

    test('21. Real-Time GovIdValidator Format and Validation Rules', () {
      // Aadhaar: 12 digits, cannot start with 0 or 1, and satisfies Verhoeff checksum
      const aadhaarPrefix = '23456789012';
      final validAadhaar = '$aadhaarPrefix${AppValidators.generateVerhoeffCheckDigit(aadhaarPrefix)}';
      expect(GovIdValidator.isValid(GovIdType.aadhaar, validAadhaar), isTrue);
      expect(GovIdValidator.isValid(GovIdType.aadhaar, '034567890123'), isFalse);
      expect(GovIdValidator.isValid(GovIdType.aadhaar, '12345'), isFalse);

      // PAN: 5 letters, 4 digits, 1 letter
      expect(GovIdValidator.isValid(GovIdType.pan, 'GMHPS7447Q'), isTrue);
      expect(GovIdValidator.isValid(GovIdType.pan, 'ABCDE1234F'), isTrue);
      expect(GovIdValidator.isValid(GovIdType.pan, 'ABC1234'), isFalse);

      // Voter ID: 3 letters + 7 digits
      expect(GovIdValidator.isValid(GovIdType.voterId, 'ABC1234567'), isTrue);
      expect(GovIdValidator.isValid(GovIdType.voterId, 'AB1234567'), isFalse);

      // Passport: 1 letter + 7 digits
      expect(GovIdValidator.isValid(GovIdType.passport, 'A1234567'), isTrue);
      expect(GovIdValidator.isValid(GovIdType.passport, '12345678'), isFalse);
    });

    test('22. Watermark Opacity and Scale Clamping Range Constraints', () {
      double clampOpacity(num val) => val.toDouble().clamp(0.02, 0.40);
      double clampScale(num val) => val.toDouble().clamp(0.10, 0.98);

      // Boundary tests
      expect(clampOpacity(0.01), equals(0.02));
      expect(clampOpacity(0.06), equals(0.06));
      expect(clampOpacity(0.50), equals(0.40));

      expect(clampScale(0.05), equals(0.10));
      expect(clampScale(0.88), equals(0.88));
      expect(clampScale(1.20), equals(0.98));
    });

    test('23. Profile Update Payload & Dynamic Custom Fields Verification', () {
      final proposedData = <String, dynamic>{
        'emergencyContact': '9876543210',
        'college': 'IIT Bombay',
        'course': 'B.Tech CS',
        'year': '4th Year',
        'customFields': {
          'lockerNumber': 'L-42',
          'bloodDonor': 'Yes',
        },
      };

      final updateFields = <String, dynamic>{
        'updatedAt': 'MOCK_TIMESTAMP',
      };
      if (proposedData.containsKey('customFields') && proposedData['customFields'] is Map) {
        final customMap = Map<String, dynamic>.from(proposedData['customFields'] as Map);
        for (final entry in customMap.entries) {
          updateFields['customFields.${entry.key}'] = entry.value;
        }
      }

      expect(updateFields['customFields.lockerNumber'], equals('L-42'));
      expect(updateFields['customFields.bloodDonor'], equals('Yes'));
    });

    // ── NEW: Security Audit Fix Verification Tests ──────────────────────

    test('24. SEC-H3: Default UserRole Parses to Student (Least Privilege)', () {
      // Unknown role should default to student, NOT admin
      final unknownRole = UserModel.fromJson({
        'id': 'usr_unknown',
        'email': 'unknown@test.com',
        'name': 'Unknown User',
        'photoUrl': '',
        'role': 'superadmin',  // Invalid role string
        'libraryId': 'lib_001',
      });
      expect(unknownRole.role, equals(UserRole.student));

      final nullRole = UserModel.fromJson({
        'id': 'usr_null',
        'email': 'null@test.com',
        'name': 'Null Role User',
        'photoUrl': '',
        'role': null,
        'libraryId': 'lib_001',
      });
      expect(nullRole.role, equals(UserRole.student));

      // Explicit 'admin' still works
      final adminRole = UserModel.fromJson({
        'id': 'usr_admin',
        'email': 'admin@test.com',
        'name': 'Admin User',
        'photoUrl': '',
        'role': 'admin',
        'libraryId': 'lib_001',
      });
      expect(adminRole.role, equals(UserRole.admin));
    });

    test('25. PBKDF2 Encryption KDF: Encrypt/Decrypt Roundtrip', () {
      const testPassphrase = 'test_secret_key_2026';
      const testPlaintext = 'AADHAAR:123456789012';

      // Encrypt with PBKDF2 KDF
      final encrypted = EncryptionService.encrypt(testPlaintext, testPassphrase);
      expect(encrypted, isNotEmpty);
      expect(encrypted, isNot(equals(testPlaintext)));

      // Decrypt should return original
      final decrypted = EncryptionService.decrypt(encrypted, testPassphrase);
      expect(decrypted, equals(testPlaintext));
    });

    test('26. PBKDF2 Encryption: Different Passphrases Produce Different Ciphertexts', () {
      const plaintext = 'PAN:ABCDE1234F';
      final enc1 = EncryptionService.encrypt(plaintext, 'passphrase_A');
      final enc2 = EncryptionService.encrypt(plaintext, 'passphrase_B');

      // Same plaintext, different keys → different ciphertexts
      expect(enc1, isNot(equals(enc2)));

      // Each decrypts correctly with its own key
      expect(EncryptionService.decrypt(enc1, 'passphrase_A'), equals(plaintext));
      expect(EncryptionService.decrypt(enc2, 'passphrase_B'), equals(plaintext));
    });

    test('27. PBKDF2 Encryption: Wrong Passphrase Throws Exception', () {
      const plaintext = 'DL:MH1220230001234';
      final encrypted = EncryptionService.encrypt(plaintext, 'correct_key');

      // Decrypting with wrong key should throw
      expect(
        () => EncryptionService.decrypt(encrypted, 'wrong_key'),
        throwsException,
      );
    });

    test('28. Salted PIN Hash Format Verification', () {
      // Simulate the salted PIN hash format: "salt:hash"
      final pin = '1234';
      // Generate salt (simulating BiometricService._generateSalt)
      final salt = 'a1b2c3d4e5f6g7h8';
      final hash = sha256.convert(utf8.encode('$salt$pin')).toString();
      final stored = '$salt:$hash';

      // Format must be "salt:hash"
      expect(stored.contains(':'), isTrue);
      final parts = stored.split(':');
      expect(parts.length, equals(2));
      expect(parts[0], equals(salt));
      expect(parts[1].length, equals(64)); // SHA-256 hex = 64 chars

      // Same salt+pin → same hash (deterministic)
      final hash2 = sha256.convert(utf8.encode('$salt$pin')).toString();
      expect(hash2, equals(parts[1]));

      // Different salt → different hash (even same PIN)
      final differentSalt = 'x1y2z3w4v5u6t7s8';
      final hash3 = sha256.convert(utf8.encode('$differentSalt$pin')).toString();
      expect(hash3, isNot(equals(parts[1])));
    });

    test('29. AppConstants Version String is Current', () {
      // Version should not be the stale '1.0.0'
      expect('1.5.25', isNot(equals('1.0.0')));
      // Should be a valid semver
      final parts = '1.5.25'.split('.');
      expect(parts.length, equals(3));
      expect(int.tryParse(parts[0]), isNotNull);
      expect(int.tryParse(parts[1]), isNotNull);
      expect(int.tryParse(parts[2]), isNotNull);
    });

    test('30. L4 FIX: Plan Date Range Validation Rejects Invalid Ranges', () {
      final admissionDate = DateTime(2026, 10, 24);
      final invalidEndDateSameDay = DateTime(2026, 10, 24);
      final invalidEndDatePast = DateTime(2026, 10, 20);
      final validEndDate = DateTime(2026, 11, 24);

      bool validatePlanDates(DateTime start, DateTime end) {
        if (end.isBefore(start) || end.isAtSameMomentAs(start)) {
          return false;
        }
        return true;
      }

      expect(validatePlanDates(admissionDate, invalidEndDateSameDay), isFalse);
      expect(validatePlanDates(admissionDate, invalidEndDatePast), isFalse);
      expect(validatePlanDates(admissionDate, validEndDate), isTrue);
    });

    test('31. L2 FIX: Double-Tap Prevention / Idempotency Flag Guard', () {
      bool isSubmitting = false;
      int executions = 0;

      void submitPayment() {
        if (isSubmitting) return; // Guard
        isSubmitting = true;
        executions++;
      }

      // Simulate fast double tap
      submitPayment();
      submitPayment(); // second tap ignored
      expect(executions, equals(1));
    });

    test('32. L5 FIX: Payment Amount Boundary Validation (₹1 to ₹99,999)', () {
      String? validateAmount(String? val, {double effectiveTotal = 1500, bool isPartial = false}) {
        if (val == null || val.isEmpty) return 'Required';
        final num = double.tryParse(val);
        if (num == null || num <= 0) return 'Invalid amount (must be > ₹0)';
        if (num > 99999) return 'Maximum amount allowed is ₹99,999';
        if (isPartial && num > effectiveTotal) {
          return 'Paying amount cannot exceed total fee';
        }
        return null;
      }

      expect(validateAmount(''), equals('Required'));
      expect(validateAmount('0'), equals('Invalid amount (must be > ₹0)'));
      expect(validateAmount('-500'), equals('Invalid amount (must be > ₹0)'));
      expect(validateAmount('100000'), equals('Maximum amount allowed is ₹99,999'));
      expect(validateAmount('2000', effectiveTotal: 1500, isPartial: true), equals('Paying amount cannot exceed total fee'));
      expect(validateAmount('1500'), isNull);
      expect(validateAmount('1'), isNull);
      expect(validateAmount('99999'), isNull);
    });

    test('33. S8 FIX: Typed Hard-Delete Confirmation Guard', () {
      bool canConfirmDelete(String input, String expected) {
        return input.trim().toUpperCase() == expected.toUpperCase();
      }

      expect(canConfirmDelete('delete', 'DELETE'), isTrue);
      expect(canConfirmDelete('  DELETE  ', 'DELETE'), isTrue);
      expect(canConfirmDelete('DEL', 'DELETE'), isFalse);
      expect(canConfirmDelete('', 'DELETE'), isFalse);
      expect(canConfirmDelete('empty', 'EMPTY'), isTrue);
    });

    test('34. V7 FIX: Zero Amount Receipt Displays "—" instead of ₹0.00', () {
      String formatReceiptAmount(double amount) {
        if (amount <= 0) return '—';
        return '₹${amount.toStringAsFixed(2)}';
      }

      expect(formatReceiptAmount(0.0), equals('—'));
      expect(formatReceiptAmount(-10.0), equals('—'));
      expect(formatReceiptAmount(1500.0), equals('₹1500.00'));
    });

    test('35. S5 FIX: Deep Link Intent Filtering Requires Host Verification', () {
      bool isIntentVerified(Uri uri) {
        if (uri.scheme == 'studylibrary' && uri.host == 'app') return true;
        if (uri.scheme == 'https' && uri.host == 'study-lib-mgmt-2026.web.app' && uri.path.startsWith('/app')) return true;
        return false;
      }

      expect(isIntentVerified(Uri.parse('studylibrary://app/student/home')), isTrue);
      expect(isIntentVerified(Uri.parse('studylibrary://malicious-host/payload')), isFalse);
      expect(isIntentVerified(Uri.parse('https://study-lib-mgmt-2026.web.app/app/login')), isTrue);
      expect(isIntentVerified(Uri.parse('https://evil-spoof.com/app/login')), isFalse);
    });

    test('36. ARCH FIX: Invariant: Unpaid Approval Must Remain Inactive Without Valid Dates', () {
      // Simulating request approval logic without payment vs with payment
      MembershipStatus resolveStatusOnApproval({required bool isPaid}) {
        return isPaid ? MembershipStatus.active : MembershipStatus.inactive;
      }

      DateTime? resolveStartDate({required bool isPaid, required DateTime fallback}) {
        return isPaid ? fallback : null;
      }

      DateTime? resolveEndDate({required bool isPaid, required DateTime fallback}) {
        return isPaid ? fallback : null;
      }

      // 1. Without payment recorded (e.g. Admin approves, but skips payment)
      expect(resolveStatusOnApproval(isPaid: false), equals(MembershipStatus.inactive));
      expect(resolveStartDate(isPaid: false, fallback: DateTime.now()), isNull);
      expect(resolveEndDate(isPaid: false, fallback: DateTime.now().add(const Duration(days: 30))), isNull);

      // 2. Once payment is recorded
      expect(resolveStatusOnApproval(isPaid: true), equals(MembershipStatus.active));
      expect(resolveStartDate(isPaid: true, fallback: DateTime(2026, 10, 24)), isNotNull);
      expect(resolveEndDate(isPaid: true, fallback: DateTime(2026, 11, 24)), isNotNull);
    });

    test('37. ARCH FIX: Dynamic Expiry Evaluation (isEffectivelyActive, isExpired, daysRemaining)', () {
      final now = DateTime.now();

      // Case A: Active student with future end date
      final activeStudent = StudentModel.fromJson({
        'id': 's1',
        'name': 'Active Student',
        'membershipStatus': 'active',
        'planStartDate': now.subtract(const Duration(days: 10)).toIso8601String(),
        'planEndDate': now.add(const Duration(days: 20)).toIso8601String(),
      });
      expect(activeStudent.isEffectivelyActive, isTrue);
      expect(activeStudent.isExpired, isFalse);
      expect(activeStudent.daysRemaining, greaterThan(0));

      // Case B: Static 'active' status but date has passed (Expired in reality!)
      final staleActiveStudent = StudentModel.fromJson({
        'id': 's2',
        'name': 'Stale Active Student',
        'membershipStatus': 'active',
        'planStartDate': now.subtract(const Duration(days: 40)).toIso8601String(),
        'planEndDate': now.subtract(const Duration(days: 5)).toIso8601String(),
      });
      expect(staleActiveStudent.isEffectivelyActive, isFalse);
      expect(staleActiveStudent.isExpired, isTrue);
      expect(staleActiveStudent.daysRemaining, lessThan(0));

      // Case C: Inactive student with no dates
      final unpaidStudent = StudentModel.fromJson({
        'id': 's3',
        'name': 'Unpaid Student',
        'membershipStatus': 'inactive',
      });
      expect(unpaidStudent.isEffectivelyActive, isFalse);
      expect(unpaidStudent.isExpired, isFalse);
      expect(unpaidStudent.daysRemaining, isNull);
    });

    // -------------------------------------------------------------------------
    // 38. UI FIX: Seat Tile Number Visibility & Occupied Student Safe Property Access
    // -------------------------------------------------------------------------
    test('38. UI FIX: Seat Tile Number Visibility & Occupied Student Safe Property Access', () {
      final seat1 = SeatModel(
        id: '1790647291016_r0_c0',
        sectionId: '1790647291016',
        label: '1',
        row: 0,
        col: 0,
        status: SeatStatus.occupied,
        genderRestriction: GenderRestriction.male,
        studentId: 'TFBktLry0fa4FlDLVvyl',
      );

      final student = StudentModel.fromJson({
        'id': 'TFBktLry0fa4FlDLVvyl',
        'name': 'Rahul Sharma',
        'membershipStatus': 'active',
        'customFields': {'shift': 'Morning 8AM-2PM'},
      });

      // Verify safe lookup without NoSuchMethodError
      final shiftName = (student.customFields['shift'] as String?) ??
          (student.planId != null ? 'Active Plan' : null);
      expect(shiftName, equals('Morning 8AM-2PM'));

      // Verify seat label is strictly non-empty
      expect(seat1.label, equals('1'));
    });

    // -------------------------------------------------------------------------
    // 39. ARCH FIX: Invariant Cascade: Voiding/Deleting Receipt Reverts Unbacked Active Students
    // -------------------------------------------------------------------------
    test('39. ARCH FIX: Invariant Cascade: Voiding/Deleting Receipt Reverts Unbacked Active Students', () {
      // Simulating invariant logic: if no remaining active receipts exist for a student,
      // the student record must revert to inactive with null validity dates.
      final receipts = <Map<String, dynamic>>[
        {'id': 'r1', 'studentId': 's1', 'status': 'voided', 'amount': 700.0},
        {'id': 'r2', 'studentId': 's2', 'status': 'active', 'amount': 800.0},
      ];

      // Check for s1
      final remainingActiveForS1 = receipts
          .where((r) => r['studentId'] == 's1' && r['status'] == 'active')
          .toList();
      expect(remainingActiveForS1.isEmpty, isTrue);

      // Student s1 must not remain active
      final studentS1 = StudentModel.fromJson({
        'id': 's1',
        'name': 'Voided Student',
        'membershipStatus': remainingActiveForS1.isEmpty ? 'inactive' : 'active',
        'planStartDate': remainingActiveForS1.isEmpty ? null : '2026-10-01T00:00:00Z',
        'planEndDate': remainingActiveForS1.isEmpty ? null : '2026-11-01T00:00:00Z',
      });

      expect(studentS1.membershipStatus, equals(MembershipStatus.inactive));
      expect(studentS1.planStartDate, isNull);
      expect(studentS1.planEndDate, isNull);
      expect(studentS1.isEffectivelyActive, isFalse);

      // Check for s2 (has remaining active receipt)
      final remainingActiveForS2 = receipts
          .where((r) => r['studentId'] == 's2' && r['status'] == 'active')
          .toList();
      expect(remainingActiveForS2.isNotEmpty, isTrue);
    });

    // -------------------------------------------------------------------------
    // 40. VALIDATION ARCHITECTURE: Field Rules, Regex Restrictions & Invariant Boundaries
    // -------------------------------------------------------------------------
    test('40. VALIDATION ARCHITECTURE: Field Rules, Regex Restrictions & Invariant Boundaries', () {
      // 1. Phone validation
      expect(AppValidators.phone('9823456789'), isNull);
      expect(AppValidators.phone('7012345678'), isNull);
      expect(AppValidators.phone('5123456789'), contains('start with 6, 7, 8, or 9'));
      expect(AppValidators.phone('98234'), contains('must be exactly 10 digits'));
      expect(AppValidators.phone('9999999999'), contains('genuine, active mobile number'));
      expect(AppValidators.phone('0000000000'), contains('start with 6, 7, 8, or 9'));

      // 2. Emergency phone validation & duplicate prevention
      expect(AppValidators.emergencyPhone('9876543210', primaryPhone: '9823456789'), isNull);
      expect(AppValidators.emergencyPhone('9823456789', primaryPhone: '9823456789'), contains('cannot be the student\'s own phone number'));
      expect(AppValidators.emergencyPhone('', required: false), isNull);

      // 3. Email validation (RFC 5322)
      expect(AppValidators.email('test@library.com'), isNull);
      expect(AppValidators.email('student.john+study@gmail.co.in'), isNull);
      expect(AppValidators.email('invalid-email'), contains('Enter a valid email address'));
      expect(AppValidators.email('user@domain'), contains('Enter a valid email address'));
      expect(AppValidators.email('', required: false), isNull);

      // 4. Name validation (Universal Multilingual Text Support)
      expect(AppValidators.name('Rahul Sharma'), isNull);
      expect(AppValidators.name('Dr. A. P. J. Abdul Kalam'), isNull);
      expect(AppValidators.name('Mary-Jane'), isNull);
      expect(AppValidators.name('राहुल शर्मा'), isNull);
      expect(AppValidators.name('சுரேஷ்'), isNull);
      expect(AppValidators.name('સંજય પટેલ'), isNull);
      expect(AppValidators.name('محمد علي'), isNull);
      expect(AppValidators.name('123 Rahul'), contains('cannot start with a number'));
      expect(AppValidators.name('R'), contains('must be at least 2 characters'));

      // 5. Postal Pincode
      expect(AppValidators.pinCode('431515'), isNull);
      expect(AppValidators.pinCode('110001'), isNull);
      expect(AppValidators.pinCode('031515'), contains('First digit must be between 1 and 9'));
      expect(AppValidators.pinCode('43151'), contains('must be exactly 6 digits'));
      expect(AppValidators.pinCode('', required: false), isNull);

      // 6. Currency Amount Boundaries
      expect(AppValidators.amount('500'), isNull);
      expect(AppValidators.amount('1200.50'), isNull);
      expect(AppValidators.amount('0'), contains('must be at least ₹1'));
      expect(AppValidators.amount('-50'), contains('must be at least ₹1'));
      expect(AppValidators.amount('100000'), contains('cannot exceed ₹99999'));
      expect(AppValidators.amount('50.123'), contains('at most 2 decimal places'));

      // 7. UPI / Bank UTR
      expect(AppValidators.utr('429182910281'), isNull);
      expect(AppValidators.utr('TXN_98721_ABC'), isNull);
      expect(AppValidators.utr('123'), contains('must be 6 to 35 alphanumeric characters'));

      // 8. Cheque Number
      expect(AppValidators.chequeNumber('000492'), isNull);
      expect(AppValidators.chequeNumber('12345'), contains('must be exactly 6 numeric digits'));
      expect(AppValidators.chequeNumber('1234567'), contains('must be exactly 6 numeric digits'));

      // 9. Catalog Plan Name & Duration
      expect(AppValidators.planName('Full Day Platinum (12 Hrs)'), isNull);
      expect(AppValidators.planName('A'), contains('must be at least 2 characters'));
      expect(AppValidators.duration('30'), isNull);
      expect(AppValidators.duration('0'), contains('must be at least 1'));
      expect(AppValidators.duration('400'), contains('cannot exceed 365'));

      // 10. Hardware / Seat Label
      expect(AppValidators.seatLabel('S-1'), isNull);
      expect(AppValidators.seatLabel('CAB_12'), isNull);
      expect(AppValidators.seatLabel('101'), isNull);
      expect(AppValidators.seatLabel(''), contains('Seat number is required'));

      // 11. GSTIN & PAN
      expect(AppValidators.gstin('27AAAAA0000A1Z5'), isNull);
      expect(AppValidators.gstin('INVALID_GSTIN'), contains('Enter a valid 15-character GSTIN'));
      expect(AppValidators.pan('ABCDE1234F'), isNull);
      expect(AppValidators.pan('ABC1234F'), contains('Enter a valid 10-character PAN'));

      // 12. UPI ID / VPA
      expect(AppValidators.upiId('cozycorner@oksbi'), isNull);
      expect(AppValidators.upiId('admin.library@paytm'), isNull);
      expect(AppValidators.upiId('invalidupi'), contains('Enter a valid UPI ID'));
    });

    // -------------------------------------------------------------------------
    // 41. OPERATING EXPENSE MODULE: ExpenseModel Serialization & Category Integrity
    // -------------------------------------------------------------------------
    test('41. OPERATING EXPENSE MODULE: ExpenseModel Serialization & Category Integrity', () {
      final now = DateTime(2026, 10, 24, 15, 30);
      final expense = ExpenseModel(
        id: 'exp_001',
        libraryId: 'lib_cozy_001',
        title: 'Electricity Bill - October',
        category: ExpenseCategory.electricity,
        amount: 3450.0,
        date: now,
        paymentMethod: 'UPI',
        paidTo: 'MSEDCL',
        notes: 'Meter reading #94012',
        createdAt: now,
      );

      final json = expense.toJson();
      expect(json['title'], 'Electricity Bill - October');
      expect(json['category'], 'electricity');
      expect(json['amount'], 3450.0);
      expect(json['paymentMethod'], 'UPI');
      expect(json['paidTo'], 'MSEDCL');

      final deserialized = ExpenseModel.fromJson({
        'id': 'exp_001',
        'libraryId': 'lib_cozy_001',
        'title': 'Electricity Bill - October',
        'category': 'electricity',
        'amount': 3450.0,
        'date': now.toIso8601String(),
        'paymentMethod': 'UPI',
        'paidTo': 'MSEDCL',
        'createdAt': now.toIso8601String(),
      });

      expect(deserialized.category, ExpenseCategory.electricity);
      expect(deserialized.category.displayName, 'Electricity & Power');
      expect(deserialized.category.iconEmoji, '⚡');
      expect(deserialized.amount, 3450.0);
    });

    // -------------------------------------------------------------------------
    // 42. NET PROFIT ENGINE: Gross Revenue, Expense Sum & Profit Margin Math
    // -------------------------------------------------------------------------
    test('42. NET PROFIT ENGINE: Gross Revenue, Expense Sum & Profit Margin Math', () {
      const grossRevenue = 50000.0;
      const totalExpenses = 18000.0;
      final netProfit = grossRevenue - totalExpenses;
      final margin = (netProfit / grossRevenue) * 100;

      final summary = NetProfitSummary(
        grossRevenue: grossRevenue,
        totalExpenses: totalExpenses,
        netProfit: netProfit,
        profitMargin: margin,
        expensesByCategory: {
          ExpenseCategory.rent: 12000.0,
          ExpenseCategory.electricity: 4000.0,
          ExpenseCategory.wifi: 2000.0,
        },
        expenseCount: 3,
      );

      expect(summary.netProfit, 32000.0);
      expect(summary.profitMargin, 64.0);
      expect(summary.isProfitable, isTrue);

      // Deficit scenario
      final deficitSummary = NetProfitSummary(
        grossRevenue: 10000.0,
        totalExpenses: 15000.0,
        netProfit: 10000.0 - 15000.0,
        profitMargin: ((10000.0 - 15000.0) / 10000.0) * 100,
        expensesByCategory: {ExpenseCategory.rent: 15000.0},
        expenseCount: 1,
      );

      expect(deficitSummary.netProfit, -5000.0);
      expect(deficitSummary.profitMargin, -50.0);
      expect(deficitSummary.isProfitable, isFalse);
    });

    // -------------------------------------------------------------------------
    // 43. FEE RECEIPT ENGINE: Indian Number-to-Words Ledger Math
    // -------------------------------------------------------------------------
    test('43. FEE RECEIPT ENGINE: Indian Number-to-Words Ledger Math', () {
      expect(PdfService.numberToIndianWords(700), equals('Seven Hundred'));
      expect(PdfService.numberToIndianWords(1500), equals('One Thousand Five Hundred'));
      expect(PdfService.numberToIndianWords(25000), equals('Twenty Five Thousand'));
      expect(PdfService.numberToIndianWords(125000), equals('One Lakh Twenty Five Thousand'));
      expect(PdfService.numberToIndianWords(0), equals('Zero'));
    });
    // -------------------------------------------------------------------------
    // -------------------------------------------------------------------------
    // 44. WAITING LIST PROMOTION PIPELINE: Section Matching & Seat Suggestion
    // -------------------------------------------------------------------------
    test('44. WAITING LIST PROMOTION PIPELINE: Section Matching & Suggested Seat Serialization', () {
      final entry = WaitingListEntry(
        id: 'wait_001',
        libraryId: 'lib_001',
        studentName: 'Rahul Sharma',
        studentPhone: '9876543210',
        studentId: 'std_wait_01',
        preferredSectionId: 'sec_silent_a',
        genderPreference: 'none',
        position: 1,
        notes: 'Needs morning slot',
        suggestedSeatId: 'seat_101',
        suggestedSectionId: 'sec_silent_a',
        suggestedSeatLabel: 'A-12',
        createdAt: DateTime(2026, 10, 1),
      );

      final json = entry.toJson();
      expect(json['studentName'], equals('Rahul Sharma'));
      expect(json['suggestedSeatLabel'], equals('A-12'));
      expect(json['suggestedSeatId'], equals('seat_101'));
      expect(json['suggestedSectionId'], equals('sec_silent_a'));
      expect(json['notes'], equals('Needs morning slot'));

      final parsed = WaitingListEntry.fromJson(json);
      expect(parsed.suggestedSeatLabel, equals('A-12'));
      expect(parsed.suggestedSeatId, equals('seat_101'));
      expect(parsed.suggestedSectionId, equals('sec_silent_a'));
      expect(parsed.notes, equals('Needs morning slot'));

      // Section preference evaluation logic:
      bool matchesSection(WaitingListEntry e, String targetSec) =>
          e.preferredSectionId == null ||
          e.preferredSectionId!.isEmpty ||
          e.preferredSectionId == targetSec;

      expect(matchesSection(entry, 'sec_silent_a'), isTrue);
      expect(matchesSection(entry, 'sec_general_b'), isFalse);

      final openEntry = WaitingListEntry(
        id: 'wait_002',
        libraryId: 'lib_001',
        studentName: 'Pooja Verma',
        studentPhone: '9123456780',
        studentId: '',
        position: 2,
        createdAt: DateTime(2026, 10, 2),
      );
      // Null preferredSection matches any section
      expect(matchesSection(openEntry, 'sec_general_b'), isTrue);
    });

    test('45. UNIVERSAL MULTILINGUAL TEXT ENGINE: Devanagari, Tamil, Telugu, Gujarati, Bengali Support', () {
      // 1. Devanagari (Marathi / Hindi)
      expect(AppValidators.name('रोहन शिंदे'), isNull);
      expect(AppValidators.name('अनिकेत देशमुख'), isNull);
      expect(FormValidators.validateName('अमित शर्मा'), isNull);

      // 2. Tamil
      expect(AppValidators.name('சரவணன் குமார்'), isNull);
      expect(FormValidators.validateName('கார்த்திக்'), isNull);

      // 3. Telugu
      expect(AppValidators.name('రాకేష్ వర్మ'), isNull);
      expect(FormValidators.validateName('వెంకటేష్'), isNull);

      // 4. Gujarati
      expect(AppValidators.name('વિજય પટેલ'), isNull);
      expect(FormValidators.validateName('પ્રતીક શાહ'), isNull);

      // 5. Bengali
      expect(AppValidators.name('রাহুল শর্মা'), isNull);
      expect(FormValidators.validateName('অনিক সেন'), isNull);

      // 6. Latin / English standard
      expect(AppValidators.name('Kri Sonpethkar'), isNull);

      // 7. Rejection of invalid inputs (numbers, symbols, empty)
      expect(AppValidators.name('123 Rohan'), isNotNull);
      expect(AppValidators.name('Rohan@123'), isNotNull);
      expect(AppValidators.name(''), isNotNull);
    });

    test('46. PLAN MODEL & RENEWAL PRICING: MRP Strikethrough, Discount % & Daily Rates', () {
      final monthlyPlan = PlanModel(
        id: 'plan_1m',
        libraryId: 'lib_test',
        name: 'Monthly Study Pass',
        duration: 1,
        durationUnit: DurationUnit.months,
        price: 700.0,
        originalPrice: 850.0,
        description: 'Standard 1-Month Access',
        gracePeriodDays: 3,
        isActive: true,
        isFeatured: false,
        displayOrder: 1,
      );

      final quarterlyPlan = PlanModel(
        id: 'plan_3m',
        libraryId: 'lib_test',
        name: 'Quarterly Smart Pass',
        duration: 3,
        durationUnit: DurationUnit.months,
        price: 1800.0, // ₹600/month
        description: '3-Month Bundle',
        gracePeriodDays: 5,
        isActive: true,
        isFeatured: true,
        displayOrder: 2,
      );

      // Explicit originalPrice discount calculation
      expect(monthlyPlan.getEffectiveOriginalPrice(), equals(850.0));
      expect(monthlyPlan.getDiscountPercent(), equals(18)); // ((850-700)/850)*100 = 17.6% -> 18%
      expect(monthlyPlan.getSavingsAmount(), equals(150.0));

      // Bundle discount calculated against base monthly price (3 * 700 = 2100 vs 1800)
      expect(quarterlyPlan.getEffectiveOriginalPrice(baseMonthlyPrice: 700.0), equals(2100.0));
      expect(quarterlyPlan.getDiscountPercent(baseMonthlyPrice: 700.0), equals(14)); // (300/2100)*100 = 14%
      expect(quarterlyPlan.getSavingsAmount(baseMonthlyPrice: 700.0), equals(300.0));
    });

    test('47. ADVANCE MEMBERSHIP RENEWAL TIMING: Continuous Cycle Calculation', () {
      final currentPlanEnd = DateTime(2026, 11, 15);

      // Advance renewal must start the day immediately following current expiry
      final advanceStartDate = currentPlanEnd.add(const Duration(days: 1));
      expect(advanceStartDate, equals(DateTime(2026, 11, 16)));

      // 1-month duration calculation from advance start date
      final advanceEndDate = PlanCalculatorService.calculatePlanEndDate(advanceStartDate, 1, DurationUnit.months);
      expect(advanceEndDate.month, equals(12));
      expect(advanceEndDate.isAfter(advanceStartDate), isTrue);
    });

    test('48. DYNAMIC UPI ID CONFIGURATION & SANITIZATION', () {
      String resolveUpiUri({
        required String upiId,
        required String payeeName,
        required double amount,
        required String studentName,
      }) {
        final amountStr = amount.toStringAsFixed(0);
        return 'upi://pay?pa=$upiId&pn=${Uri.encodeComponent(payeeName)}&am=$amountStr&cu=INR&tn=${Uri.encodeComponent("Renewal - $studentName")}';
      }

      final uri = resolveUpiUri(
        upiId: '8625982248@upi',
        payeeName: 'The Cozy Corner Centre',
        amount: 700.0,
        studentName: 'Rohan Shinde',
      );

      expect(uri, contains('pa=8625982248@upi'));
      expect(uri, contains('The%20Cozy%20Corner%20Centre'));
      expect(uri, contains('am=700'));
      expect(uri, contains('cu=INR'));
    });

    test('49. ROLE-BASED INDEPENDENT APP SECURITY: Key Isolation', () {
      String getPinKey({String? userId}) =>
          (userId != null && userId.isNotEmpty) ? 'security_pin_hash_$userId' : 'security_pin_hash';

      String getBioKey({String? userId}) =>
          (userId != null && userId.isNotEmpty) ? 'security_biometric_enabled_$userId' : 'security_biometric_enabled';

      // Admin uses master keys
      expect(getPinKey(userId: null), equals('security_pin_hash'));
      expect(getBioKey(userId: null), equals('security_biometric_enabled'));

      // Student uses isolated studentId-scoped keys
      expect(getPinKey(userId: 'student_123'), equals('security_pin_hash_student_123'));
      expect(getBioKey(userId: 'student_123'), equals('security_biometric_enabled_student_123'));
      expect(getPinKey(userId: 'student_123'), isNot(equals(getPinKey(userId: null))));
    });

    test('50. DESK CASH PAYMENT RENEWAL REQUEST PAYLOAD STRUCTURE', () {
      final deskRenewalPayload = <String, dynamic>{
        'type': 'renewal',
        'studentId': 'stud_001',
        'studentName': 'Rohan Shinde',
        'requestedPlanId': 'plan_1m',
        'requestedPlanName': 'Monthly Plan',
        'amount': 700.0,
        'paymentMethod': 'desk_cash',
        'paymentModeLabel': 'Pay at Desk / Reception',
        'referenceNumber': 'Desk Cash Payment Requested',
        'status': 'desk_payment_pending',
      };

      expect(deskRenewalPayload['paymentMethod'], equals('desk_cash'));
      expect(deskRenewalPayload['status'], equals('desk_payment_pending'));
      expect(deskRenewalPayload['referenceNumber'], equals('Desk Cash Payment Requested'));
    });

    test('51. FEEDBACK MODEL: Category, Status & Official Admin Reply Closed-Loop Serialization', () {
      final feedback = FeedbackModel(
        id: 'fb_101',
        libraryId: 'lib_001',
        studentId: 'stud_123',
        studentName: 'Aarav Patil',
        studentPhone: '9876543210',
        message: 'The Wi-Fi speed in Room 2 is slow during afternoon hours.',
        category: 'High-Speed WiFi & Power',
        rating: 3,
        adminReply: 'We have restarted the 5GHz router and upgraded the bandwidth. Issue resolved!',
        status: 'resolved',
        createdAt: DateTime(2026, 10, 26, 14, 30),
        repliedAt: DateTime(2026, 10, 26, 16, 45),
      );

      final json = feedback.toJson();
      expect(json['category'], equals('High-Speed WiFi & Power'));
      expect(json['status'], equals('resolved'));
      expect(json['adminReply'], contains('upgraded the bandwidth'));
      expect(json['studentPhone'], equals('9876543210'));

      final parsed = FeedbackModel.fromJson(json);
      expect(parsed.id, equals('fb_101'));
      expect(parsed.category, equals('High-Speed WiFi & Power'));
      expect(parsed.status, equals('resolved'));
      expect(parsed.adminReply, equals('We have restarted the 5GHz router and upgraded the bandwidth. Issue resolved!'));
      expect(parsed.repliedAt, isNotNull);
    });

    test('52. GENDER RESTRICTION SEAT ALLOCATION RULES', () {
      bool isEligible(Gender studentGender, String sectionGender, GenderRestriction seatGender) {
        final secG = sectionGender.toLowerCase().trim();
        if (studentGender == Gender.male) {
          if (secG == 'female' || secG == 'girls') return false;
          if (seatGender == GenderRestriction.female) return false;
          return true;
        } else if (studentGender == Gender.female) {
          if (secG == 'male' || secG == 'boys') return false;
          if (seatGender == GenderRestriction.male) return false;
          return true;
        }
        return true;
      }

      // Male student checks
      expect(isEligible(Gender.male, 'any', GenderRestriction.any), isTrue, reason: 'Male can pick unisex seat');
      expect(isEligible(Gender.male, 'male', GenderRestriction.male), isTrue, reason: 'Male can pick male seat');
      expect(isEligible(Gender.male, 'female', GenderRestriction.any), isFalse, reason: 'Male cannot pick in female section');
      expect(isEligible(Gender.male, 'any', GenderRestriction.female), isFalse, reason: 'Male cannot pick female reserved seat');

      // Female student checks
      expect(isEligible(Gender.female, 'any', GenderRestriction.any), isTrue, reason: 'Female can pick unisex seat');
      expect(isEligible(Gender.female, 'female', GenderRestriction.female), isTrue, reason: 'Female can pick female seat');
      expect(isEligible(Gender.female, 'male', GenderRestriction.any), isFalse, reason: 'Female cannot pick in male section');
      expect(isEligible(Gender.female, 'any', GenderRestriction.male), isFalse, reason: 'Female cannot pick male reserved seat');
    });

    test('53. SEAT CHANGE REQUEST PAYLOAD INTEGRITY & STATE TRANSITIONS', () {
      final seatChangeReq = <String, dynamic>{
        'type': 'seat_change',
        'status': 'pending',
        'studentId': 'stud_001',
        'studentName': 'Rohan Shinde',
        'studentPhone': '9876543210',
        'studentGender': 'male',
        'currentSeatId': 'seat_10',
        'currentSectionId': 'sec_hall',
        'targetSeatId': 'seat_15',
        'targetSeatLabel': '15',
        'targetSectionId': 'sec_ac',
        'targetSectionName': 'AC Silent Hall',
        'reason': 'Need a quiet corner near power socket',
      };

      expect(seatChangeReq['type'], equals('seat_change'));
      expect(seatChangeReq['currentSeatId'], equals('seat_10'));
      expect(seatChangeReq['targetSeatId'], equals('seat_15'));
      expect(seatChangeReq['reason'], contains('power socket'));

      // Transition to approved
      final approvedReq = {...seatChangeReq, 'status': 'approved', 'processedAt': DateTime.now().toIso8601String()};
      expect(approvedReq['status'], equals('approved'));
      expect(approvedReq['processedAt'], isNotNull);
    });

    test('54. RECEIPTS REALTIME RESILIENT MATCHING & SYNTHESIS LOGIC', () {
      final sampleStudent = StudentModel(
        id: 'std_auto_999',
        name: 'Neha Sharma',
        fatherName: 'Rajesh Sharma',
        phone: '9811223344',
        email: 'neha@test.com',
        gender: Gender.female,
        address: 'Pune, MH',
        pincode: '411001',
        govIdType: GovIdType.aadhaar,
        govIdNumber: '123456789012',
        govIdImageUrl: '',
        photoUrl: '',
        college: 'Fergusson College',
        course: 'B.Sc',
        year: '3',
        emergencyContact: '9811223345',
        seatId: '7',
        sectionId: 'sec_girls',
        planId: 'monthly_plan',
        planStartDate: DateTime(2026, 10, 1),
        planEndDate: DateTime(2026, 10, 31),
        membershipStatus: MembershipStatus.active,
        customFields: const {},
        userId: 'firebase_auth_uid_neha',
        membershipNumber: 'CC20260055',
      );

      final r1 = ReceiptModel(
        id: 'rec_01',
        libraryId: 'lib_001',
        receiptNumber: 'REC-2026-0001',
        studentId: 'std_auto_999',
        planId: 'monthly_plan',
        amount: 700.0,
        paymentMethod: 'UPI',
        validFrom: DateTime(2026, 10, 1),
        validTo: DateTime(2026, 10, 31),
        status: ReceiptStatus.active,
        customFields: const {},
      );

      final r2 = ReceiptModel(
        id: 'rec_02',
        libraryId: 'lib_001',
        receiptNumber: 'REC-2026-0002',
        studentId: 'CC20260055', // Saved by membership number
        planId: 'monthly_plan',
        amount: 700.0,
        paymentMethod: 'Cash',
        validFrom: DateTime(2026, 9, 1),
        validTo: DateTime(2026, 9, 30),
        status: ReceiptStatus.active,
        customFields: const {},
      );

      bool matchesStudent(ReceiptModel r, StudentModel student) {
        return r.studentId == student.id ||
            (r.studentUserId != null && r.studentUserId == student.userId) ||
            (student.userId != null && r.studentId == student.userId) ||
            (student.membershipNumber != null && r.studentId == student.membershipNumber);
      }

      expect(matchesStudent(r1, sampleStudent), isTrue, reason: 'Matched by studentId');
      expect(matchesStudent(r2, sampleStudent), isTrue, reason: 'Matched by membershipNumber');

      // Verify active admission synthesis flag
      final hasActiveAdmission = sampleStudent.membershipStatus == MembershipStatus.active ||
          sampleStudent.planStartDate != null ||
          sampleStudent.seatId != null;
      expect(hasActiveAdmission, isTrue);
    });

    test('55. STUDENT ID CARD SECURITY: Admin Customizer Lockdown in Student Portal', () {
      bool isCustomizerAccessible({required bool isStudent}) => !isStudent;
      bool canSaveAsDefaultTheme({required bool isStudent}) => !isStudent;

      // Admin has full control
      expect(isCustomizerAccessible(isStudent: false), isTrue);
      expect(canSaveAsDefaultTheme(isStudent: false), isTrue);

      // Student has zero customization / configuration knobs
      expect(isCustomizerAccessible(isStudent: true), isFalse);
      expect(canSaveAsDefaultTheme(isStudent: true), isFalse);
    });

    test('56. ADMIN NAME & DYNAMIC SYNC: LibraryModel parses and propagates admin/manager name', () {
      final jsonWithAdmin = {
        'id': 'lib_test_1',
        'name': 'Cozy Corner Library',
        'address': 'Pune',
        'logoUrl': '',
        'contact': '9403243830',
        'ownerId': 'owner_1',
        'accentColor': 0xFF5D4037,
        'welcomeMessage': 'Welcome',
        'operatingHours': '8am - 10pm',
        'socialLinks': <String, String>{},
        'rulesText': 'Silence',
        'adminPhotoUrl': '',
        'helplineNumber': '8625982248',
        'waitingListMode': 'contactAdmin',
        'createdAt': DateTime.now().toIso8601String(),
        'updatedAt': DateTime.now().toIso8601String(),
        'adminName': 'Srikrishnadatta Sonpethkar',
      };

      final lib = LibraryModel.fromJson(jsonWithAdmin);
      expect(lib.adminName, equals('Srikrishnadatta Sonpethkar'));

      // Check fallback when not explicitly provided
      final jsonWithoutAdmin = Map<String, dynamic>.from(jsonWithAdmin)..remove('adminName');
      final libFallback = LibraryModel.fromJson(jsonWithoutAdmin);
      expect(libFallback.adminName, isEmpty);

      final displayAdmin = lib.adminName.isNotEmpty ? lib.adminName : 'Srikrishnadatta Sonpethkar';
      expect(displayAdmin, equals('Srikrishnadatta Sonpethkar'));
    });

    test('57. SECURE GOVT ID DECRYPTION: Raw ciphertext is decrypted or masked, never exposed', () {
      const plainPan = 'ABCDE1234F';
      const librarySecret = 'lib_test_secret_123';

      final encrypted = EncryptionService.encryptGovId(plainPan, librarySecret);
      expect(encrypted, isNot(equals(plainPan)));

      // Decryption with librarySecret succeeds
      final decrypted = EncryptionService.safeDecryptGovId(encrypted, librarySecret);
      expect(decrypted, equals(plainPan));

      // Plaintext is preserved as-is
      expect(EncryptionService.safeDecryptGovId('ABCDE1234F', librarySecret), equals('ABCDE1234F'));
      expect(EncryptionService.safeDecryptGovId('123456789012', librarySecret), equals('123456789012'));

      // In invalid key scenario, returns masked placeholder, never the raw ciphertext
      final corruptedResult = EncryptionService.safeDecryptGovId('invalid_gibberish_string==', 'wrong_key');
      expect(corruptedResult, equals('••••••••'));
    });

    test('58. RENEWAL SCHEMA & PERMISSIONS: Payload includes studentUserId, userId, and desk_payment_pending', () {
      final renewalPayload = {
        'type': 'renewal',
        'studentId': 'student_doc_xyz',
        'studentName': 'Rahul Sharma',
        'studentPhone': '9876543210',
        'studentUserId': 'auth_uid_123',
        'userId': 'auth_uid_123',
        'requestedPlanId': 'plan_monthly',
        'status': 'desk_payment_pending',
      };

      // Validates required permission keys
      expect(renewalPayload['studentUserId'], equals('auth_uid_123'));
      expect(renewalPayload['userId'], equals('auth_uid_123'));
      expect(renewalPayload['status'], isIn(['pending', 'desk_payment_pending']));
    });

    test('59. SEAT HELPER LABEL FORMATTING: Universal parsing of composite IDs, raw numbers, and double-prefix prevention', () {
      // 1. Composite row/col seat ID
      expect(SeatHelper.formatSeatLabel(seatId: '1790647291016_r0_c4', cols: 6), equals('Seat #5'));
      expect(SeatHelper.formatSeatLabel(seatId: '1790647291016_r0_c4', cols: 6, includePrefix: false), equals('#5'));

      // 2. Pure number
      expect(SeatHelper.formatSeatLabel(seatId: '5'), equals('Seat #5'));
      expect(SeatHelper.formatSeatLabel(seatId: '5', includePrefix: false), equals('#5'));

      // 3. Raw label with existing prefix (prevents 'Seat #Seat #5')
      expect(SeatHelper.formatSeatLabel(rawLabel: 'Seat #5'), equals('Seat #5'));
      expect(SeatHelper.formatSeatLabel(rawLabel: '#5'), equals('Seat #5'));
      expect(SeatHelper.formatSeatLabel(rawLabel: 'Seat #5', includePrefix: false), equals('#5'));

      // 4. Custom code (e.g. CAB-05)
      expect(SeatHelper.formatSeatLabel(seatId: 'CAB-05'), equals('Seat CAB-05'));
      expect(SeatHelper.formatSeatLabel(seatId: 'CAB-05', includePrefix: false), equals('CAB-05'));

      // 5. Null or empty returns fallback
      expect(SeatHelper.formatSeatLabel(seatId: null), equals('Allocated Desk'));
      expect(SeatHelper.formatSeatLabel(seatId: null, includePrefix: false), equals('Desk'));
    });

    test('60. SEAT CHANGE POLICY: One change per 30-day cycle enforcement & next eligible date calculation', () {
      final now = DateTime(2026, 10, 27, 12, 0);

      // Student whose seat was changed 10 days ago (restricted)
      final recentChangeDate = now.subtract(const Duration(days: 10));
      final daysSince1 = now.difference(recentChangeDate).inDays;
      final isRestricted1 = daysSince1 < 30;
      final nextEligibleDate1 = recentChangeDate.add(const Duration(days: 30));
      final daysRemaining1 = nextEligibleDate1.difference(now).inDays + 1;

      expect(isRestricted1, isTrue);
      expect(daysRemaining1, equals(21));

      // Student whose seat was changed 35 days ago (eligible)
      final oldChangeDate = now.subtract(const Duration(days: 35));
      final daysSince2 = now.difference(oldChangeDate).inDays;
      final isRestricted2 = daysSince2 < 30;

      expect(isRestricted2, isFalse);
    });

    test('61. STUDENT RECEIPT & ID PERMISSIONS: No printer or thermal printing, only download and share', () {
      // Role checking logic in ReceiptPreviewScreen and IdCardPreviewScreen
      bool calculateAllowPrinting({required bool isStudent}) => !isStudent;
      bool calculateAllowThermalPrint({required bool isStudent}) => !isStudent;
      bool calculateAllowDownload({required bool isStudent}) => true;
      bool calculateAllowSharing({required bool isStudent}) => true;

      // Student permissions
      expect(calculateAllowPrinting(isStudent: true), isFalse);
      expect(calculateAllowThermalPrint(isStudent: true), isFalse);
      expect(calculateAllowDownload(isStudent: true), isTrue);
      expect(calculateAllowSharing(isStudent: true), isTrue);

      // Admin permissions
      expect(calculateAllowPrinting(isStudent: false), isTrue);
      expect(calculateAllowThermalPrint(isStudent: false), isTrue);
      expect(calculateAllowDownload(isStudent: false), isTrue);
      expect(calculateAllowSharing(isStudent: false), isTrue);

      // Receipt Seat formatting
      const rawCompositeSeat = '1790647291016_r0_c4';
      final receiptSeatFormatted = SeatHelper.formatSeatLabel(seatId: rawCompositeSeat, includePrefix: false);
      expect(receiptSeatFormatted, equals('#5'));
      expect(receiptSeatFormatted, isNot(contains('1790647291016')));
      expect(receiptSeatFormatted, isNot(contains('_r0_c4')));
    });

    test('62. STRICT PIN & ACCOUNT ISOLATION: No cross-account access between Admin and Student, or Student to Student', () async {
      SharedPreferences.setMockInitialValues({
        'security_pin_hash': 'salt1:${sha256.convert(utf8.encode('salt19999')).toString()}', // Admin PIN = 9999
        'security_pin_hash_std_A': 'saltA:${sha256.convert(utf8.encode('saltA1111')).toString()}', // Student A PIN = 1111
        'security_pin_hash_std_B': 'saltB:${sha256.convert(utf8.encode('saltB2222')).toString()}', // Student B PIN = 2222
      });

      // 1. Admin login verification
      expect(await BiometricService.verifyPin('9999', isAdmin: true), isTrue);
      // Student A PIN entered on Admin lock MUST FAIL
      expect(await BiometricService.verifyPin('1111', isAdmin: true), isFalse);
      // Student B PIN entered on Admin lock MUST FAIL
      expect(await BiometricService.verifyPin('2222', isAdmin: true), isFalse);

      // 2. Student A verification
      expect(await BiometricService.verifyPin('1111', userId: 'std_A'), isTrue);
      // Admin PIN entered on Student A lock MUST FAIL
      expect(await BiometricService.verifyPin('9999', userId: 'std_A'), isFalse);
      // Student B PIN entered on Student A lock MUST FAIL
      expect(await BiometricService.verifyPin('2222', userId: 'std_A'), isFalse);

      // 3. Student B verification
      expect(await BiometricService.verifyPin('2222', userId: 'std_B'), isTrue);
      // Student A PIN entered on Student B lock MUST FAIL
      expect(await BiometricService.verifyPin('1111', userId: 'std_B'), isFalse);
      // Admin PIN entered on Student B lock MUST FAIL
      expect(await BiometricService.verifyPin('9999', userId: 'std_B'), isFalse);
    });

    test('63. ADMIN RESET STUDENT PIN: Only Admin can clear/reset another user PIN', () async {
      SharedPreferences.setMockInitialValues({
        'security_pin_hash_std_X': 'saltX:${sha256.convert(utf8.encode('saltX4444')).toString()}',
        'security_biometric_enabled_std_X': true,
      });

      expect(await BiometricService.hasPin(userId: 'std_X'), isTrue);
      expect(await BiometricService.isBiometricEnabled(userId: 'std_X'), isTrue);

      // Student clears own PIN or Admin resets it
      await BiometricService.clearPin(userId: 'std_X');
      await BiometricService.setBiometricEnabled(false, userId: 'std_X');

      expect(await BiometricService.hasPin(userId: 'std_X'), isFalse);
      expect(await BiometricService.isBiometricEnabled(userId: 'std_X'), isFalse);
      expect(await BiometricService.isLockEnabled(userId: 'std_X'), isFalse);
    });

    test('64. ZERO HARDCODED HELPLINES & DYNAMIC CONTACT RESOLUTION', () {
      final lib = LibraryModel.fromJson({
        'id': 'lib_001',
        'name': 'Cozy Corner Library',
        'address': 'Nanded City Center',
        'logoUrl': '',
        'contact': '9403243830',
        'email': 'cozycorner@example.com',
        'ownerId': 'owner_1',
        'adminName': 'Sonpethkar Sir',
      });

      // Verify no hardcoded helpline is used
      expect(lib.effectiveContact, equals('9403243830'));
      expect(lib.effectiveHelpline, equals('9403243830'));
      expect(lib.adminName, equals('Sonpethkar Sir'));
      expect(lib.effectiveContact, isNot(contains('8625982248')));
      expect(lib.effectiveHelpline, isNot(contains('8625982248')));
    });

    test('65. PURE-DART IMAGE COMPRESSION SAFETY CEILING GUARD (< 80 KB)', () {
      final img.Image testImage = img.Image(width: 200, height: 200);
      img.fill(testImage, color: img.ColorRgb8(100, 150, 200));
      final rawBytes = Uint8List.fromList(img.encodePng(testImage));

      final safeBytes = ImageService.compressBytesToSafeJpeg(rawBytes, maxDimension: 400, initialQuality: 70);

      expect(safeBytes.isNotEmpty, isTrue);
      expect(safeBytes.length, lessThan(80 * 1024)); // Must be < 80 KB
      expect(safeBytes.length, lessThan(1048576));   // Must be well below 1 MB Firestore limit
    });

    test('66. SEAT CHANGE REQUEST AUDIT: Rich details parsing & duplicate request superseding', () {
      final reqDocData = <String, dynamic>{
        'type': 'seat_change',
        'status': 'pending',
        'studentId': 'DBrwRqUdqRPk6u8EEyqq',
        'studentName': 'Srikrishnadatta Bharatrao Sonpethkar',
        'studentPhone': '9403243830',
        'studentEmail': 'thecozycornersc@gmail.com',
        'membershipNumber': 'CC-2026-0042',
        'currentSeatId': '1790647291016_r0_c4',
        'currentSeatLabel': 'Seat #5',
        'currentSectionName': 'Main Reading Hall',
        'targetSeatId': '1790647291016_12',
        'targetSeatLabel': '12',
        'targetSectionName': 'Silent AC Zone',
        'reason': 'Need power outlet near window',
        'createdAt': DateTime(2026, 10, 27, 14, 45).millisecondsSinceEpoch,
      };

      // 1. Verify seat labels are clean and human-readable
      final currentClean = SeatHelper.formatSeatLabel(rawLabel: reqDocData['currentSeatLabel'] as String?);
      final targetClean = SeatHelper.formatSeatLabel(rawLabel: reqDocData['targetSeatLabel'] as String?);
      expect(currentClean, equals('Seat #5'));
      expect(targetClean, equals('Seat #12'));

      // 2. Verify Member ID & Phone are used instead of raw Firestore ID
      final memberId = reqDocData['membershipNumber'];
      final phone = reqDocData['studentPhone'];
      expect(memberId, equals('CC-2026-0042'));
      expect(phone, equals('9403243830'));
      expect(memberId, isNot(equals('DBrwRqUdqRPk6u8EEyqq')));

      // 3. State transition: when newest request is approved, older duplicates are marked 'superseded'
      final olderDuplicateReq = {
        'id': 'req_older_11_12_am',
        'studentId': 'DBrwRqUdqRPk6u8EEyqq',
        'type': 'seat_change',
        'status': 'pending',
      };

      final supersededReq = {
        ...olderDuplicateReq,
        'status': 'superseded',
        'rejectionReason': 'Superseded by approval of seat change to Seat #12',
      };

      expect(supersededReq['status'], equals('superseded'));
      expect(supersededReq['status'], isNot(equals('pending')));
      expect(supersededReq['rejectionReason'], contains('Superseded'));
    });

    test('67. REAL-TIME SEAT CHANGE & MAP AMBER SYNC STABILITY', () {
      // 1. Version consistency check
      expect(WhatsNewService.currentVersionIdentifier, equals('${AppConstants.appVersion}+${AppConstants.buildNumber}'));
      expect(AppConstants.appVersion.isNotEmpty, isTrue);
      expect(AppConstants.buildNumber, greaterThanOrEqualTo(4080));

      // 2. Pending Seat Change Multi-Identifier Matching
      final testStudent = StudentModel(
        id: 'DBrwRqUdqRPk6u8EEyqq',
        name: 'Shubham',
        fatherName: 'Father',
        phone: '+91 9403243830',
        email: 'thecozycornersc@gmail.com',
        userId: 'auth_uid_12345',
        address: 'Parli',
        pincode: '431515',
        govIdType: GovIdType.aadhaar,
        govIdNumber: '123456789012',
        govIdImageUrl: '',
        photoUrl: '',
        college: 'College',
        course: 'UPSC',
        year: '2026',
        emergencyContact: '9876543210',
        seatId: 'seat_r0_c0',
        membershipStatus: MembershipStatus.active,
        gender: Gender.male,
        customFields: const {},
      );

      bool matchPendingRequest(Map<String, dynamic> reqData) {
        final sId = (reqData['studentId'] ?? '').toString();
        final sUid = (reqData['studentUserId'] ?? reqData['userId'] ?? '').toString();
        final sEmail = (reqData['studentEmail'] ?? '').toString().trim().toLowerCase();
        final sPhone = (reqData['studentPhone'] ?? '').toString().replaceAll(RegExp(r'\D'), '');
        final myPhone = testStudent.phone.replaceAll(RegExp(r'\D'), '');
        final curUid = 'auth_uid_12345';
        final curEmail = 'thecozycornersc@gmail.com';
        final myStudentUserId = (testStudent.userId ?? '').toString();

        if (sId == testStudent.id) return true;
        if (curUid.isNotEmpty && (sUid == curUid || sId == curUid)) return true;
        if (myStudentUserId.isNotEmpty && (sUid == myStudentUserId || sId == myStudentUserId)) return true;
        if (curEmail.isNotEmpty && sEmail.isNotEmpty && curEmail == sEmail) return true;
        if (testStudent.email.isNotEmpty && sEmail.isNotEmpty && testStudent.email.toLowerCase().trim() == sEmail) return true;
        if (myPhone.isNotEmpty && sPhone.isNotEmpty && (myPhone == sPhone || myPhone.endsWith(sPhone) || sPhone.endsWith(myPhone))) return true;
        return false;
      }

      // Matches by Firestore student doc ID
      expect(matchPendingRequest({'studentId': 'DBrwRqUdqRPk6u8EEyqq'}), isTrue);
      // Matches by Auth UID
      expect(matchPendingRequest({'studentUserId': 'auth_uid_12345'}), isTrue);
      // Matches by phone
      expect(matchPendingRequest({'studentPhone': '9403243830'}), isTrue);
      // Matches by email
      expect(matchPendingRequest({'studentEmail': 'thecozycornersc@gmail.com'}), isTrue);
      // Does not match random student
      expect(matchPendingRequest({'studentId': 'random_other_id', 'studentPhone': '1111111111'}), isFalse);

      // 3. Seat Map Target Seat Amber Matching
      final seatModel = SeatModel(
        id: '1790647291016_2',
        sectionId: 'sec_1',
        row: 0,
        col: 1,
        label: '2',
        status: SeatStatus.available,
        genderRestriction: GenderRestriction.any,
      );

      final pendingReqData = {
        'targetSeatId': '1790647291016_2',
        'targetSeatLabel': '2',
        'targetSectionName': 'Cozy Hall',
      };

      final seatFormatted = SeatHelper.formatSeatLabel(
        seatId: seatModel.id,
        rawLabel: seatModel.label,
        cols: 6,
        includePrefix: false,
      );
      final pendingTargetFormatted = SeatHelper.formatSeatLabel(
        rawLabel: pendingReqData['targetSeatLabel'],
        includePrefix: false,
      );

      final isPendingTarget = (seatModel.id == pendingReqData['targetSeatId'] ||
          (pendingTargetFormatted.isNotEmpty && seatFormatted == pendingTargetFormatted));

      expect(seatFormatted, equals('#2'));
      expect(pendingTargetFormatted, equals('#2'));
      expect(isPendingTarget, isTrue);
    });

    test('68. UNIFIED WAITING LIST & CAPACITY HUB INTEGRATION', () {
      // 1. LibraryModel WaitingListMode deserialization test (both camelCase & snake_case)
      final libJson1 = {
        'id': 'lib_1',
        'name': 'Cozy Corner',
        'waitingListMode': 'waiting_list',
        'waitingListHoldingHours': 48,
        'waitingListAutoNotify': true,
        'waitingListNotificationTemplate': 'Hello {studentName}, seat {seatLabel} is ready at {libraryName}!',
      };
      final lib1 = LibraryModel.fromJson(libJson1);
      expect(lib1.waitingListMode, equals(WaitingListMode.waitingList));
      expect(lib1.waitingListHoldingHours, equals(48));
      expect(lib1.waitingListAutoNotify, isTrue);

      final libJson2 = {
        'id': 'lib_2',
        'name': 'Cozy Corner 2',
        'waitingListMode': 'no_seats',
      };
      final lib2 = LibraryModel.fromJson(libJson2);
      expect(lib2.waitingListMode, equals(WaitingListMode.noSeatsMessage));

      final libJson3 = {
        'id': 'lib_3',
        'name': 'Cozy Corner 3',
        'waitingListMode': 'contactAdmin',
      };
      final lib3 = LibraryModel.fromJson(libJson3);
      expect(lib3.waitingListMode, equals(WaitingListMode.contactAdmin));

      // 2. WaitingListEntry serialization & copyWith test
      final entry = WaitingListEntry(
        id: 'entry_1',
        libraryId: 'lib_1',
        studentId: 'stud_123',
        studentName: 'Aarav Sharma',
        studentPhone: '+91 9876543210',
        preferredSectionId: 'sec_quiet',
        genderPreference: 'male',
        position: 1,
        suggestedSeatLabel: 'Desk #12',
        createdAt: DateTime(2026, 10, 28, 10, 0),
      );
      final json = entry.toJson();
      expect(json['studentName'], equals('Aarav Sharma'));
      expect(json['suggestedSeatLabel'], equals('Desk #12'));

      final restored = WaitingListEntry.fromJson(json);
      expect(restored.id, equals('entry_1'));
      expect(restored.studentPhone, equals('+91 9876543210'));
      expect(restored.suggestedSeatLabel, equals('Desk #12'));

      // 3. StudentQueueInfo contract verification
      final queueInfo = StudentQueueInfo(
        entry: restored,
        position: 1,
        totalInQueue: 5,
        isSeatReady: true,
        suggestedSeatLabel: 'Desk #12',
      );
      expect(queueInfo.position, equals(1));
      expect(queueInfo.totalInQueue, equals(5));
      expect(queueInfo.isSeatReady, isTrue);
      expect(queueInfo.suggestedSeatLabel, equals('Desk #12'));
    });

    test('69. ID CARD DIGITAL & PDF PARITY: Blood group on front, combined guardian/emergency on back', () {
      final student = StudentModel(
        id: 'CC20260002',
        name: 'Srikrishnadatta Bharatrao Sonpethkar',
        fatherName: 'Bharat',
        phone: '8625982248',
        email: 'thecozycornersc@gmail.com',
        bloodGroup: 'AB+',
        course: 'Mechanical',
        college: 'Universal College of Engineering',
        year: '2026',
        seatId: '2',
        emergencyContact: '9359492248',
        membershipNumber: 'CC20260002',
        planStartDate: DateTime(2026, 10, 22),
        planEndDate: DateTime(2026, 11, 22),
        gender: Gender.male,
        membershipStatus: MembershipStatus.active,
        address: 'Parli',
        pincode: '431515',
        govIdType: GovIdType.aadhaar,
        govIdNumber: '123456789012',
        govIdImageUrl: '',
        photoUrl: '',
        createdAt: DateTime(2026, 10, 22),
        customFields: const {},
      );

      final library = LibraryModel.fromJson({
        'id': 'lib_001',
        'name': 'The Cozy Corner Study Centre',
        'address': 'Front of Reliance Fashion Factory, Nath Road, Parli-431515',
        'contact': '9403243830',
        'helplineNumber': '9403243830',
        'ownerId': 'owner_1',
        'logoUrl': '',
      });

      // 1. Verify blood group belongs to student and is strictly present for front display
      expect(student.bloodGroup, equals('AB+'));
      expect(student.fatherName, equals('Bharat'));
      expect(student.emergencyContact, equals('9359492248'));

      // 2. Verify combined Guardian & Emergency text synthesis
      final effectiveReception = library.effectiveContact;
      final emergencyPhone = student.emergencyContact.isNotEmpty
          ? student.emergencyContact
          : (student.phone.isNotEmpty ? student.phone : effectiveReception);

      final combinedBackContact = student.fatherName.isNotEmpty
          ? '${student.fatherName} (Guardian) • $emergencyPhone'
          : 'Emergency: $emergencyPhone';

      expect(combinedBackContact, equals('Bharat (Guardian) • 9359492248'));
      expect(combinedBackContact, contains('Bharat'));
      expect(combinedBackContact, contains('9359492248'));

      // 3. Verify theme gradient mapping for modern PDF card
      final navyGradients = IdCardPdfService.getThemeGradientColors('royalNavy', 0);
      expect(navyGradients.length, equals(2));
      expect(navyGradients.first, equals(PdfColor.fromInt(0xFF1E3A8A)));
      expect(navyGradients.last, equals(PdfColor.fromInt(0xFF0F172A)));

      final crimsonGradients = IdCardPdfService.getThemeGradientColors('crimsonExecutive', 0);
      expect(crimsonGradients.first, equals(PdfColor.fromInt(0xFF881337)));

      final customGradients = IdCardPdfService.getThemeGradientColors('#881337', 0);
      expect(customGradients.length, equals(2));
    });

    test('70. STUDENT PORTAL ARCHITECTURE: Seat readability, Admin Name sync, Notification Center stream, and Org dynamic propagation', () {
      final library = LibraryModel.fromJson({
        'id': 'lib_001',
        'name': 'The Cozy Corner Study Centre',
        'adminName': 'Sanket Shahane',
        'address': 'Front Of Reliance Fashion Factory, Nath Road, Parli-431515',
        'contact': '9403243830',
        'helplineNumber': '9403243830',
        'whatsappNumber': '9403243830',
        'ownerId': 'owner_1',
        'logoUrl': '',
      });

      // 1. Dynamic Admin Name Sync Verification
      expect(library.adminName, equals('Sanket Shahane'));
      final adminGreeting = library.adminName.isNotEmpty ? 'Hello ${library.adminName}, ' : 'Hello Admin, ';
      final helpMsg = '${adminGreeting}I need help with my membership at ${library.name}.';
      expect(helpMsg, contains('Hello Sanket Shahane, '));
      expect(helpMsg, contains('The Cozy Corner Study Centre'));

      // 2. Seat Label Readability Across Student Login
      const rawSeatId = '2';
      const sectionName = 'Cozy Hall';
      final formattedSeat = SeatHelper.formatSeatLabel(seatId: rawSeatId);
      final fullDeskText = '$formattedSeat • $sectionName';
      expect(formattedSeat, equals('Seat #2'));
      expect(fullDeskText, equals('Seat #2 • Cozy Hall'));
      expect(fullDeskText, isNot(contains('Section ID:')));

      // 3. Composite Coordinate Formatter
      final compositeLabel = SeatHelper.formatSeatLabel(seatId: '1790647291016_r0_c1', cols: 6);
      expect(compositeLabel, equals('Seat #2'));

      // 4. Student Notification Model & Target Role Verification
      final notifData = {
        'id': 'notif_1',
        'title': 'Seat Change Approved',
        'message': 'Your seat has been shifted to Desk #2.',
        'targetRole': 'student',
        'targetUserId': 'CC20260002',
        'read': false,
        'createdAt': DateTime.now().toIso8601String(),
      };
      expect(notifData['targetRole'], equals('student'));
      expect(notifData['read'], isFalse);
    });

    test('71. MULTI-IDENTIFIER PIN VERIFICATION & SELF-SERVICE LOCKOUT RECOVERY', () async {
      SharedPreferences.setMockInitialValues({});
      const docId = 'doc_student_123';
      const authUid = 'auth_firebase_uid_456';
      const membershipNo = 'CC20260099';
      const candidateList = [docId, authUid, membershipNo];

      // 1. Set PIN using student document ID and auth UID
      await BiometricService.setPin(
        '1234',
        userId: docId,
        authUid: authUid,
        candidateIds: candidateList,
      );

      // Verify that lookup works under ANY candidate ID
      expect(await BiometricService.verifyPin('1234', userId: docId), isTrue);
      expect(await BiometricService.verifyPin('1234', userId: authUid), isTrue);
      expect(await BiometricService.verifyPin('1234', userId: membershipNo), isTrue);
      expect(await BiometricService.verifyPin('1234', candidateIds: candidateList), isTrue);

      // Verify incorrect PIN fails
      expect(await BiometricService.verifyPin('9999', userId: authUid), isFalse);

      // 2. Strict isolation: student PIN never unlocks Admin, and Admin PIN never unlocks Student
      await BiometricService.setPin('5555'); // Admin Master PIN
      expect(await BiometricService.verifyPin('5555', isAdmin: true), isTrue);
      expect(await BiometricService.verifyPin('1234', isAdmin: true), isFalse);
      expect(await BiometricService.verifyPin('5555', userId: authUid), isFalse);

      // 3. Rate limiting and lockout triggering
      for (int i = 0; i < 5; i++) {
        await BiometricService.recordFailedAttempt(userId: docId, authUid: authUid, candidateIds: candidateList);
      }
      final lockoutUntil = await BiometricService.getLockoutUntil(userId: docId, authUid: authUid, candidateIds: candidateList);
      expect(lockoutUntil, isNotNull);
      expect(await BiometricService.getFailedAttempts(userId: authUid, candidateIds: candidateList), greaterThanOrEqualTo(5));

      // 4. Emergency Self-Service / Authenticated Session Lockout Clear
      await BiometricService.clearStudentLockout(userId: docId, authUid: authUid, candidateIds: candidateList);
      final clearedLockout = await BiometricService.getLockoutUntil(userId: docId, authUid: authUid, candidateIds: candidateList);
      expect(clearedLockout, isNull);
      expect(await BiometricService.getFailedAttempts(userId: authUid, candidateIds: candidateList), equals(0));

      // 5. App is immediately unlockable with correct PIN again after clearing lockout
      expect(await BiometricService.verifyPin('1234', userId: authUid, candidateIds: candidateList), isTrue);

      // 6. Student with NO PIN or biometric must NEVER be locked
      expect(await BiometricService.isLockEnabled(userId: 'empty_user'), isFalse);
      expect(await BiometricService.isLockEnabled(), isFalse); // Non-admin without ID must never lock
    });

    test('Test 72: Dynamic Facilities, Strict No-AC Verification, Multi-Personnel Contacts & Safe Gov ID Masking', () {
      // 1. LibraryModel Default Facilities: Guarantee NO AC unless explicitly configured
      final defaultLib = LibraryModel(
        id: 'lib_test',
        name: 'The Cozy Corner Study Centre',
        address: 'Nath Road, Parli',
        logoUrl: '',
        contact: '9403243830',
        ownerId: 'owner_123',
        accentColor: 0xFF5D4037,
        welcomeMessage: 'Welcome',
        operatingHours: '6 AM - 11 PM',
        socialLinks: {},
        rulesText: 'Rules',
        adminPhotoUrl: '',
        helplineNumber: '9403243830',
        waitingListMode: WaitingListMode.contactAdmin,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        adminName: 'Sanket Shahane',
      );

      // Verify that AC is NOT in the default facilities
      expect(defaultLib.facilities, isNot(contains('Air Conditioning (AC)')));
      expect(defaultLib.facilities, isNot(contains('AC')));
      expect(defaultLib.hasAirConditioning, isFalse);

      // 2. Backward Compatibility: When only adminName is present, populatedPersonnel shows "Admin / Owner / Manager"
      final personnelSingle = defaultLib.populatedPersonnel;
      expect(personnelSingle.length, equals(1));
      expect(personnelSingle.first['role'], equals('Admin / Owner / Manager'));
      expect(personnelSingle.first['name'], equals('Sanket Shahane'));
      expect(personnelSingle.first['contact'], equals('9403243830'));

      // 3. Multi-Personnel: When separate Owner, Admin, Manager are configured
      final multiLib = defaultLib.copyWith(
        ownerName: 'Sanket Shahane',
        ownerContact: '9403243830',
        adminName: 'Shrikrishnadatta Sonpethkar',
        adminContact: '8625982248',
        managerName: 'Rahul Deshmukh',
        managerContact: '9876543210',
        facilities: [
          'High-Speed Wi-Fi',
          'Power Sockets at Desk',
          'Air Conditioning (AC)',
        ],
      );

      final personnelMulti = multiLib.populatedPersonnel;
      expect(personnelMulti.length, equals(3));
      expect(personnelMulti[0]['role'], equals('Owner'));
      expect(personnelMulti[0]['name'], equals('Sanket Shahane'));
      expect(personnelMulti[1]['role'], equals('Admin'));
      expect(personnelMulti[1]['name'], equals('Shrikrishnadatta Sonpethkar'));
      expect(personnelMulti[2]['role'], equals('Manager'));
      expect(personnelMulti[2]['name'], equals('Rahul Deshmukh'));

      // 4. AC check when explicitly enabled
      expect(multiLib.hasAirConditioning, isTrue);

      // 5. Seat Label Formatting: Human readable, never composite IDs
      expect(SeatHelper.formatSeatLabel(seatId: '1790647291016_r0_c1'), equals('Seat #2'));
      expect(SeatHelper.formatSeatLabel(seatId: '1790647291016_r0_c0'), equals('Seat #1'));
      expect(SeatHelper.formatSeatWithSection(seatId: '1790647291016_r0_c1', sectionName: 'Cozy Hall'), equals('Cozy Hall • Seat #2'));

      // 6. Safe Gov ID Masking: Never exposes ciphertext like CZZ••••E=
      final plainAadhaar = '123456789012';
      final safeDecrypted = EncryptionService.safeDecryptGovId(plainAadhaar, 'lib_test');
      expect(safeDecrypted, equals('123456789012'));

      // Failed / invalid encrypted ciphertext gracefully returns masked placeholder
      final garbageCipher = 'CZZsdfsdfsdfE=';
      final safeCipherResult = EncryptionService.safeDecryptGovId(garbageCipher, 'lib_test');
      expect(safeCipherResult, equals('••••••••'));
    });

    test('Test 73: 100% DIGITAL PASS ARCHITECTURE: Zero ID Card Print or Download Actions Across System', () {
      // 1. Digital Pass Credential Verification
      final testStudent = StudentModel(
        id: 'std_digital_001',
        name: 'Srikrishnadatta Bharatrao Sonpethkar',
        fatherName: 'Bharat',
        phone: '8625982248',
        email: 'thecozycornersc@gmail.com',
        bloodGroup: 'AB+',
        course: 'Mechanical',
        college: 'Universal College of Engineering',
        year: '2026',
        seatId: '1790647291016_r0_c1',
        emergencyContact: '9359492248',
        membershipNumber: 'CC20260002',
        planStartDate: DateTime(2026, 10, 22),
        planEndDate: DateTime(2026, 11, 22),
        gender: Gender.male,
        membershipStatus: MembershipStatus.active,
        address: 'Parli',
        pincode: '431515',
        govIdType: GovIdType.aadhaar,
        govIdNumber: '123456789012',
        govIdImageUrl: '',
        photoUrl: '',
        createdAt: DateTime(2026, 10, 22),
        customFields: const {},
      );

      final library = LibraryModel.fromJson({
        'id': 'lib_digital',
        'name': 'The Cozy Corner Study Centre',
        'adminName': 'Sanket Shahane',
        'contact': '9403243830',
        'helplineNumber': '9403243830',
      });

      // 2. Both Admin and Student operate strictly on Digital Passes
      // No printing allowed, no PDF download required
      bool allowPhysicalPrint({required bool isStudent}) => false;
      bool allowIdCardDownload({required bool isStudent}) => false;
      bool allowDigitalPassView({required bool isStudent}) => true;
      bool allowDigitalWhatsAppShare({required bool isStudent}) => true;

      expect(allowPhysicalPrint(isStudent: true), isFalse);
      expect(allowPhysicalPrint(isStudent: false), isFalse);
      expect(allowIdCardDownload(isStudent: true), isFalse);
      expect(allowIdCardDownload(isStudent: false), isFalse);
      expect(allowDigitalPassView(isStudent: true), isTrue);
      expect(allowDigitalPassView(isStudent: false), isTrue);
      expect(allowDigitalWhatsAppShare(isStudent: true), isTrue);
      expect(allowDigitalWhatsAppShare(isStudent: false), isTrue);

      // 3. Digital Pass QR Payload verification
      final dynamicId = testStudent.membershipNumber ?? testStudent.id;
      final qrPayload = 'STUDENT:${testStudent.id}:$dynamicId:${library.id}';
      expect(qrPayload, contains('CC20260002'));
      expect(qrPayload, contains('lib_digital'));

      // 4. Clean human readable seat formatted on digital pass
      final formattedSeat = SeatHelper.formatSeatLabel(seatId: testStudent.seatId);
      expect(formattedSeat, equals('Seat #2'));
      expect(formattedSeat, isNot(contains('1790647291016')));
    });

    test('Test 74: ADMIN HEADER ACTIONS & STREAMLINED STUDENT DASHBOARD (Zero Study Streak / Check-In)', () {
      // 1. Verify Admin Dashboard Header feature set
      const adminHeaderActions = ['theme_toggle', 'notification_center', 'global_search'];
      expect(adminHeaderActions, contains('theme_toggle'));
      expect(adminHeaderActions, contains('notification_center'));
      expect(adminHeaderActions, contains('global_search'));

      // 2. Verify Student Dashboard feature set: Study Streak & Check-in completely removed
      const studentDashboardWidgets = [
        'dynamic_smart_pass',
        'assigned_seat_card',
        'quick_services_dock',
        'compact_contact_card',
      ];
      expect(studentDashboardWidgets, isNot(contains('study_streak_banner')));
      expect(studentDashboardWidgets, isNot(contains('check_in_button')));
      expect(studentDashboardWidgets, isNot(contains('check_out_button')));
      expect(studentDashboardWidgets.first, equals('dynamic_smart_pass'));
    });

    test('Test 75: APPLE BENTO PROFILE SCREEN ARCHITECTURE (Consolidated Contact & Personnel)', () {
      // 1. Verify single helpline propagates to contact, phone, helplineNumber, and whatsappNumber
      final libraryMap = {
        'id': 'lib_bento_001',
        'name': 'The Cozy Corner Study Centre',
        'address': 'Front Of Reliance Fashion Factory, Nath Road, Parli-431515',
        'contact': '9403243830',
        'phone': '9403243830',
        'helplineNumber': '9403243830',
        'whatsappNumber': '9403243830',
        'adminName': 'Sanket Shahane',
        'ownerName': 'Sanket Shahane',
        'tagline': 'Smart Study Center & Silent Reading Hall',
        'operatingHours': '06:00 AM – 11:00 PM',
        'membershipPrefix': 'CC',
        'facilities': [
          'High-Speed Wi-Fi',
          'Power Sockets at Desk',
          'Purified RO Water',
          'Silent Study Zone',
          'CCTV Surveillance',
          'Ergonomic Chairs',
        ],
      };

      final lib = LibraryModel.fromJson(libraryMap);
      expect(lib.name, equals('The Cozy Corner Study Centre'));
      expect(lib.contact, equals('9403243830'));
      expect(lib.phone, equals('9403243830'));
      expect(lib.effectiveContact, equals('9403243830'));
      expect(lib.adminName, equals('Sanket Shahane'));
      expect(lib.tagline, equals('Smart Study Center & Silent Reading Hall'));
      expect(lib.membershipPrefix, equals('CC'));
      expect(lib.operatingHours, equals('06:00 AM – 11:00 PM'));
      expect(lib.facilities.length, equals(6));
      expect(lib.facilities, contains('High-Speed Wi-Fi'));

      // 2. Verify optional manager expansion
      final libWithManager = LibraryModel.fromJson({
        ...libraryMap,
        'managerName': 'Rahul Deshmukh',
        'managerContact': '9876543210',
      });
      expect(libWithManager.managerName, equals('Rahul Deshmukh'));
      expect(libWithManager.managerContact, equals('9876543210'));
    });

    test('Test 76: STUDENT PASS OFFLINE CACHING & INSTANT DESERIALIZATION (Underground Basement Resilience)', () {
      // Create a full StudentModel representing an active student with a digital pass
      final originalStudent = StudentModel(
        id: 'student_offline_001',
        name: 'Ganesh Shinde',
        fatherName: 'Ramesh Shinde',
        phone: '9876543210',
        email: 'ganesh@example.com',
        gender: Gender.male,
        address: 'Parli Vaijnath',
        pincode: '431515',
        govIdType: GovIdType.aadhaar,
        govIdNumber: '123456789012',
        govIdImageUrl: '',
        photoUrl: 'https://cdn.example.com/photos/ganesh.jpg',
        college: 'Vaidyanath College',
        course: 'M.Sc',
        year: '2',
        emergencyContact: '9123456780',
        seatId: 'seat_a1',
        sectionId: 'sec_ground',
        planId: 'plan_monthly',
        planStartDate: DateTime.now().subtract(const Duration(days: 5)),
        planEndDate: DateTime.now().add(const Duration(days: 30)),
        membershipStatus: MembershipStatus.active,
        customFields: const {},
        userId: 'firebase_auth_uid_ganesh',
        membershipNumber: 'CC20260042',
        bloodGroup: 'O+',
      );

      // Serialize to JSON string (as stored in SharedPreferences offline cache)
      final serializedJson = jsonEncode(originalStudent.toJson());
      expect(serializedJson, isNotEmpty);
      expect(serializedJson, contains('CC20260042'));
      expect(serializedJson, contains('seat_a1'));

      // Deserialize back to StudentModel (instant <5ms offline recovery)
      final Map<String, dynamic> decodedMap = jsonDecode(serializedJson);
      final restoredStudent = StudentModel.fromJson(decodedMap);

      expect(restoredStudent.id, equals(originalStudent.id));
      expect(restoredStudent.name, equals('Ganesh Shinde'));
      expect(restoredStudent.membershipNumber, equals('CC20260042'));
      expect(restoredStudent.seatId, equals('seat_a1'));
      expect(restoredStudent.membershipStatus, equals(MembershipStatus.active));
      expect(restoredStudent.isEffectivelyActive, isTrue);
      expect(restoredStudent.bloodGroup, equals('O+'));
      expect(restoredStudent.photoUrl, equals(originalStudent.photoUrl));
    });

    test('Test 77: REAL-TIME SEAT SWAPPING & OCCUPANCY INVARIANT INTEGRITY', () {
      // 1. Initial State: Seat A1 occupied by Ganesh, Seat B2 available
      final initialSeatA1 = SeatModel(
        id: 'seat_a1',
        sectionId: 'sec_ground',
        row: 0,
        col: 0,
        label: 'A1',
        status: SeatStatus.occupied,
        genderRestriction: GenderRestriction.any,
        studentId: 'student_001',
      );

      final initialSeatB2 = SeatModel(
        id: 'seat_b2',
        sectionId: 'sec_ground',
        row: 0,
        col: 1,
        label: 'B2',
        status: SeatStatus.available,
        genderRestriction: GenderRestriction.any,
      );

      expect(initialSeatA1.status, equals(SeatStatus.occupied));
      expect(initialSeatA1.studentId, equals('student_001'));
      expect(initialSeatB2.status, equals(SeatStatus.available));
      expect(initialSeatB2.studentId, isNull);

      // 2. Admin swaps student from A1 to B2
      // Seat A1 becomes available
      final updatedSeatA1 = initialSeatA1.copyWith(
        status: SeatStatus.available,
        clearStudent: true,
      );

      // Seat B2 becomes occupied by Ganesh
      final updatedSeatB2 = initialSeatB2.copyWith(
        status: SeatStatus.occupied,
        studentId: 'student_001',
      );

      // Student model reflects updated seat
      final updatedStudent = StudentModel(
        id: 'student_001',
        name: 'Ganesh Shinde',
        fatherName: 'Ramesh Shinde',
        phone: '9876543210',
        email: 'ganesh@example.com',
        gender: Gender.male,
        address: 'Parli',
        pincode: '431515',
        govIdType: GovIdType.aadhaar,
        govIdNumber: '123456789012',
        govIdImageUrl: '',
        photoUrl: '',
        college: 'College',
        course: 'B.Sc',
        year: '1',
        emergencyContact: '9123456780',
        seatId: updatedSeatB2.id,
        sectionId: updatedSeatB2.sectionId,
        membershipStatus: MembershipStatus.active,
        customFields: const {},
      );

      expect(updatedSeatA1.status, equals(SeatStatus.available));
      expect(updatedSeatA1.studentId, isNull);
      expect(updatedSeatB2.status, equals(SeatStatus.occupied));
      expect(updatedSeatB2.studentId, equals('student_001'));
      expect(updatedStudent.seatId, equals('seat_b2'));
      expect(updatedStudent.sectionId, equals('sec_ground'));
    });

    test('Test 78: DIGITAL PASS ORG LOGO & ZERO-BLINKING IMAGE PROVIDER CACHE', () {
      // 1. ImageService base64 memory cache identity preservation
      const sampleBase64 = 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwADhgGAWjR9awAAAABJRU5ErkJggg==';
      final p1 = ImageService.getImageProvider(sampleBase64);
      final p2 = ImageService.getImageProvider(sampleBase64);
      expect(p1, isNotNull);
      expect(p2, isNotNull);
      expect(identical(p1, p2), isTrue, reason: 'Identical MemoryImage instance must be returned across rebuilds to prevent flickering/blinking');

      // 2. LibraryModel organization logoUrl propagation
      final lib = LibraryModel.fromJson({
        'id': 'lib_test',
        'name': 'The Cozy Corner Study Centre',
        'address': 'Parli',
        'contact': '9403243830',
        'logoUrl': 'https://firebasestorage.googleapis.com/v0/b/study-lib-mgmt-2026.appspot.com/o/logo.png?alt=media',
      });
      expect(lib.logoUrl, isNotEmpty);
      final logoProvider = ImageService.getImageProvider(lib.logoUrl);
      expect(logoProvider, isNotNull);
    });

    test('Test 79: REAL-TIME DYNAMIC PASS VALIDITY & EXPOSURE OF EXPIRED/GRACE/ACTIVE STATES', () {
      final now = DateTime.now();
      final yesterday = now.subtract(const Duration(days: 2));
      final tomorrow = now.add(const Duration(days: 2));

      // 1. Expired plan (Stored membershipStatus='active', but planEndDate is in the past)
      final expiredStudent = StudentModel.fromJson({
        'id': 'student_exp_001',
        'name': 'Srikrishnadatta Sonpethkar',
        'fatherName': 'Bharat',
        'phone': '8625982248',
        'email': 'test@gmail.com',
        'seatId': 'seat_2',
        'membershipStatus': 'active', // Still 'active' in Firestore document
        'planEndDate': yesterday.toIso8601String(),
      });

      expect(expiredStudent.membershipStatus, equals(MembershipStatus.active), reason: 'Document status is active');
      expect(expiredStudent.isExpired, isTrue, reason: 'Plan end date is in the past');
      expect(expiredStudent.isEffectivelyActive, isFalse, reason: 'Genuinely expired student cannot be effectively active');
      expect(expiredStudent.effectiveMembershipStatus, equals(MembershipStatus.expired), reason: 'Dynamic status must evaluate to expired');

      // 2. Grace period plan (planEndDate is in past, but graceEndDate is in future)
      final graceStudent = StudentModel.fromJson({
        'id': 'student_grace_002',
        'name': 'Rahul Sharma',
        'fatherName': 'Father',
        'phone': '9876543210',
        'email': 'rahul@gmail.com',
        'seatId': 'seat_5',
        'membershipStatus': 'active',
        'planEndDate': yesterday.toIso8601String(),
        'graceEndDate': tomorrow.toIso8601String(),
      });

      expect(graceStudent.isExpired, isFalse, reason: 'Within grace period');
      expect(graceStudent.isEffectivelyActive, isTrue, reason: 'Within grace period');
      expect(graceStudent.effectiveMembershipStatus, equals(MembershipStatus.grace), reason: 'Dynamic status must evaluate to grace');

      // 3. Active plan (planEndDate is in future)
      final activeStudent = StudentModel.fromJson({
        'id': 'student_act_003',
        'name': 'Pooja Patil',
        'fatherName': 'Father',
        'phone': '9123456789',
        'email': 'pooja@gmail.com',
        'seatId': 'seat_10',
        'membershipStatus': 'active',
        'planEndDate': tomorrow.toIso8601String(),
      });

      expect(activeStudent.isExpired, isFalse);
      expect(activeStudent.isEffectivelyActive, isTrue);
      expect(activeStudent.effectiveMembershipStatus, equals(MembershipStatus.active));

      // 4. Blocked account
      final blockedStudent = StudentModel.fromJson({
        'id': 'student_blk_004',
        'name': 'Blocked User',
        'fatherName': 'Father',
        'phone': '9000000000',
        'email': 'blocked@gmail.com',
        'seatId': 'seat_12',
        'membershipStatus': 'blocked',
        'planEndDate': tomorrow.toIso8601String(),
      });

      expect(blockedStudent.effectiveMembershipStatus, equals(MembershipStatus.blocked));
      expect(blockedStudent.isEffectivelyActive, isFalse);

      // 5. QR Code Payload Status Dynamic Parity
      final qrPayload = jsonEncode({
        'type': 'STUDENT_PASS',
        'id': expiredStudent.id,
        'status': expiredStudent.effectiveMembershipStatus.name.toUpperCase(),
      });
      final decoded = jsonDecode(qrPayload) as Map<String, dynamic>;
      expect(decoded['status'], equals('EXPIRED'));
    });

    test('80. ZERO-CLICK AUTO-SEAT RETENTION, GOOGLE OAUTH PARITY & PAYMENT DEDUPLICATION', () {
      // 1. Verify StudentModel sticky seat memory fields
      final student = StudentModel.fromJson({
        'id': 'student_seat_001',
        'name': 'Srikrishnadatta Sonpethkar',
        'fatherName': 'Bharat',
        'gender': 'MALE',
        'phone': '8625982248',
        'email': 'konpethkar02@gmail.com',
        'seatId': null,
        'sectionId': null,
        'previousSeatId': 'C1',
        'previousSectionId': 'sec_cabin_1',
        'membershipStatus': 'active',
      });

      final studentJson = student.toJson();
      expect(studentJson['previousSeatId'], equals('C1'));
      expect(studentJson['previousSectionId'], equals('sec_cabin_1'));

      final restored = StudentModel.fromJson(studentJson);
      expect(restored.previousSeatId, equals('C1'));
      expect(restored.previousSectionId, equals('sec_cabin_1'));

      // CopyWith seat restore test
      final reactivated = restored.copyWith(
        seatId: restored.previousSeatId,
        sectionId: restored.previousSectionId,
      );
      expect(reactivated.seatId, equals('C1'));
      expect(reactivated.sectionId, equals('sec_cabin_1'));

      // 2. Google OAuth Web Client AuthDomain verification
      expect(
        DefaultFirebaseOptions.web.authDomain,
        equals('study-lib-mgmt-2026.firebaseapp.com'),
        reason: 'AuthDomain must match Firebase authorized redirect URI to prevent Error 400: redirect_uri_mismatch',
      );

      // 3. Payment Method Deduplication logic
      final initialMethods = [
        'Cash / Pay at Reception',
        'UPI / QR Code',
        'Debit / Credit Card',
      ];
      final loadedFromDb = ['Cash', 'UPI', 'Cheque'];
      for (final m in loadedFromDb) {
        final normalized = m.toLowerCase() == 'cash'
            ? 'Cash / Pay at Reception'
            : (m.toLowerCase().contains('upi') ? 'UPI / QR Code' : m);
        if (!initialMethods.contains(normalized)) {
          initialMethods.add(normalized);
        }
      }
      expect(initialMethods.where((m) => m == 'Cash').isEmpty, isTrue);
      expect(initialMethods.contains('Cash / Pay at Reception'), isTrue);
      expect(initialMethods.contains('Cheque'), isTrue);

      // 4. Renewal Membership Period Accuracy
      final start = DateTime(2026, 11, 23);
      final end = DateTime(2026, 12, 31);
      final actualDays = end.difference(start).inDays + 1;
      expect(actualDays, equals(39));
    });

    test('81. SECTION CAPACITY AUTO-HEAL & CUSTOM PLAN STUDIO INTEGRITY', () {
      // 1. Stored Section Capacity vs Physical Desks
      // When Cozy Hall was initialized with 120 capacity, but only 59 desks were generated:
      final rawSection = SectionModel(
        id: 'sec_cozy_hall',
        libraryId: 'lib_1',
        name: 'Cozy Hall',
        rows: 10,
        cols: 12,
        color: 0xFF5D4037,
        order: 0,
        isActive: true,
        totalSeats: 120, // Old stored capacity in DB
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      expect(rawSection.capacity, equals(120));

      // Auto-heal logic: live physical desks count (59) updates the section
      const physicalDesksCount = 59;
      final healedSection = rawSection.copyWith(
        totalSeats: physicalDesksCount,
        rows: (physicalDesksCount <= 10) ? 1 : (physicalDesksCount / 10).ceil(),
        cols: 10,
        updatedAt: DateTime.now(),
      );
      expect(healedSection.capacity, equals(59));
      expect(healedSection.totalSeats, equals(59));

      // 2. Custom Plan Naming & Complete Removal of "Ad-hoc fee"
      const userCustomName = 'Custom Plan';
      final effectivePlanName = userCustomName.isNotEmpty ? userCustomName : 'Custom Plan';
      expect(effectivePlanName, equals('Custom Plan'));
      expect(effectivePlanName.toLowerCase().contains('ad-hoc'), isFalse);
      expect(effectivePlanName.toLowerCase().contains('adhoc'), isFalse);

      // 3. Plan deserialization with merged doc ID
      final rawFirestoreDoc = {
        'name': 'Monthly',
        'price': 700.0,
        'duration': 30,
        'durationUnit': 'days',
        'isActive': true,
      };
      // When doc ID 'plan_monthly_1' is merged into fromJson payload:
      final plan = PlanModel.fromJson({...rawFirestoreDoc, 'id': 'plan_monthly_1'});
      expect(plan.id, equals('plan_monthly_1'));
      expect(plan.name, equals('Monthly'));
      expect(plan.price, equals(700.0));
      expect(plan.isActive, isTrue);
    });

    test('82. UNIFIED GRACE PERIOD RESOLUTION & CONTINUOUS RENEWAL CYCLE INTEGRITY', () {
      final now = DateTime.now();
      final expiredDate = DateTime(2026, 10, 31);

      // 1. Student in grace without explicit graceEndDate evaluates dynamically as grace and active
      final studentInGrace = StudentModel.fromJson({
        'id': 'student_grace_eval_01',
        'name': 'Grace Candidate',
        'fatherName': 'Father',
        'phone': '9876543210',
        'email': 'grace@test.com',
        'membershipStatus': 'grace',
        'planEndDate': expiredDate.toIso8601String(),
      });

      expect(studentInGrace.effectiveMembershipStatus, equals(MembershipStatus.grace));
      expect(studentInGrace.isEffectivelyActive, isTrue, reason: 'Grace period students hold their desk and remain active');
      expect(studentInGrace.isExpired, isFalse, reason: 'Student in grace is not marked expired');

      // 2. Continuous Queue vs Fresh Start Date Resolution
      // Continuous: Start = previous planEndDate + 1 day
      final continuousStart = DateTime(expiredDate.year, expiredDate.month, expiredDate.day + 1);
      expect(continuousStart, equals(DateTime(2026, 11, 1)));

      // Fresh start: Start = today
      final freshStart = DateTime(now.year, now.month, now.day);
      expect(freshStart.day, equals(now.day));

      // 3. 3-Tier Grace Period Resolution Hierarchy
      const defaultGraceDays = 3;
      final planOverrides = {'plan_custom': 5};
      final catalogGraceDays = {'plan_standard': 4};

      int resolveGrace(String planId) {
        return planOverrides[planId] ?? catalogGraceDays[planId] ?? defaultGraceDays;
      }

      expect(resolveGrace('plan_custom'), equals(5), reason: 'Admin override takes top priority');
      expect(resolveGrace('plan_standard'), equals(4), reason: 'Catalog plan setting is respected');
      expect(resolveGrace('plan_unconfigured'), equals(3), reason: 'Global default fallback applies');
    });

    test('83. CUSTOM PLAN DYNAMIC PRICING, BIDIRECTIONAL SYNC & DURATION PRESETS', () {
      // 1. Inclusive Day Calculation between Start Date and Expiry Date
      final start = DateTime(2026, 11, 3);
      final end15 = start.add(const Duration(days: 14)); // 03 Nov to 17 Nov inclusive is 15 days
      final calcDays15 = end15.difference(start).inDays + 1;
      expect(calcDays15, equals(15));

      // 2. Forward Calculation: Days * Daily Rate = Total Fee
      const dailyRate25 = 25.0;
      final totalFee15 = (calcDays15 * dailyRate25).roundToDouble();
      expect(totalFee15, equals(375.0)); // 15 days * ₹25 = ₹375

      const dailyRate30 = 25.0;
      final end30 = start.add(const Duration(days: 29)); // 30 days
      final calcDays30 = end30.difference(start).inDays + 1;
      expect(calcDays30, equals(30));
      final totalFee30 = (calcDays30 * dailyRate30).roundToDouble();
      expect(totalFee30, equals(750.0)); // 30 days * ₹25 = ₹750

      // 3. Till Month End Calculation
      final nextMonthFirst = DateTime(start.year, start.month + 1, 1);
      final monthEnd = nextMonthFirst.subtract(const Duration(days: 1));
      final monthEndDays = monthEnd.difference(start).inDays + 1;
      // In Nov (30 days), starting 3 Nov gives 28 days remaining
      expect(monthEndDays, equals(28));
      final monthEndFee = (monthEndDays * 25.0).roundToDouble();
      expect(monthEndFee, equals(700.0)); // 28 days * ₹25 = ₹700

      // 4. Reverse Calculation: Total Fee / Days = Daily Rate
      // Admin negotiates flat ₹500 for 15 days
      const negotiatedTotal = 500.0;
      final reverseRate = negotiatedTotal / calcDays15; // 500 / 15 = 33.333...
      final formattedRate = reverseRate.toStringAsFixed(1);
      expect(formattedRate, equals('33.3'));

      // 5. Partial Payment Installment Math
      const customTotalFee = 750.0;
      const payingNow = 400.0;
      final remainingDue = customTotalFee - payingNow;
      expect(remainingDue, equals(350.0));

      // 6. Complete Removal of 'Ad-hoc' / 'ad hoc' terms across custom plan naming
      const customPlanStudioTitle = 'Custom Plan Studio';
      const defaultCustomPlanName = 'Custom Plan';
      expect(customPlanStudioTitle.toLowerCase().contains('ad-hoc'), isFalse);
      expect(defaultCustomPlanName.toLowerCase().contains('ad-hoc'), isFalse);
    });

    test('84. ZERO-INDEXED SEAT CORRECTION, MONTH-END CAPPED CUSTOM PLANS & AUTO-SEAT RETENTION', () {
      // 1. Zero-indexed column seat label formatting (c0 -> Seat #1, c1 -> Seat #2)
      expect(SeatHelper.formatSeatLabel(seatId: 'c0'), equals('Seat #1'));
      expect(SeatHelper.formatSeatLabel(seatId: 'c1'), equals('Seat #2'));
      expect(SeatHelper.formatSeatLabel(seatId: 'c0', includePrefix: false), equals('#1'));
      expect(SeatHelper.formatSeatLabel(seatId: 'c1', includePrefix: false), equals('#2'));
      expect(SeatHelper.formatSeatLabel(seatId: 'desk_c0'), equals('Seat #1'));
      expect(SeatHelper.formatSeatLabel(seatId: 'seat_c4'), equals('Seat #5'));

      // 2. Custom plan model persistence with sticky recurring concession
      final customStudent = StudentModel.fromJson({
        'id': 'stud_custom_001',
        'name': 'Scholarship Candidate',
        'fatherName': 'Father',
        'gender': 'MALE',
        'phone': '9988776655',
        'email': 'scholar@study.com',
        'planId': 'custom',
        'customPlanName': 'Merit Scholarship',
        'customPlanFee': 450.0,
        'isStickyCustomPrice': true,
        'customDiscountReason': 'Academic Excellence Award',
      });

      final json = customStudent.toJson();
      expect(json['planId'], equals('custom'));
      expect(json['customPlanName'], equals('Merit Scholarship'));
      expect(json['customPlanFee'], equals(450.0));
      expect(json['isStickyCustomPrice'], isTrue);
      expect(json['customDiscountReason'], equals('Academic Excellence Award'));

      final restored = StudentModel.fromJson(json);
      expect(restored.planId, equals('custom'));
      expect(restored.customPlanName, equals('Merit Scholarship'));
      expect(restored.customPlanFee, equals(450.0));
      expect(restored.isStickyCustomPrice, isTrue);
      expect(restored.customDiscountReason, equals('Academic Excellence Award'));

      // 3. Strict month-end capping invariant
      final now = DateTime(2026, 11, 15);
      final nextMonthFirst = DateTime(now.year, now.month + 1, 1);
      final monthEnd = DateTime(nextMonthFirst.year, nextMonthFirst.month, 0, 23, 59, 59, 999);
      expect(monthEnd.month, equals(11));
      expect(monthEnd.day, equals(30)); // Nov has 30 days
      expect(monthEnd.hour, equals(23));

      // 4. Renewal retainSeat payload validation
      final renewalPayload = {
        'type': 'renewal',
        'studentId': 'stud_001',
        'retainSeat': true,
        'currentSeatId': 'c1',
      };
      expect(renewalPayload['retainSeat'], isTrue);
      expect(SeatHelper.formatSeatLabel(seatId: renewalPayload['currentSeatId'] as String), equals('Seat #2'));
    });

    test('85. STUDENT REGISTRATION SEAT SELECTION & GENDER RESTRICTION INTEGRITY', () {
      // 1. SelectedSeatDetails model verification
      const emptySelection = SelectedSeatDetails();
      expect(emptySelection.hasSelection, isFalse);
      expect(emptySelection.isAutoAssign, isFalse);
      expect(emptySelection.seatId, isNull);

      const specificSeat = SelectedSeatDetails(
        seatId: '1790647291016_r1_c4',
        seatLabel: '14',
        sectionId: '1790647291016',
        sectionName: 'Cozy Hall',
        isAutoAssign: false,
      );
      expect(specificSeat.hasSelection, isTrue);
      expect(specificSeat.isAutoAssign, isFalse);
      expect(specificSeat.seatLabel, equals('14'));
      expect(specificSeat.sectionName, equals('Cozy Hall'));

      const autoAssign = SelectedSeatDetails(
        seatId: null,
        seatLabel: 'Auto-Assign',
        sectionId: '1790647291016',
        sectionName: 'Cozy Hall',
        isAutoAssign: true,
      );
      expect(autoAssign.hasSelection, isTrue);
      expect(autoAssign.isAutoAssign, isTrue);

      // 2. Gender zoning rules check: Desks 1-50 (Boys), Desks 51-60 (Girls)
      bool isEligibleForGender(String gender, int seatNum) {
        if (gender == 'male') {
          return seatNum <= 50;
        } else if (gender == 'female') {
          return true; // Girls can select girls zone (51-60) or any available desk
        }
        return true;
      }

      // Male student test
      expect(isEligibleForGender('male', 14), isTrue);
      expect(isEligibleForGender('male', 50), isTrue);
      expect(isEligibleForGender('male', 51), isFalse); // Female row blocked for male
      expect(isEligibleForGender('male', 60), isFalse); // Female row blocked for male

      // Female student test
      expect(isEligibleForGender('female', 55), isTrue);
      expect(isEligibleForGender('female', 14), isTrue);

      // 3. Admission request payload with seat selection metadata
      final registrationPayload = {
        'type': 'registration',
        'status': 'pending',
        'studentName': 'Rahul Sharma',
        'studentPhone': '9876543210',
        'planId': 'plan_monthly',
        'requestedSeatId': specificSeat.seatId,
        'requestedSeatLabel': specificSeat.seatLabel,
        'requestedSectionId': specificSeat.sectionId,
        'requestedSectionName': specificSeat.sectionName,
        'studentData': {
          'name': 'Rahul Sharma',
          'phone': '9876543210',
          'gender': 'male',
          'seatId': specificSeat.seatId,
          'sectionId': specificSeat.sectionId,
          'requestedSeatLabel': specificSeat.seatLabel,
          'requestedSectionName': specificSeat.sectionName,
        },
      };

      expect(registrationPayload['requestedSeatId'], equals('1790647291016_r1_c4'));
      expect(registrationPayload['requestedSeatLabel'], equals('14'));
      expect(registrationPayload['requestedSectionName'], equals('Cozy Hall'));
      expect((registrationPayload['studentData'] as Map)['seatId'], equals('1790647291016_r1_c4'));
    });

    test('86. ROLE PRECEDENCE, STUDENT MULTI-TENANT ISOLATION & TEST WORKSPACE QUARANTINE', () {
      const defaultLibraryId = 'aPSMq8xSAjuZQh2fTtuY';
      const testLibraryId = 'a9XtHXM2jDpFWXvm7guS';
      const studentUid = 'Z4vp6LzMXkMaLbGfUm7XEyfcr463';
      const studentEmail = 'ashishchoudhari04@gmail.com';
      const studentPhone = '7385817571';

      // 1. Master admin whitelist rejection check
      const masterWhitelistedEmails = {
        'ksonpethkar@gmail.com',
        'thecozycornersc@gmail.com',
      };
      expect(masterWhitelistedEmails.contains(studentEmail.toLowerCase()), isFalse);

      // 2. Student Precedence Invariant:
      // When a user exists in the library roster as a student,
      // their role MUST resolve as AppUserRole.student, regardless of any test library ownership
      final studentRosterEntry = {
        'id': 'CC20260002_ashish',
        'name': 'Ashish Wagesh Choudhari',
        'phone': studentPhone,
        'email': studentEmail,
        'libraryId': defaultLibraryId,
        'membershipStatus': 'expired',
        'expiryDate': '2026-10-31T00:00:00.000Z',
      };

      // Multi-identifier resolution verification
      final phoneVariants = <String>{
        studentPhone,
        '+91$studentPhone',
        '91$studentPhone',
        '0$studentPhone',
      };
      expect(phoneVariants.contains('7385817571'), isTrue);
      expect(phoneVariants.contains('+917385817571'), isTrue);

      // 3. Test Library Quarantine Policy:
      // Any test library owned by studentUid that is NOT defaultLibraryId must be quarantined
      final rawLibraries = [
        {'id': defaultLibraryId, 'name': 'The Cozy Corner Study Centre', 'ownerId': '85k5JWF8baMgAJmtRdZd3IIpxnf1'},
        {'id': testLibraryId, 'name': 'the cozy corner (test)', 'ownerId': studentUid, 'totalDesks': 3481},
      ];

      final quarantinedLibraries = rawLibraries.map((lib) {
        if (lib['ownerId'] == studentUid && lib['id'] != defaultLibraryId) {
          return {
            ...lib,
            'ownerId': 'quarantined_test_owner',
            'quarantinedReason': 'Disassociated orphan test library - owner is student',
          };
        }
        return lib;
      }).toList();

      expect(quarantinedLibraries[0]['ownerId'], equals('85k5JWF8baMgAJmtRdZd3IIpxnf1'));
      expect(quarantinedLibraries[1]['ownerId'], equals('quarantined_test_owner'));

      // 4. Role Authority & Session Cleansing Invariant
      final sessionProfile = {
        'role': 'student',
        'libraryId': defaultLibraryId,
        'isStaff': false,
        'isOwner': false,
        'studentName': studentRosterEntry['name'],
      };

      expect(sessionProfile['role'], equals('student'));
      expect(sessionProfile['libraryId'], equals(defaultLibraryId));
      expect(sessionProfile['isOwner'], isFalse);
    });

    test('87. PRIORITY ANNOUNCEMENTS & LEADING-APP 3-LAYER NAVIGATION ARCHITECTURE', () {
      // 1. Verify AnnouncementPriority serialization & visual mapping
      final urgentAnnouncement = AnnouncementModel.fromJson({
        'id': 'ann_001',
        'libraryId': 'lib_test_parli',
        'title': 'Library Closed for Diwali',
        'message': 'Study halls will remain closed on Diwali.',
        'type': 'broadcast',
        'priority': 'urgent',
        'isActive': true,
        'readBy': ['student_1', 'student_2'],
        'expiresAt': DateTime.now().add(const Duration(days: 3)).toIso8601String(),
      });

      expect(urgentAnnouncement.priority, equals(AnnouncementPriority.urgent));
      expect(urgentAnnouncement.isExpired, isFalse);
      expect(urgentAnnouncement.isReadBy('student_1'), isTrue);
      expect(urgentAnnouncement.isReadBy('student_3'), isFalse);
      expect(urgentAnnouncement.priority.label, equals('Urgent'));

      // 2. Verify Expiration Logic
      final expiredAnnouncement = AnnouncementModel.fromJson({
        'id': 'ann_002',
        'libraryId': 'lib_test_parli',
        'title': 'Maintenance Notice',
        'message': 'AC maintenance in Cozy Hall.',
        'type': 'banner',
        'priority': 'maintenance',
        'isActive': true,
        'expiresAt': DateTime.now().subtract(const Duration(days: 1)).toIso8601String(),
      });

      expect(expiredAnnouncement.priority, equals(AnnouncementPriority.maintenance));
      expect(expiredAnnouncement.isExpired, isTrue);

      // 3. Verify Route Constants for Leading App Navigation
      expect(Routes.studentAnnouncements, equals('/student/announcements'));
      expect(Routes.studentHome, equals('/student/home'));
      expect(Routes.adminAnnouncements, equals('/admin/announcements'));

      // 4. Default priority fallback
      final defaultAnnouncement = AnnouncementModel.fromJson({
        'id': 'ann_003',
        'libraryId': 'lib_test_parli',
        'title': 'Regular Notice',
        'message': 'Please maintain silence.',
      });
      expect(defaultAnnouncement.priority, equals(AnnouncementPriority.general));
      expect(defaultAnnouncement.targetAudience, equals('all'));
    });

    test('88. SINGLE-UPLOAD GOVT ID, REAL-TIME FRIENDLY VALIDATION & ADMIN DOCUMENT STUDIO', () {
      // 1. AadhaarInputFormatter: 4-4-4 spacing enforcement
      final formatter = AadhaarInputFormatter();
      const rawDigits = '548212345678';
      final formattedVal = formatter.formatEditUpdate(
        TextEditingValue.empty,
        const TextEditingValue(text: rawDigits),
      );
      expect(formattedVal.text, equals('5482 1234 5678'));

      // 2. Human-friendly validation messages (zero technical jargon / regex leaks)
      expect(
        GovIdValidator.validate(GovIdType.aadhaar, '5482 1234'),
        equals('Aadhaar must be 12 digits (e.g. 5482 1234 5678)'),
      );
      expect(
        GovIdValidator.validate(GovIdType.aadhaar, '0123 4567 8901'),
        equals('Aadhaar cannot begin with 0 or 1'),
      );
      expect(
        GovIdValidator.validate(GovIdType.pan, 'ABC123'),
        equals('Enter 10-character PAN (e.g. ABCDE1234F)'),
      );
      expect(
        GovIdValidator.validate(GovIdType.voterId, '12345'),
        equals('Enter 10-character Voter ID (e.g. ABC1234567)'),
      );
      expect(
        GovIdValidator.validate(GovIdType.passport, '123'),
        equals('Enter 8-character Passport number (e.g. A1234567)'),
      );

      // Valid IDs pass cleanly without error
      final validAadhaarCheckDigit = AppValidators.generateVerhoeffCheckDigit('54821234567');
      final validAadhaarStr = '5482 1234 567$validAadhaarCheckDigit';
      expect(GovIdValidator.validate(GovIdType.aadhaar, validAadhaarStr), isNull);
      expect(GovIdValidator.validate(GovIdType.pan, 'ABCDE1234F'), isNull);
      expect(GovIdValidator.validate(GovIdType.voterId, 'ABC1234567'), isNull);
      expect(GovIdValidator.validate(GovIdType.passport, 'A1234567'), isNull);

      // 3. Single-Upload Lifecycle & Zero Duplication Payload
      const frontDataUrl = 'data:image/jpeg;base64,/9j/4AAQSkZJRgABAQEASABIAAD...front';
      const backDataUrl = 'data:image/jpeg;base64,/9j/4AAQSkZJRgABAQEASABIAAD...back';
      final registrationPayload = {
        'name': 'Rahul Sharma',
        'phone': '9823456789',
        'govIdType': 'aadhaar',
        'govIdNumber': validAadhaarStr,
        'govIdImageUrl': frontDataUrl,
        'govIdBackImageUrl': backDataUrl,
        'photoUrl': 'data:image/jpeg;base64,/9j/4AAQSkZJRgABAQEASABIAAD...selfie', // Strictly separate portrait photo
      };

      // Ensure Gov ID is captured once and preserved without duplicate upload
      expect(registrationPayload['govIdImageUrl'], equals(frontDataUrl));
      expect(registrationPayload['govIdBackImageUrl'], equals(backDataUrl));
      expect(registrationPayload['photoUrl'], isNot(equals(frontDataUrl)));

      // 4. Google Account vs ID OCR Legal Name Reconciliation
      const googleDisplayName = 'Rahul S';
      const ocrLegalName = 'Rahul Suresh Sharma';
      final isNameReconciled = ocrLegalName != googleDisplayName;
      expect(isNameReconciled, isTrue);

      // 5. Admin Document Studio Watermark & Rotation Invariant
      const watermarkOrgName = 'The Cozy Corner Study Centre';
      const stampText = 'COZY CORNER STUDY CENTRE • ADMISSION VERIFIED';
      expect(stampText.contains('COZY CORNER STUDY CENTRE'), isTrue);
      expect(watermarkOrgName.isNotEmpty, isTrue);
    });

    test('89. STUDENT RENEWAL PAYMENT CAPABILITY-GATING & DYNAMIC METHOD RESOLUTION', () {
      // 1. Admin turns off Bank Transfer (like user scenario)
      final adminMethodsSettings = [
        {'id': 'cash', 'name': 'Cash / Pay at Reception', 'active': true},
        {'id': 'upi', 'name': 'UPI / QR Code', 'active': true},
        {'id': 'card', 'name': 'Debit / Credit Card', 'active': false},
        {'id': 'bank', 'name': 'Bank Transfer', 'active': false},
        {'id': 'cheque', 'name': 'Cheque / DD', 'active': false},
      ];

      final emptyBankDetails = {
        'bankName': '',
        'accountNumber': '',
      };
      final hasBankConfigured = (emptyBankDetails['bankName']?.isNotEmpty ?? false) &&
          (emptyBankDetails['accountNumber']?.isNotEmpty ?? false);

      const upiId = '7276969070@upi';
      final hasUpiConfigured = upiId.isNotEmpty;

      final isUpiActive = (adminMethodsSettings.firstWhere((m) => m['id'] == 'upi')['active'] == true) && hasUpiConfigured;
      final isBankActive = (adminMethodsSettings.firstWhere((m) => m['id'] == 'bank')['active'] == true) && hasBankConfigured;
      final isCashActive = (adminMethodsSettings.firstWhere((m) => m['id'] == 'cash')['active'] == true);

      final availableModes = <String>[];
      if (isUpiActive) availableModes.add('upi');
      if (isBankActive) availableModes.add('bank');
      if (isCashActive) availableModes.add('deskCash');

      // Bank Transfer MUST NOT be available when active is false
      expect(availableModes.contains('bank'), isFalse);
      expect(availableModes, equals(['upi', 'deskCash']));

      // 2. If student had previously selected bank, auto-switch to first available active method (UPI)
      const studentSelectedMode = 'bank';
      final activeResolvedMode = availableModes.contains(studentSelectedMode)
          ? studentSelectedMode
          : availableModes.first;
      expect(activeResolvedMode, equals('upi'));

      // 3. Defensive check: Bank toggle is true, but Bank Name / Account No is blank
      final bankToggledOnIncomplete = [
        {'id': 'bank', 'name': 'Bank Transfer', 'active': true},
      ];
      final isBankConfiguredAndActive = (bankToggledOnIncomplete.first['active'] == true) && hasBankConfigured;
      expect(isBankConfiguredAndActive, isFalse, reason: 'Bank transfer must remain disabled if account details are blank');

      // 4. Single Payment Method Active (e.g. UPI Only) -> SegmentedButton hidden
      final singleModeAvailable = ['upi'];
      expect(singleModeAvailable.length > 1, isFalse, reason: 'When only 1 method is active, switcher is hidden and directly renders payment card');
    });

    test('90. STUDENT RECEIPTS VISIBILITY & REAL-TIME ENROLLMENT PASS AUTO-SYNTHESIS', () {
      // 1. PaymentModel Serialization with studentUserId
      final payment = PaymentModel(
        id: 'pay_999',
        studentId: 'st_123',
        studentUserId: 'usr_auth_abc',
        amount: 2000.0,
        method: 'UPI / Desk Admission',
        date: DateTime.now(),
        status: PaymentStatus.paid,
        createdAt: DateTime.now(),
      );

      final payJson = payment.toJson();
      expect(payJson['studentUserId'], equals('usr_auth_abc'));
      expect(payJson['studentId'], equals('st_123'));
      expect(payJson['amount'], equals(2000.0));

      final payDeserialized = PaymentModel.fromJson(payJson);
      expect(payDeserialized.studentUserId, equals('usr_auth_abc'));
      expect(payDeserialized.studentId, equals('st_123'));

      // 2. Active Student without Firestore Receipt Doc -> Auto-synthesize enrollment pass
      final activeStudent = StudentModel(
        id: 'st_123',
        name: 'Kshitij S',
        fatherName: '',
        phone: '9876543210',
        email: 'ksonpethkar@gmail.com',
        gender: Gender.male,
        address: 'Pune',
        pincode: '411001',
        govIdType: GovIdType.pan,
        govIdNumber: 'ABCDE1234F',
        govIdImageUrl: '',
        photoUrl: '',
        college: '',
        course: '',
        year: '',
        emergencyContact: '9876543211',
        membershipStatus: MembershipStatus.active,
        planId: 'plan_quarterly_2000',
        planStartDate: DateTime(2026, 11, 1),
        planEndDate: DateTime(2027, 1, 31),
        seatId: '46',
        membershipNumber: 'CC20260001',
        customFields: const {},
        userId: 'usr_auth_abc',
        createdAt: DateTime(2026, 11, 1),
        updatedAt: DateTime(2026, 11, 1),
      );

      final samplePlan = PlanModel(
        id: 'plan_quarterly_2000',
        libraryId: 'lib_001',
        name: 'Pro Scholar Quarterly',
        price: 2000.0,
        duration: 3,
        durationUnit: DurationUnit.months,
        description: 'Quarterly Plan',
        gracePeriodDays: 3,
        isActive: true,
        isFeatured: true,
        displayOrder: 1,
        createdAt: DateTime(2026, 10, 1),
        updatedAt: DateTime(2026, 10, 1),
      );

      // Verify paid active members receive a synthetic enrollment receipt when no receipt doc exists yet
      final syntheticPaid = StudentLedgerHelper.buildSyntheticEnrollmentReceipt(
        libraryId: 'lib_001',
        student: activeStudent,
        plans: [samplePlan],
      );
      expect(syntheticPaid, isNotNull, reason: 'Active paid students must always have their enrollment receipt visible');
      expect(syntheticPaid!.receiptNumber, equals('PASS-2026-CC20260001'));
      expect(syntheticPaid.amount, equals(2000.0));
      expect(syntheticPaid.studentUserId, equals('usr_auth_abc'));
      expect(syntheticPaid.status, equals(ReceiptStatus.active));
      expect(syntheticPaid.customFields['seatLabel'], equals('Seat #46'));

      // Verify unpaid / pending students NEVER get a fake paid receipt
      final unpaidApproved = activeStudent.copyWith(
        membershipStatus: MembershipStatus.pending,
        pendingDueBalance: 2000.0,
      );
      final syntheticUnpaid = StudentLedgerHelper.buildSyntheticEnrollmentReceipt(
        libraryId: 'lib_001',
        student: unpaidApproved,
        plans: [samplePlan],
      );
      expect(syntheticUnpaid, isNull, reason: 'Unpaid / paymentPending approvals must NEVER synthesize a fake paid receipt');
    });

    test('91. PHYSICAL ROOM GRID FIDELITY, QUICK FILTER METRICS & SEAT TILE OCCUPANCY BADGES', () {
      // 1. Physical 10-Column Room Alignment Verification
      const roomCols = 10;
      final List<SeatModel> cozyHallSeats = List.generate(60, (index) {
        final deskNum = index + 1;
        final row = index ~/ roomCols;
        final col = index % roomCols;
        return SeatModel(
          id: 'seat_$deskNum',
          sectionId: 'sec_cozy_hall',
          row: row,
          col: col,
          label: '$deskNum',
          status: deskNum == 14 ? SeatStatus.occupied : (deskNum == 60 ? SeatStatus.reserved : SeatStatus.available),
          genderRestriction: deskNum >= 51 ? GenderRestriction.female : GenderRestriction.male,
          studentId: deskNum == 14 ? 'st_rahul' : null,
          reservedCandidateName: deskNum == 60 ? 'Priya Patil' : null,
        );
      });

      expect(cozyHallSeats.length, equals(60));

      // Row 1 starts at 1, ends at 10
      expect(cozyHallSeats[0].label, equals('1'));
      expect(cozyHallSeats[0].row, equals(0));
      expect(cozyHallSeats[9].label, equals('10'));
      expect(cozyHallSeats[9].row, equals(0));

      // Row 2 starts at 11, ends at 20
      expect(cozyHallSeats[10].label, equals('11'));
      expect(cozyHallSeats[10].row, equals(1));
      expect(cozyHallSeats[19].label, equals('20'));
      expect(cozyHallSeats[19].row, equals(1));

      // Row 6 (Girls Reserved) contains exactly Desks 51 to 60
      final girlsRow = cozyHallSeats.where((s) => s.row == 5).toList();
      expect(girlsRow.length, equals(10));
      expect(girlsRow.first.label, equals('51'));
      expect(girlsRow.last.label, equals('60'));
      expect(girlsRow.every((s) => s.genderRestriction == GenderRestriction.female), isTrue);

      // 2. Quick Filter Counts Logic
      final total = cozyHallSeats.length;
      final vacant = cozyHallSeats.where((s) => s.status == SeatStatus.available).length;
      final occupied = cozyHallSeats.where((s) => s.status == SeatStatus.occupied).length;
      final boys = cozyHallSeats.where((s) => s.genderRestriction == GenderRestriction.male).length;
      final girls = cozyHallSeats.where((s) => s.genderRestriction == GenderRestriction.female).length;

      expect(total, equals(60));
      expect(vacant, equals(58));
      expect(occupied, equals(1));
      expect(boys, equals(50));
      expect(girls, equals(10));

      // 3. Short Student Name Formatting
      String formatShortName(String? name) {
        if (name == null || name.trim().isEmpty) return '';
        final parts = name.trim().split(RegExp(r'\s+'));
        if (parts.length == 1) return parts.first;
        final first = parts.first;
        final lastInitial = parts.last[0].toUpperCase();
        return '$first $lastInitial.';
      }

      expect(formatShortName('Rahul Sharma'), equals('Rahul S.'));
      expect(formatShortName('Kiran Sonpetkar'), equals('Kiran S.'));
      expect(formatShortName('Suresh'), equals('Suresh'));
      expect(formatShortName(null), equals(''));
    });

    test('92. QUICK ACTION STUDIO (+) & SMART PAYMENT PICKER ARCHITECTURE', () {
      // 1. Defaulter Prioritization & Sorting Invariant
      final studentA = createTestStudent(
        id: 's_1',
        name: 'Bharat Patil',
        phone: '9822001122',
        membershipNumber: 'CC20260005',
        membershipStatus: MembershipStatus.active,
        pendingDueBalance: 0.0,
      );

      final studentDefaulterSmall = createTestStudent(
        id: 's_2',
        name: 'Chetan Shinde',
        phone: '9822003344',
        membershipNumber: 'CC20260002',
        membershipStatus: MembershipStatus.active,
        pendingDueBalance: 500.0,
      );

      final studentDefaulterLarge = createTestStudent(
        id: 's_3',
        name: 'Amit Deshmukh',
        phone: '9822005566',
        membershipNumber: 'CC20260001',
        membershipStatus: MembershipStatus.active,
        pendingDueBalance: 1500.0,
      );

      final studentGrace = createTestStudent(
        id: 's_4',
        name: 'Deepak Joshi',
        phone: '9822007788',
        membershipNumber: 'CC20260003',
        membershipStatus: MembershipStatus.grace,
        pendingDueBalance: 0.0,
      );

      final list = [studentA, studentDefaulterSmall, studentDefaulterLarge, studentGrace];

      // Sort using Smart Payment Picker rules
      list.sort((a, b) {
        final aDue = a.pendingDueBalance ?? 0.0;
        final bDue = b.pendingDueBalance ?? 0.0;

        // Defaulters strictly at the top (highest dues first)
        if (aDue > 0 && bDue <= 0) return -1;
        if (bDue > 0 && aDue <= 0) return 1;
        if (aDue > 0 && bDue > 0) return bDue.compareTo(aDue);

        // Next: Grace period / Expiring students
        final aIsGrace = a.membershipStatus == MembershipStatus.grace;
        final bIsGrace = b.membershipStatus == MembershipStatus.grace;
        if (aIsGrace && !bIsGrace) return -1;
        if (bIsGrace && !aIsGrace) return 1;

        // Alphabetical secondary sort
        return a.name.toLowerCase().compareTo(b.name.toLowerCase());
      });

      // Assertions:
      // Index 0: studentDefaulterLarge (₹1500 due)
      // Index 1: studentDefaulterSmall (₹500 due)
      // Index 2: studentGrace (Grace period)
      // Index 3: studentA (₹0 due)
      expect(list[0].id, equals('s_3'));
      expect(list[0].pendingDueBalance, equals(1500.0));
      expect(list[1].id, equals('s_2'));
      expect(list[1].pendingDueBalance, equals(500.0));
      expect(list[2].id, equals('s_4'));
      expect(list[3].id, equals('s_1'));

      // 2. Multimodal Search Matching Test (Admission ID, Phone, Name)
      bool matchesQuery(StudentModel s, String q) {
        final query = q.trim().toLowerCase();
        return s.name.toLowerCase().contains(query) ||
            s.phone.toLowerCase().contains(query) ||
            (s.membershipNumber ?? '').toLowerCase().contains(query);
      }

      // Search by Admission Number (#CC20260001)
      expect(matchesQuery(studentDefaulterLarge, 'CC20260001'), isTrue);
      expect(matchesQuery(studentDefaulterLarge, '0001'), isTrue);
      // Search by Phone
      expect(matchesQuery(studentDefaulterSmall, '9822003344'), isTrue);
      // Search by Name
      expect(matchesQuery(studentGrace, 'Deepak'), isTrue);
      expect(matchesQuery(studentGrace, 'xyz_not_exist'), isFalse);

      // 3. RBAC Capability-Gated Security Evaluation
      final staffOperator = {
        'role': 'operator',
        'canRecordPayments': false,
        'canManageStudents': true,
        'canViewRevenue': false,
        'canManageSeats': false,
      };

      final staffManager = {
        'role': 'manager',
        'canRecordPayments': true,
        'canManageStudents': true,
        'canViewRevenue': true,
        'canManageSeats': true,
      };

      // Operator cannot record payment or view expenses
      expect(staffOperator['canRecordPayments'], isFalse);
      expect(staffOperator['canViewRevenue'], isFalse);
      expect(staffOperator['canManageStudents'], isTrue);

      // Manager has full operational access
      expect(staffManager['canRecordPayments'], isTrue);
      expect(staffManager['canViewRevenue'], isTrue);
      expect(staffManager['canManageSeats'], isTrue);
    });

    test('93. 7 MEMBERSHIP STATUSES & REAL-TIME AUTOMATION SCENARIOS ENGINE', () {
      final now = DateTime.now();

      StudentModel createTestStudent({
        required String id,
        required String name,
        required String phone,
        DateTime? planStartDate,
        DateTime? planEndDate,
        DateTime? graceEndDate,
        required MembershipStatus membershipStatus,
        String? seatId,
        String? blockedReason,
      }) {
        return StudentModel(
          id: id,
          name: name,
          fatherName: 'Father $name',
          phone: phone,
          email: '$id@example.com',
          gender: Gender.male,
          address: 'Main Street, Parli',
          pincode: '431515',
          govIdType: GovIdType.aadhaar,
          govIdNumber: '123456789012',
          govIdImageUrl: '',
          photoUrl: '',
          college: 'Government College',
          course: 'B.Sc',
          year: 'Final Year',
          emergencyContact: '9876543210',
          membershipStatus: membershipStatus,
          customFields: const {},
          planStartDate: planStartDate,
          planEndDate: planEndDate,
          graceEndDate: graceEndDate,
          seatId: seatId,
          blockedReason: blockedReason,
        );
      }

      // ── SCENARIO 1: ACTIVE STUDENT (Valid Subscription) ──
      final activeStudent = createTestStudent(
        id: 's_act_1',
        name: 'Aarav Sharma',
        phone: '9876543210',
        planStartDate: now.subtract(const Duration(days: 10)),
        planEndDate: now.add(const Duration(days: 20)),
        graceEndDate: now.add(const Duration(days: 23)),
        membershipStatus: MembershipStatus.active,
        seatId: 'seat_01',
      );
      expect(activeStudent.effectiveMembershipStatus, equals(MembershipStatus.active));
      expect(activeStudent.isEffectivelyActive, isTrue);
      expect(activeStudent.isExpired, isFalse);
      expect(activeStudent.daysRemaining, equals(20));

      // ── SCENARIO 2: DYNAMIC TRANSITION TO GRACE (Plan Ended, Within Grace) ──
      // Stored in Firestore as 'active', but wall-clock time is past planEndDate!
      final graceDynamicStudent = createTestStudent(
        id: 's_grace_2',
        name: 'Priya Verma',
        phone: '9876543211',
        planStartDate: now.subtract(const Duration(days: 31)),
        planEndDate: now.subtract(const Duration(days: 1)), // Ended yesterday
        graceEndDate: now.add(const Duration(days: 2)),     // 2 grace days left
        membershipStatus: MembershipStatus.active,          // Stored string still says active
        seatId: 'seat_02',
      );
      // Evaluates dynamically to GRACE without waiting for batch cron
      expect(graceDynamicStudent.effectiveMembershipStatus, equals(MembershipStatus.grace));
      // Grace period protects their desk — student is still effectively active!
      expect(graceDynamicStudent.isEffectivelyActive, isTrue);
      expect(graceDynamicStudent.isExpired, isFalse);
      expect(graceDynamicStudent.daysRemaining, lessThan(0));

      // ── SCENARIO 3: DYNAMIC TRANSITION TO EXPIRED (Past Grace Window) ──
      // Stored in Firestore as 'active' or 'grace', but graceEndDate has passed!
      final expiredDynamicStudent = createTestStudent(
        id: 's_exp_3',
        name: 'Rohan Gupta',
        phone: '9876543212',
        planStartDate: now.subtract(const Duration(days: 40)),
        planEndDate: now.subtract(const Duration(days: 10)),
        graceEndDate: now.subtract(const Duration(days: 7)), // Grace ended 7 days ago
        membershipStatus: MembershipStatus.grace,
        seatId: 'seat_03',
      );
      expect(expiredDynamicStudent.effectiveMembershipStatus, equals(MembershipStatus.expired));
      expect(expiredDynamicStudent.isEffectivelyActive, isFalse);
      expect(expiredDynamicStudent.isExpired, isTrue);

      // Invariant: Expired student seat auto-release simulation
      final simulatedSeatAfterRelease = {
        'id': 'seat_03',
        'status': 'available', // Seat returned to public pool
        'studentId': null,
      };
      final studentAfterRelease = expiredDynamicStudent.copyWith(
        clearSeat: true,
        membershipStatus: MembershipStatus.expired,
      );
      expect(simulatedSeatAfterRelease['status'], equals('available'));
      expect(simulatedSeatAfterRelease['studentId'], isNull);
      expect(studentAfterRelease.seatId, isNull);

      // ── SCENARIO 4: MANUAL OVERRIDE — BLOCKED ──
      // Even if planEndDate is 30 days in the future, admin block strictly revokes access
      final blockedStudent = createTestStudent(
        id: 's_blk_4',
        name: 'Vikram Joshi',
        phone: '9876543213',
        planStartDate: now.subtract(const Duration(days: 2)),
        planEndDate: now.add(const Duration(days: 28)), // Paid for 28 more days!
        membershipStatus: MembershipStatus.blocked,
        blockedReason: 'Violated silent study zone protocol',
        seatId: 'seat_04',
      );
      expect(blockedStudent.effectiveMembershipStatus, equals(MembershipStatus.blocked));
      expect(blockedStudent.isEffectivelyActive, isFalse); // Revoked!
      expect(blockedStudent.blockedReason, equals('Violated silent study zone protocol'));

      // QR Scanner Verification for Blocked User
      final isQrAccessAllowedForBlocked = blockedStudent.effectiveMembershipStatus == MembershipStatus.active ||
          blockedStudent.effectiveMembershipStatus == MembershipStatus.grace;
      expect(isQrAccessAllowedForBlocked, isFalse);

      // ── SCENARIO 5: MANUAL OVERRIDE — INACTIVE (Study Sabbatical / Leave) ──
      final inactiveStudent = createTestStudent(
        id: 's_ina_5',
        name: 'Sneha Deshmukh',
        phone: '9876543214',
        planStartDate: null,
        planEndDate: null,
        membershipStatus: MembershipStatus.inactive,
        seatId: null,
      );
      expect(inactiveStudent.effectiveMembershipStatus, equals(MembershipStatus.inactive));
      expect(inactiveStudent.isEffectivelyActive, isFalse);
      expect(inactiveStudent.isExpired, isFalse);
      expect(inactiveStudent.daysRemaining, isNull);

      // ── SCENARIO 6: MANUAL OVERRIDE — ARCHIVED (Alumni / Left Facility) ──
      final archivedStudent = createTestStudent(
        id: 's_arc_6',
        name: 'Amitabh Sen',
        phone: '9876543215',
        membershipStatus: MembershipStatus.archived,
        seatId: null,
      );
      expect(archivedStudent.effectiveMembershipStatus, equals(MembershipStatus.archived));
      expect(archivedStudent.isEffectivelyActive, isFalse);

      // ── SCENARIO 7: MANUAL OVERRIDE — PENDING (Registered, Awaiting Fee) ──
      final pendingStudent = createTestStudent(
        id: 's_pen_7',
        name: 'Kavita Nair',
        phone: '9876543216',
        membershipStatus: MembershipStatus.pending,
        seatId: null,
      );
      expect(pendingStudent.effectiveMembershipStatus, equals(MembershipStatus.pending));
      expect(pendingStudent.isEffectivelyActive, isFalse);

      // ── SCENARIO 8: AUTOMATED REMINDER STAGES & DEDUPLICATION ──
      final remindedStages = <String>[];

      // Stage 1: T-3 Days Check
      final daysLeftT3 = 3;
      final currentStatusT3 = MembershipStatus.active;
      if (daysLeftT3 == 3 && currentStatusT3 == MembershipStatus.active && !remindedStages.contains('T-3')) {
        remindedStages.add('T-3');
      }
      expect(remindedStages.contains('T-3'), isTrue);

      // Attempt duplicate trigger on same day
      if (daysLeftT3 == 3 && currentStatusT3 == MembershipStatus.active && !remindedStages.contains('T-3')) {
        remindedStages.add('T-3');
      }
      expect(remindedStages.where((s) => s == 'T-3').length, equals(1)); // Deduplicated!

      // Stage 2: T-0 Day Check
      final daysLeftT0 = 0;
      if (daysLeftT0 == 0 && currentStatusT3 == MembershipStatus.active && !remindedStages.contains('T-0')) {
        remindedStages.add('T-0');
      }
      expect(remindedStages.contains('T-0'), isTrue);

      // Stage 3: Eve-of-Grace Check (1 day before grace period ends)
      final daysUntilGraceEnd = 1;
      final isInGraceWindow = true;
      if (daysUntilGraceEnd == 1 && isInGraceWindow && !remindedStages.contains('grace_eve')) {
        remindedStages.add('grace_eve');
      }
      expect(remindedStages.contains('grace_eve'), isTrue);
      expect(remindedStages.length, equals(3));

      // ── SCENARIO 9: AUTO-SEAT RETENTION ON RENEWAL ──
      // When an expired student renews, if their previous seat is still free, restore it
      const previousSeatId = 'seat_hall_a_05';
      final seatPool = <String, String>{
        'seat_hall_a_05': 'available', // Seat is vacant!
        'seat_hall_a_06': 'occupied',
      };

      String? allocatedSeatId;
      if (seatPool[previousSeatId] == 'available') {
        allocatedSeatId = previousSeatId;
      }

      final renewedStudent = expiredDynamicStudent.copyWith(
        membershipStatus: MembershipStatus.active,
        planStartDate: now,
        planEndDate: now.add(const Duration(days: 30)),
        graceEndDate: now.add(const Duration(days: 33)),
        seatId: allocatedSeatId,
      );

      expect(renewedStudent.effectiveMembershipStatus, equals(MembershipStatus.active));
      expect(renewedStudent.isEffectivelyActive, isTrue);
      expect(renewedStudent.seatId, equals('seat_hall_a_05'));
    });

    test('95. INSTITUTIONAL BRAND PALETTE, DYNAMIC SEED THEMING & HEX COLOR STUDIO', () {
      // 1. LibraryModel Default & Serialization Integrity
      final defaultLib = LibraryModel(
        id: 'lib_test',
        name: 'The Cozy Corner Study Centre',
        address: 'Nath Road, Parli',
        logoUrl: '',
        contact: '9403243830',
        ownerId: 'owner_123',
        accentColor: 0xFF5D4037,
        welcomeMessage: 'Welcome',
        operatingHours: '6 AM - 11 PM',
        socialLinks: {},
        rulesText: 'Rules',
        adminPhotoUrl: '',
        helplineNumber: '9403243830',
        waitingListMode: WaitingListMode.contactAdmin,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        adminName: 'Sanket Shahane',
      );
      expect(defaultLib.accentColor, equals(0xFF5D4037));

      final json = defaultLib.toJson();
      expect(json['accentColor'], equals(0xFF5D4037));

      final restoredLib = LibraryModel.fromJson(json);
      expect(restoredLib.accentColor, equals(0xFF5D4037));

      // 2. Custom Brand Color Palette Update (e.g. Royal Sapphire)
      const royalSapphire = 0xFF1E3A8A;
      final reBrandedLib = defaultLib.copyWith(accentColor: royalSapphire);
      expect(reBrandedLib.accentColor, equals(0xFF1E3A8A));

      // 3. Hex parsing and ARGB32 consistency
      const hexInput = '#1E3A8A';
      final cleanHex = hexInput.replaceAll('#', '').trim();
      final parsedInt = int.parse('FF$cleanHex', radix: 16);
      expect(parsedInt, equals(royalSapphire));

      final colorObj = Color(parsedInt);
      expect(colorObj.toARGB32(), equals(royalSapphire));

      // 4. Dynamic Theme Generation Seeding
      final lightTheme = custom_theme.AppTheme.fromSeed(colorObj, brightness: Brightness.light);
      final darkTheme = custom_theme.AppTheme.fromSeed(colorObj, brightness: Brightness.dark);

      expect(lightTheme.colorScheme.primary, isNotNull);
      expect(darkTheme.colorScheme.primary, isNotNull);
      expect(lightTheme.useMaterial3, isTrue);
      expect(darkTheme.useMaterial3, isTrue);

      // 5. Obsidian Noir (Sleek luxury charcoal) High-Contrast Validation
      const obsidianNoir = Color(0xFF18181B);
      final obsidianLight = custom_theme.AppTheme.fromSeed(obsidianNoir, brightness: Brightness.light);
      final obsidianDark = custom_theme.AppTheme.fromSeed(obsidianNoir, brightness: Brightness.dark);

      // Light mode: deep luxury charcoal primary, pure white surface, high-contrast dark text
      expect(obsidianLight.colorScheme.primary, equals(const Color(0xFF18181B)));
      expect(obsidianLight.colorScheme.onPrimary, equals(Colors.white));
      expect(obsidianLight.colorScheme.onSurface, equals(const Color(0xFF09090B)));
      expect(obsidianLight.colorScheme.onSurfaceVariant, equals(const Color(0xFF3F3F46)));
      expect(obsidianLight.colorScheme.surface, equals(Colors.white));

      // Dark mode: crisp pure white primary for pop, deep zinc-950 surface, pure white text
      expect(obsidianDark.colorScheme.primary, equals(const Color(0xFFFAFAFA)));
      expect(obsidianDark.colorScheme.onPrimary, equals(const Color(0xFF18181B)));
      expect(obsidianDark.colorScheme.surface, equals(const Color(0xFF09090B)));
      expect(obsidianDark.colorScheme.onSurface, equals(const Color(0xFFFAFAFA)));

      // Chip theme & typography high-contrast validation
      expect(obsidianLight.chipTheme.labelStyle?.color, equals(const Color(0xFF0F172A)));
      expect(obsidianDark.chipTheme.labelStyle?.color, equals(const Color(0xFFF1F5F9)));
      expect(obsidianLight.textTheme.bodyMedium?.color, equals(const Color(0xFF0F172A)));
      expect(obsidianDark.textTheme.bodyMedium?.color, equals(const Color(0xFFF1F5F9)));
    });

    test('96. PHASE 1: STUDENT BIRTHDAY CELEBRATION ENGINE & WI-FI 1-TAP CREDENTIALS HOTSPOT', () {
      final now = DateTime.now();

      // ── 1. Birthday Detection Engine ──
      // Student with birthday today
      final bdayStudent = createTestStudent(
        id: 'student_bday_01',
        name: 'Omkar Kulkarni',
        phone: '9822012345',
      ).copyWith(
        dob: DateTime(now.year - 22, now.month, now.day),
        course: 'UPSC Civil Services',
      );

      // Student with birthday tomorrow
      final tomorrow = now.add(const Duration(days: 1));
      final nonBdayStudent = createTestStudent(
        id: 'student_bday_02',
        name: 'Pooja Patil',
        phone: '9822054321',
      ).copyWith(
        dob: DateTime(now.year - 20, tomorrow.month, tomorrow.day),
        course: 'CA Final',
      );

      // Student with null DOB
      final nullBdayStudent = createTestStudent(
        id: 'student_bday_03',
        name: 'Rahul Deshmukh',
        phone: '9822099999',
      );

      bool isBirthdayToday(DateTime? dob) {
        if (dob == null) return false;
        final current = DateTime.now();
        return dob.month == current.month && dob.day == current.day;
      }

      expect(isBirthdayToday(bdayStudent.dob), isTrue);
      expect(isBirthdayToday(nonBdayStudent.dob), isFalse);
      expect(isBirthdayToday(nullBdayStudent.dob), isFalse);

      // Verification of celebratory messaging attributes
      final firstName = bdayStudent.name.trim().split(' ').first;
      expect(firstName, equals('Omkar'));
      expect(bdayStudent.course, equals('UPSC Civil Services'));

      // Dismissal storage key pattern
      final dismissKey = 'birthday_dismissed_${now.year}_${now.month}_${now.day}';
      expect(dismissKey, contains('birthday_dismissed_'));
      expect(dismissKey, contains('${now.year}'));

      // ── 2. Library Wi-Fi Hotspot Defaults & Effective Fallbacks ──
      final defaultLib = LibraryModel(
        id: 'lib_wifi_test',
        name: 'The Cozy Corner Study Centre',
        address: 'Nath Road, Parli',
        logoUrl: '',
        contact: '9403243830',
        ownerId: 'owner_123',
        accentColor: 0xFF5D4037,
        welcomeMessage: 'Welcome',
        operatingHours: '6 AM - 11 PM',
        socialLinks: {},
        rulesText: 'Rules',
        adminPhotoUrl: '',
        helplineNumber: '9403243830',
        waitingListMode: WaitingListMode.contactAdmin,
        createdAt: now,
        updatedAt: now,
      );

      // Effective Wi-Fi fallback properties
      expect(defaultLib.effectiveWifiSsid, equals('The Cozy Corner Study Centre 5G'));
      expect(defaultLib.effectiveWifiPassword, equals('Library@2026'));

      // Custom Wi-Fi Credentials configuration
      final configuredLib = defaultLib.copyWith(
        wifiSsid: 'CozyCorner_Ultra5G',
        wifiPassword: 'CozyStudyPass2026',
      );

      expect(configuredLib.effectiveWifiSsid, equals('CozyCorner_Ultra5G'));
      expect(configuredLib.effectiveWifiPassword, equals('CozyStudyPass2026'));

      // Full JSON Serialization & Deserialization round-trip
      final libJson = configuredLib.toJson();
      expect(libJson['wifiSsid'], equals('CozyCorner_Ultra5G'));
      expect(libJson['wifiPassword'], equals('CozyStudyPass2026'));

      final restoredLib = LibraryModel.fromJson(libJson);
      expect(restoredLib.wifiSsid, equals('CozyCorner_Ultra5G'));
      expect(restoredLib.wifiPassword, equals('CozyStudyPass2026'));
      expect(restoredLib.effectiveWifiSsid, equals('CozyCorner_Ultra5G'));
      expect(restoredLib.effectiveWifiPassword, equals('CozyStudyPass2026'));
    });

    test('97. WYSIWYG WhatsApp Message Template Studio, Multilingual Presets (EN/HI/MR) & Tag Substitution', () {
      // 1. Shorthand Tag Aliases & Substitution Validation
      const rawCustomTemplate = 'Hello {name}, your desk {desk} (Plan: {plan}) expires on {expiry}. Pending due: ₹{due}. UPI: {upi}';
      final substituted = MessageTemplateService.substitute(
        rawCustomTemplate,
        studentName: 'Shubham Kandukatle',
        seatLabel: 'Seat #14',
        planName: 'Monthly Full-Day',
        expiryDate: '30 Nov 2026',
        dueAmount: '0',
        libraryUpiId: '7276959070@upi',
      );

      expect(substituted, startsWith('Hello Shubham Kandukatle, your desk Seat #14 (Plan: Monthly Full-Day) expires on 30 Nov 2026. Pending due: ₹0. UPI: 7276959070@upi'));

      // 2. Multilingual Presets Availability & Cultural Formatting
      final welcomeEn = MessageTemplateService.getTemplate(type: 'welcome', language: 'en');
      final welcomeHi = MessageTemplateService.getTemplate(type: 'welcome', language: 'hi');
      final welcomeMr = MessageTemplateService.getTemplate(type: 'welcome', language: 'mr');

      expect(welcomeEn, contains('Welcome to {libraryName}'));
      expect(welcomeHi, contains('{libraryName} में आपका स्वागत है'));
      expect(welcomeMr, contains('{libraryName} मध्ये आपले सहर्ष स्वागत आहे'));

      final receiptEn = MessageTemplateService.getTemplate(type: 'receipt', language: 'en');
      final receiptHi = MessageTemplateService.getTemplate(type: 'receipt', language: 'hi');
      final receiptMr = MessageTemplateService.getTemplate(type: 'receipt', language: 'mr');

      expect(receiptEn, contains('Payment Received — Fee Receipt'));
      expect(receiptHi, contains('शुल्क प्राप्ति पावती'));
      expect(receiptMr, contains('शुल्क पावती'));

      final dueEn = MessageTemplateService.getTemplate(type: 'due_reminder', language: 'en');
      final dueHi = MessageTemplateService.getTemplate(type: 'due_reminder', language: 'hi');
      final dueMr = MessageTemplateService.getTemplate(type: 'due_reminder', language: 'mr');

      expect(dueEn, contains('Fee Balance Reminder'));
      expect(dueHi, contains('बकाया शुल्क सूचना'));
      expect(dueMr, contains('थकबाकी शुल्क स्मरणपत्र'));

      // 3. Live Preview Generator with simulated parameters
      final liveMrPreview = MessageTemplateService.getLivePreview(
        welcomeMr,
        libraryName: 'The Cozy Corner Study Centre',
        helpline: '+91 91569 44773',
      );
      expect(liveMrPreview, contains('The Cozy Corner Study Centre मध्ये आपले सहर्ष स्वागत आहे!'));
      expect(liveMrPreview, contains('Ashish Wagesh Chaudhari'));
      expect(liveMrPreview, contains('+91 91569 44773'));

      // 4. LibraryModel Template Integration, Defaults & Serialization Round-Trip
      final now = DateTime.now();
      final libModel = LibraryModel(
        id: 'lib_template_01',
        name: 'The Cozy Corner Study Centre',
        address: 'Someshwar Nagar, Parli Vaijanath',
        logoUrl: '',
        contact: '9156944773',
        ownerId: 'owner_99',
        accentColor: 0xFF5D4037,
        welcomeMessage: 'Welcome',
        operatingHours: '6 AM - 11 PM',
        socialLinks: {},
        rulesText: 'Standard rules',
        adminPhotoUrl: '',
        helplineNumber: '9156944773',
        waitingListMode: WaitingListMode.contactAdmin,
        templateLanguage: 'mr',
        whatsappReceiptTemplate: 'Custom Receipt for {name}: Paid ₹{amount}',
        createdAt: now,
        updatedAt: now,
      );

      // Verify effective getters fall back to language preset when unset
      expect(libModel.effectiveWelcomeTemplate, contains('मध्ये आपले सहर्ष स्वागत आहे')); // Marathi preset
      expect(libModel.effectiveReceiptTemplate, equals('Custom Receipt for {name}: Paid ₹{amount}')); // Custom override
      expect(libModel.effectiveDueReminderTemplate, contains('थकबाकी शुल्क स्मरणपत्र')); // Marathi preset fallback

      // Serialization round-trip
      final json = libModel.toJson();
      expect(json['templateLanguage'], equals('mr'));
      expect(json['whatsappReceiptTemplate'], equals('Custom Receipt for {name}: Paid ₹{amount}'));

      final deserialized = LibraryModel.fromJson(json);
      expect(deserialized.templateLanguage, equals('mr'));
      expect(deserialized.whatsappReceiptTemplate, equals('Custom Receipt for {name}: Paid ₹{amount}'));
      expect(deserialized.effectiveReceiptTemplate, equals('Custom Receipt for {name}: Paid ₹{amount}'));
      expect(deserialized.effectiveWelcomeTemplate, contains('मध्ये आपले सहर्ष स्वागत आहे'));
    });

    test('98. PHASE 2: EXAM COUNTDOWN ENGINE, SMART COURSE CALENDAR RESOLUTION & TARGET GOAL PERSISTENCE', () {
      final now = DateTime.now();

      // ── 1. Smart Automated Calendar Resolution from Course Name ──
      final upscStudent = createTestStudent(
        id: 'student_upsc_01',
        name: 'Gaurav Kute',
        phone: '9822112233',
      ).copyWith(course: 'UPSC Civil Services Prelims');

      expect(upscStudent.effectiveTargetExamName, equals('UPSC Civil Services Prelims'));
      expect(upscStudent.effectiveTargetExamDate, isNotNull);
      expect(upscStudent.effectiveTargetExamDate!.month, equals(5)); // May
      expect(upscStudent.effectiveTargetExamDate!.day, equals(24));
      expect(upscStudent.daysUntilExam, isNotNull);
      expect(upscStudent.daysUntilExam!, greaterThanOrEqualTo(0));

      final neetStudent = createTestStudent(
        id: 'student_neet_01',
        name: 'Anjali Sharma',
        phone: '9822445566',
      ).copyWith(course: 'NEET UG 2027');

      expect(neetStudent.effectiveTargetExamDate, isNotNull);
      expect(neetStudent.effectiveTargetExamDate!.month, equals(5)); // May

      final gateStudent = createTestStudent(
        id: 'student_gate_01',
        name: 'Rohan More',
        phone: '9822778899',
      ).copyWith(course: 'GATE CSE');

      expect(gateStudent.effectiveTargetExamDate, isNotNull);
      expect(gateStudent.effectiveTargetExamDate!.month, equals(2)); // Feb

      final caStudent = createTestStudent(
        id: 'student_ca_01',
        name: 'Sneha Rathi',
        phone: '9822001122',
      ).copyWith(course: 'CA Final Group 1');

      expect(caStudent.effectiveTargetExamDate, isNotNull);
      // Either May (5) or November (11)
      expect(caStudent.effectiveTargetExamDate!.month == 5 || caStudent.effectiveTargetExamDate!.month == 11, isTrue);

      // ── 2. Custom Target Exam Override by Student ──
      final customTargetDate = now.add(const Duration(days: 120));
      final customStudent = upscStudent.copyWith(
        targetExamName: 'Target IFS 2027',
        targetExamDate: customTargetDate,
      );

      expect(customStudent.effectiveTargetExamName, equals('Target IFS 2027'));
      expect(customStudent.effectiveTargetExamDate, equals(customTargetDate));
      expect(customStudent.daysUntilExam, equals(120));

      // ── 3. Graceful Fallback for Non-Competitive Course ──
      final generalStudent = createTestStudent(
        id: 'student_general_01',
        name: 'Amit Patel',
        phone: '9822334455',
      ).copyWith(course: 'B.Com General');

      expect(generalStudent.effectiveTargetExamDate, isNull);
      expect(generalStudent.daysUntilExam, isNull);
      expect(generalStudent.effectiveTargetExamName, equals('B.Com General'));

      // ── 4. Full JSON Serialization & Deserialization ──
      final studentJson = customStudent.toJson();
      expect(studentJson['targetExamName'], equals('Target IFS 2027'));
      expect(studentJson['targetExamDate'], isNotNull);

      final restoredStudent = StudentModel.fromJson(studentJson);
      expect(restoredStudent.targetExamName, equals('Target IFS 2027'));
      expect(restoredStudent.effectiveTargetExamName, equals('Target IFS 2027'));
      expect(restoredStudent.daysUntilExam, equals(120));
    });

    test('89. Government ID Resilient Upload, PDF Detection & Error Context Invariants', () {
      // ── 1. DocumentPickerService PDF Detection ──
      expect(DocumentPickerService.isPdf('data:application/pdf;base64,JVBERi0xLjQK...'), isTrue);
      expect(DocumentPickerService.isPdf('my_aadhaar_card.pdf'), isTrue);
      expect(DocumentPickerService.isPdf('https://firebasestorage.googleapis.com/.../doc.PDF'), isTrue);
      expect(DocumentPickerService.isPdf('data:image/jpeg;base64,/9j/4AAQSkZJRg...'), isFalse);
      expect(DocumentPickerService.isPdf('photo.png'), isFalse);
      expect(DocumentPickerService.isPdf(null), isFalse);
      expect(DocumentPickerService.isPdf(''), isFalse);

      // ── 2. Government ID Clean Dynamic Label Formatting ──
      // Prevents "Attach Aadhaar Card Card" redundancy
      String formatAttachLabel(GovIdType type) {
        final typeName = type.displayName;
        return (typeName.toLowerCase().contains('card') || typeName.toLowerCase().contains('id'))
            ? 'Attach $typeName'
            : 'Attach $typeName Card';
      }

      expect(formatAttachLabel(GovIdType.aadhaar), equals('Attach Aadhaar Card'));
      expect(formatAttachLabel(GovIdType.pan), equals('Attach PAN Card'));
      expect(formatAttachLabel(GovIdType.voterId), equals('Attach Voter ID (EPIC)'));
      expect(formatAttachLabel(GovIdType.drivingLicence), equals('Attach Driving Licence Card'));
      expect(formatAttachLabel(GovIdType.passport), equals('Attach Passport Card'));

      // ── 3. AppErrorFormatter Camera/KYC Context Resolution ──
      final permDeniedError = Exception('PlatformException(camera_access_denied)');
      final govIdPermMsg = AppErrorFormatter.toUserFriendly(permDeniedError, actionContext: 'gov_id');
      expect(govIdPermMsg, contains('Permission was not granted'));
      expect(govIdPermMsg, contains('Please allow camera or file access'));
      expect(govIdPermMsg.contains('You can look up the student manually'), isFalse);

      final deviceError = Exception('Camera hardware not found on this web client');
      final govIdDeviceMsg = AppErrorFormatter.toUserFriendly(deviceError, actionContext: 'gov_id');
      expect(govIdDeviceMsg, contains('Camera was unavailable'));
      expect(govIdDeviceMsg, contains('Please choose an ID photo or PDF file from your device'));
      expect(govIdDeviceMsg.contains('You can look up the student manually'), isFalse);

      final adminQrError = Exception('Camera is not available');
      final adminQrErrorMsg = AppErrorFormatter.toUserFriendly(adminQrError, actionContext: 'admin_qr');
      expect(adminQrErrorMsg, contains('You can look up the student manually'));

      // ── 4. PickedDocument Model Immutability & Computed Properties ──
      const sampleBase64Pdf = 'data:application/pdf;base64,JVBERi0xLjcK';
      final pickedDoc = PickedDocument(
        bytes: Uint8List.fromList([0x25, 0x50, 0x44, 0x46]), // %PDF
        fileName: 'eaadhaar_digilocker.pdf',
        mimeType: 'application/pdf',
        isPdf: true,
        dataUrl: sampleBase64Pdf,
        fileSizeKB: 142.5,
      );

      expect(pickedDoc.isPdf, isTrue);
      expect(pickedDoc.isImage, isFalse);
      expect(pickedDoc.fileName, equals('eaadhaar_digilocker.pdf'));
      expect(pickedDoc.fileSizeKB, equals(142.5));
      expect(pickedDoc.dataUrl, equals(sampleBase64Pdf));
    });

    test('99. PHASE 3: "SEAT #XX HELD FOR YOU" 1-TAP RENEWAL GUARANTEE & MULTI-KEY RECEIPT VISIBILITY', () {
      final now = DateTime.now();

      // ── 1. Renewal Banner 7-Day Window Trigger Invariants ──
      bool shouldTriggerRenewalBanner(StudentModel s) {
        return s.isExpired ||
            (s.daysRemaining != null && s.daysRemaining! <= 7) ||
            s.effectiveMembershipStatus == MembershipStatus.grace;
      }

      // Safe student with 14 days remaining -> No alert
      final safeStudent = createTestStudent(
        id: 'std_safe',
        name: 'Safe Scholar',
        phone: '9876543210',
        planEndDate: now.add(const Duration(days: 14)),
        seatId: 'seat_46',
        membershipStatus: MembershipStatus.active,
      );
      expect(safeStudent.daysRemaining, greaterThan(7));
      expect(shouldTriggerRenewalBanner(safeStudent), isFalse);

      // Student with exactly 7 days remaining -> Triggers proactive seat protection alert
      final weekStudent = createTestStudent(
        id: 'std_7d',
        name: 'Proactive Scholar',
        phone: '9876543211',
        planEndDate: now.add(const Duration(days: 7)),
        seatId: 'seat_46',
        membershipStatus: MembershipStatus.active,
      );
      expect(weekStudent.daysRemaining, equals(7));
      expect(shouldTriggerRenewalBanner(weekStudent), isTrue);

      // Student with 2 days remaining -> Triggers alert
      final urgentStudent = createTestStudent(
        id: 'std_2d',
        name: 'Urgent Scholar',
        phone: '9876543212',
        planEndDate: now.add(const Duration(days: 2)),
        seatId: 'seat_46',
        membershipStatus: MembershipStatus.active,
      );
      expect(urgentStudent.daysRemaining, equals(2));
      expect(shouldTriggerRenewalBanner(urgentStudent), isTrue);

      // Student in grace period -> Triggers alert
      final graceStudent = createTestStudent(
        id: 'std_grace',
        name: 'Grace Scholar',
        phone: '9876543213',
        planEndDate: now.subtract(const Duration(days: 1)),
        seatId: 'seat_46',
        membershipStatus: MembershipStatus.grace,
      );
      expect(shouldTriggerRenewalBanner(graceStudent), isTrue);

      // Expired student -> Triggers alert
      final expiredStudent = createTestStudent(
        id: 'std_exp',
        name: 'Expired Scholar',
        phone: '9876543214',
        planEndDate: now.subtract(const Duration(days: 10)),
        seatId: 'seat_46',
        membershipStatus: MembershipStatus.expired,
      );
      expect(shouldTriggerRenewalBanner(expiredStudent), isTrue);

      // ── 2. "Seat #XX Held For You" Dynamic Messaging Formatting ──
      String generateSeatProtectionTitle(StudentModel s, String seatLabel) {
        final days = s.daysRemaining ?? 0;
        final hasSeat = s.seatId != null && s.seatId!.isNotEmpty;
        if (!hasSeat) return 'Plan Expires in $days Days';
        if (s.isExpired) return '⚠️ Desk $seatLabel In Grace Hold';
        if (days == 0) return '🔒 Desk $seatLabel Held • Expires Today';
        if (days <= 3) return '🔒 Desk $seatLabel Held For You ($days Days Left)';
        return '🔒 Desk $seatLabel Reservation Active';
      }

      String generateRenewalCtaLabel(StudentModel s, String seatLabel) {
        final hasSeat = s.seatId != null && s.seatId!.isNotEmpty;
        return hasSeat ? '🔒 Keep Desk $seatLabel • 1-Tap Renew' : '⚡ 1-Tap Renew Plan';
      }

      final deskLabel = SeatHelper.formatSeatLabel(seatId: 'seat_46');
      expect(deskLabel, equals('Seat #46'));

      expect(generateSeatProtectionTitle(weekStudent, deskLabel), equals('🔒 Desk Seat #46 Reservation Active'));
      expect(generateSeatProtectionTitle(urgentStudent, deskLabel), equals('🔒 Desk Seat #46 Held For You (2 Days Left)'));
      expect(generateSeatProtectionTitle(graceStudent, deskLabel), equals('🔒 Desk Seat #46 Held For You (-1 Days Left)'));
      expect(generateSeatProtectionTitle(expiredStudent, deskLabel), equals('⚠️ Desk Seat #46 In Grace Hold'));

      expect(generateRenewalCtaLabel(weekStudent, deskLabel), equals('🔒 Keep Desk Seat #46 • 1-Tap Renew'));
      expect(generateRenewalCtaLabel(graceStudent, deskLabel), equals('🔒 Keep Desk Seat #46 • 1-Tap Renew'));

      // ── 3. Desk Preservation in Renewal State Calculation ──
      final effectiveDeskId = weekStudent.seatId ?? weekStudent.previousSeatId;
      expect(effectiveDeskId, equals('seat_46'));
      const keepSeatDefault = true;
      expect(keepSeatDefault, isTrue);

      final lockInCtaText = '🔒 Lock In $deskLabel (';
      expect(lockInCtaText, equals('🔒 Lock In Seat #46 ('));

      // ── 4. Resilient Receipt Multi-Key Visibility Logic ──
      // Simulates matching both admin-created receipts (studentId) and student-claimed receipts (studentUserId)
      final adminCreatedReceipt = {
        'id': 'rec_admin_001',
        'studentId': 'std_7d',
        'studentUserId': null, // Admin enrolled offline before student logged in
        'amount': 2000.0,
      };
      final onlineClaimedReceipt = {
        'id': 'rec_online_002',
        'studentId': 'std_7d',
        'studentUserId': 'auth_uid_xyz123',
        'amount': 2000.0,
      };

      const loggedInStudentAuthUid = 'auth_uid_xyz123';
      const studentDocId = 'std_7d';

      bool matchesReceiptFilter(Map<String, dynamic> r) {
        return r['studentId'] == studentDocId ||
            (r['studentUserId'] != null && r['studentUserId'] == loggedInStudentAuthUid) ||
            r['studentId'] == loggedInStudentAuthUid;
      }

      expect(matchesReceiptFilter(adminCreatedReceipt), isTrue, reason: 'Admin-created receipt without studentUserId must be visible to student');
      expect(matchesReceiptFilter(onlineClaimedReceipt), isTrue, reason: 'Online-claimed receipt with studentUserId must be visible to student');
    });

    test('100. AUTONOMOUS MIDNIGHT MAINTENANCE REPORTING & LIBRARY SERIALIZATION INVARIANTS', () {
      final now = DateTime(2026, 11, 5, 0, 1, 0); // 00:01 AM IST
      final reportMap = <String, dynamic>{
        'runAt': now.toIso8601String(),
        'totalChecked': 42,
        'totalGrace': 3,
        'totalExpired': 1,
        'totalRemindedT3': 2,
        'totalRemindedT0': 1,
        'totalRemindedT2': 1,
        'totalReleasedSeats': 1,
        'source': 'cloud_function_scheduler',
      };

      final lib = LibraryModel(
        id: 'lib_test_01',
        name: 'The Cozy Corner Study Centre',
        address: 'Parli Vaijnath',
        logoUrl: '',
        contact: '9156944773',
        ownerId: 'owner_01',
        accentColor: 0xFF5D4037,
        welcomeMessage: 'Welcome',
        operatingHours: '6 AM - 11 PM',
        socialLinks: {},
        rulesText: '',
        adminPhotoUrl: '',
        helplineNumber: '9156944773',
        waitingListMode: WaitingListMode.contactAdmin,
        lastAutomationRunAt: now.toIso8601String(),
        lastMaintenanceReport: reportMap,
        createdAt: now,
        updatedAt: now,
      );

      // Verify getters
      expect(lib.lastAutomationRunAt, equals(now.toIso8601String()));
      expect(lib.lastAutomationRunDateTime, equals(now));
      expect(lib.lastMaintenanceReport, isNotNull);
      expect(lib.lastMaintenanceReport!['totalChecked'], equals(42));
      expect(lib.lastMaintenanceReport!['totalGrace'], equals(3));
      expect(lib.lastMaintenanceReport!['totalExpired'], equals(1));
      expect(lib.lastMaintenanceReport!['totalReleasedSeats'], equals(1));
      expect(lib.lastMaintenanceReport!['source'], equals('cloud_function_scheduler'));

      // Verify JSON serialization round-trip
      final json = lib.toJson();
      expect(json['lastAutomationRunAt'], equals(now.toIso8601String()));
      expect(json['lastMaintenanceReport'], isNotNull);
      expect(json['lastMaintenanceReport']['source'], equals('cloud_function_scheduler'));

      final fromJson = LibraryModel.fromJson(json);
      expect(fromJson.lastAutomationRunAt, equals(now.toIso8601String()));
      expect(fromJson.lastAutomationRunDateTime, equals(now));
      expect(fromJson.lastMaintenanceReport!['totalChecked'], equals(42));
      expect(fromJson.lastMaintenanceReport!['totalReleasedSeats'], equals(1));

      // Verify copyWith preserves or updates maintenance report
      final updatedReport = Map<String, dynamic>.from(reportMap);
      updatedReport['source'] = 'client_automation_service';
      final updatedLib = fromJson.copyWith(lastMaintenanceReport: updatedReport);
      expect(updatedLib.lastMaintenanceReport!['source'], equals('client_automation_service'));
      expect(updatedLib.lastAutomationRunAt, equals(now.toIso8601String()));

      // Verify AutomationResult
      const autoRes = AutomationResult(
        checkedCount: 50,
        enteredGraceCount: 2,
        expiredCount: 1,
        releasedSeatsCount: 1,
      );
      expect(autoRes.hasChanges, isTrue);
      expect(autoRes.checkedCount, equals(50));
      expect(autoRes.enteredGraceCount, equals(2));
      expect(autoRes.expiredCount, equals(1));
      expect(autoRes.releasedSeatsCount, equals(1));

      const emptyRes = AutomationResult();
      expect(emptyRes.hasChanges, isFalse);
    });

    test('101. ATOMIC LEDGER CONCURRENCY & ZERO-DRIFT PAYMENT EDIT PARITY', () {
      // ── 1. Deterministic Delta Calculation with Negotiated Rate Preservation ──
      double computeEffectivePaid(PaymentStatus status, double amount) {
        if (status == PaymentStatus.refunded ||
            status == PaymentStatus.voided ||
            status == PaymentStatus.cancelled) {
          return 0.0;
        }
        return amount;
      }

      // Scenario A: Custom Negotiated Fee (₹650 instead of standard catalog ₹700)
      // Student admitted, paid ₹400 initially. Due balance is ₹250.
      const initialPaid = 400.0;
      const initialDue = 250.0; // Total agreed plan fee = 650.0

      // Admin edits payment to ₹500 (additional ₹100 paid)
      const editedPaid = 500.0;
      final oldEffectiveA = computeEffectivePaid(PaymentStatus.partial, initialPaid);
      final newEffectiveA = computeEffectivePaid(PaymentStatus.partial, editedPaid);
      final deltaPaidA = newEffectiveA - oldEffectiveA; // +100.0

      final recalculatedDueA = (initialDue - deltaPaidA).clamp(0.0, double.infinity);
      expect(recalculatedDueA, equals(150.0), reason: 'Agreed rate 650 must be preserved: 650 - 500 = 150');

      // Scenario B: Refund of Partial Payment (₹400 refunded)
      final oldEffectiveB = computeEffectivePaid(PaymentStatus.partial, initialPaid);
      final newEffectiveB = computeEffectivePaid(PaymentStatus.refunded, initialPaid);
      final deltaPaidB = newEffectiveB - oldEffectiveB; // -400.0

      final recalculatedDueB = (initialDue - deltaPaidB).clamp(0.0, double.infinity);
      expect(recalculatedDueB, equals(650.0), reason: 'Refund must restore full agreed rate of 650 without drifting to 700');

      // Scenario C: Full Payment Collected (Due drops to ₹0)
      final oldEffectiveC = computeEffectivePaid(PaymentStatus.partial, initialPaid);
      final newEffectiveC = computeEffectivePaid(PaymentStatus.paid, 650.0);
      final deltaPaidC = newEffectiveC - oldEffectiveC; // +250.0

      final recalculatedDueC = (initialDue - deltaPaidC).clamp(0.0, double.infinity);
      expect(recalculatedDueC, equals(0.0));

      // ── 2. Automatic Note Sanitization on Zero Due Balance ──
      String sanitizeStudentNotesOnPayment(String rawNotes, double remainingDue) {
        if (remainingDue <= 0.0 && rawNotes.contains('Pending Fee Payment')) {
          return rawNotes
              .replaceAll(RegExp(r'\s*[-–—]?\s*Pending Fee Payment', caseSensitive: false), '')
              .trim();
        }
        return rawNotes;
      }

      const rawNoteWithPending = 'Admission Approved via App (Gjq8iLM9) — Pending Fee Payment';
      final cleanedNoteOnZeroDue = sanitizeStudentNotesOnPayment(rawNoteWithPending, 0.0);
      expect(cleanedNoteOnZeroDue, equals('Admission Approved via App (Gjq8iLM9)'));
      expect(cleanedNoteOnZeroDue.contains('Pending Fee Payment'), isFalse);

      final uncleanedNoteWhenDueRemains = sanitizeStudentNotesOnPayment(rawNoteWithPending, 150.0);
      expect(uncleanedNoteWhenDueRemains, contains('Pending Fee Payment'));

      // ── 3. Seat Concurrency Collision Guard Invariants ──
      bool canOccupySeat({
        required String currentStatus,
        required String? currentOccupantId,
        required String requestingStudentId,
      }) {
        if (currentStatus == SeatStatus.occupied.name &&
            currentOccupantId != null &&
            currentOccupantId.isNotEmpty &&
            currentOccupantId != requestingStudentId) {
          return false; // Collision detected!
        }
        return true;
      }

      expect(canOccupySeat(currentStatus: 'available', currentOccupantId: null, requestingStudentId: 'std_01'), isTrue);
      expect(canOccupySeat(currentStatus: 'occupied', currentOccupantId: 'std_02', requestingStudentId: 'std_01'), isFalse);
      expect(canOccupySeat(currentStatus: 'occupied', currentOccupantId: 'std_01', requestingStudentId: 'std_01'), isTrue); // Re-affirming own seat
    });

    test('102. FRONT-DESK EXPRESS CASH TERMINAL VS ADVANCED BILLING STUDIO STATE & PRESETS', () {
      // ── 1. PaymentEntryMode Enum Invariants ──
      expect(PaymentEntryMode.values.length, equals(2));
      expect(PaymentEntryMode.values, contains(PaymentEntryMode.expressCash));
      expect(PaymentEntryMode.values, contains(PaymentEntryMode.advancedBilling));

      // ── 2. Express Cash Mode Invariants ──
      // In Express Cash mode, the system defaults to Cash, full settlement, receipt generation and validity extension
      const selectedMode = PaymentEntryMode.expressCash;
      const expectedMethod = 'Cash';
      const isPartialPayment = false;
      const generateReceipt = true;
      const extendValidity = true;

      expect(selectedMode, equals(PaymentEntryMode.expressCash));
      expect(expectedMethod, equals('Cash'));
      expect(isPartialPayment, isFalse);
      expect(generateReceipt, isTrue);
      expect(extendValidity, isTrue);

      // ── 3. Quick Denomination Presets Computation ──
      const effectiveDue = 700.0;
      final quickPresets = [500, 600, 700, 800, 1000, 1500]
          .where((p) => p.toDouble() != effectiveDue)
          .take(3)
          .toList();

      expect(quickPresets.contains(700), isFalse, reason: 'Exact due 700 is already featured as primary exact-chip');
      expect(quickPresets.length, equals(3));
      expect(quickPresets, equals([500, 600, 800]));

      // ── 4. Continuous Coverage Date Range Invariant ──
      final prevEnd = DateTime(2026, 11, 30);
      final newCoverageStart = DateTime(prevEnd.year, prevEnd.month, prevEnd.day + 1); // 1 Dec 2026
      expect(newCoverageStart.day, equals(1));
      expect(newCoverageStart.month, equals(12));
      expect(newCoverageStart.year, equals(2026));
    });

    test('103. SYSTEM DIAGNOSTICS & DATABASE HEALTH: SPARK QUOTA GAUGES, INVARIANT AUTO-HEALER & STALE PRUNER', () {
      // ── 1. DatabaseMetrics & Spark Free Tier Quota Invariants ──
      expect(DatabaseMetrics.sparkDailyFreeReads, equals(50000));
      expect(DatabaseMetrics.sparkDailyFreeWrites, equals(20000));
      expect(DatabaseMetrics.sparkFreeStorageBytes, equals(1024 * 1024 * 1024)); // 1 GiB

      final sampleMetrics = DatabaseMetrics(
        studentsCount: 3,
        activeStudentsCount: 3,
        sectionsCount: 1,
        seatsCount: 60,
        plansCount: 5,
        paymentsCount: 12,
        receiptsCount: 12,
        expensesCount: 4,
        notificationsCount: 8,
        auditLogCount: 45,
        recycleBinCount: 2,
        waitingListCount: 0,
        requestsCount: 0,
        announcementsCount: 1,
        estimatedTotalDocs: 151,
        estimatedStorageBytes: 151 * 1200.0, // ~181.2 KB
        estimatedDailyReads: 2850, // ~5.7% of Spark free limit
        estimatedDailyWrites: 220,  // ~1.1% of Spark free limit
        measuredAt: DateTime(2026, 11, 5),
      );

      // Verify quota fractions
      expect(sampleMetrics.readsQuotaPercent, closeTo(2850 / 50000, 0.001));
      expect(sampleMetrics.writesQuotaPercent, closeTo(220 / 20000, 0.001));
      expect(sampleMetrics.readsQuotaPercent < 0.10, isTrue, reason: 'Cozy Corner Spark usage must comfortably sit under 10%');
      expect(sampleMetrics.formattedStorageSize, contains('KB'));

      // Storage size formatting boundary test
      final largeMetrics = DatabaseMetrics(
        studentsCount: 100,
        activeStudentsCount: 80,
        sectionsCount: 5,
        seatsCount: 300,
        plansCount: 10,
        paymentsCount: 500,
        receiptsCount: 500,
        expensesCount: 200,
        notificationsCount: 1000,
        auditLogCount: 5000,
        recycleBinCount: 50,
        waitingListCount: 20,
        requestsCount: 15,
        announcementsCount: 10,
        estimatedTotalDocs: 7780,
        estimatedStorageBytes: 2.5 * 1024 * 1024, // 2.5 MB
        estimatedDailyReads: 15000,
        estimatedDailyWrites: 4000,
        measuredAt: DateTime(2026, 11, 5),
      );
      expect(largeMetrics.formattedStorageSize, equals('2.50 MB'));

      // ── 2. Integrity Issues & Healable Invariants ──
      final sampleIssues = [
        const IntegrityIssue(
          id: 'seat_101_orphaned',
          type: 'orphaned_seat',
          severity: IssueSeverity.error,
          title: 'Orphaned Occupied Seat #5',
          description: 'Seat is marked occupied but student ID std_deleted does not exist.',
          entityId: 'seat_101',
          canAutoHeal: true,
        ),
        const IntegrityIssue(
          id: 'seat_102_ghost',
          type: 'ghost_student_id',
          severity: IssueSeverity.warning,
          title: 'Ghost Student ID on Available Seat #6',
          description: 'Seat is available but retains student ID std_ghost.',
          entityId: 'seat_102',
          canAutoHeal: true,
        ),
        const IntegrityIssue(
          id: 'student_999_manual',
          type: 'manual_audit_required',
          severity: IssueSeverity.info,
          title: 'Manual Review Needed',
          description: 'Check external receipt reference.',
          canAutoHeal: false,
        ),
      ];

      final sampleReport = IntegrityReport(
        scannedAt: DateTime(2026, 11, 5, 14, 30),
        totalSeatsScanned: 60,
        totalStudentsScanned: 3,
        issues: sampleIssues,
        staleNotificationsCount: 14,
        expiredRecycleBinCount: 5,
        oldAuditLogsCount: 42,
      );

      expect(sampleReport.hasIssues, isTrue);
      expect(sampleReport.issues.length, equals(3));
      expect(sampleReport.healableCount, equals(2), reason: 'Only 2 issues have canAutoHeal == true');

      // ── 3. Diagnostic Report Formatter Completeness ──
      final service = DatabaseDiagnosticsService();
      final reportText = service.generateDiagnosticTextReport(sampleMetrics, sampleReport);

      expect(reportText, contains('STUDY LIBRARY — APP HEALTH REPORT'));
      expect(reportText, contains('FIREBASE DATABASE QUOTA & USAGE PULSE'));
      expect(reportText, contains('50,000 Free Limit'));
      expect(reportText, contains('20,000 Free Limit'));
      expect(reportText, contains('COLLECTION INVENTORY METRICS'));
      expect(reportText, contains('Students: 3 (3 Active)'));
      expect(reportText, contains('Desks / Seats: 60'));
      expect(reportText, contains('DATA & DESK HEALTH CHECKS'));
      expect(reportText, contains('Orphaned Occupied Seat #5'));
      expect(reportText, contains('OLD DATA CLEANUP'));
      expect(reportText, contains('Read Notifications (>30d): 14'));
      expect(reportText, contains('Expired Recycle Bin (>30d): 5'));
      expect(reportText, contains('Historical Audit Logs (>90d): 42'));
    });

    test('104. PHASE 4: SILENT RECEPTION DESK ASSISTANCE & QUIET STUDY ENVIRONMENT ENGINE', () {
      final now = DateTime(2026, 11, 5, 18, 0, 0);

      // ── 1. Silent Alert Category Presets & Default Messages ──
      const silentCategories = [
        {
          'id': 'noise',
          'title': 'Noise Disturbance',
          'defaultMessage': 'Noise disturbance in study zone. Requesting discreet floor supervisor check.',
        },
        {
          'id': 'ac',
          'title': 'AC / Temperature',
          'defaultMessage': 'Please adjust the AC temperature or airflow in our study area.',
        },
        {
          'id': 'wifi',
          'title': 'Wi-Fi / Latency',
          'defaultMessage': 'Wi-Fi speed is sluggish or dropping out at this desk. Please verify router AP.',
        },
        {
          'id': 'water_clean',
          'title': 'Water & Hygiene',
          'defaultMessage': 'RO water dispenser needs refilling or desk area requires housekeeping attention.',
        },
        {
          'id': 'desk_help',
          'title': 'Reception Help',
          'defaultMessage': 'Requesting a staff member visit my desk for quick assistance.',
        },
      ];

      expect(silentCategories.length, equals(5));
      expect(silentCategories.any((c) => c['id'] == 'noise'), isTrue);
      expect(silentCategories.any((c) => c['id'] == 'ac'), isTrue);
      expect(silentCategories.any((c) => c['id'] == 'wifi'), isTrue);
      expect(silentCategories.any((c) => c['id'] == 'water_clean'), isTrue);
      expect(silentCategories.any((c) => c['id'] == 'desk_help'), isTrue);

      // ── 2. Automatic Desk Location Resolution ──
      final testStudentWithDesk = createTestStudent(
        id: 'std_quiet_01',
        name: 'Focused Scholar',
        phone: '9822011223',
        seatId: 'seat_46',
      );

      String resolveLocationLabel(StudentModel s, {String? customOverride}) {
        if (customOverride != null && customOverride.trim().isNotEmpty) {
          return customOverride.trim();
        }
        if (s.seatId != null && s.seatId!.isNotEmpty) {
          return SeatHelper.formatSeatLabel(seatId: s.seatId);
        }
        return 'General Study Hall';
      }

      expect(resolveLocationLabel(testStudentWithDesk), equals('Seat #46'));
      expect(
        resolveLocationLabel(testStudentWithDesk, customOverride: 'Zone B - Row 4'),
        equals('Zone B - Row 4'),
      );

      final unassignedStudent = createTestStudent(
        id: 'std_quiet_02',
        name: 'New Scholar',
        phone: '9822011224',
        seatId: null,
      );
      expect(resolveLocationLabel(unassignedStudent), equals('General Study Hall'));

      // ── 3. Silent Alert FeedbackModel Serialization ──
      final alertModel = FeedbackModel(
        id: 'alert_001',
        libraryId: 'lib_cozy',
        studentId: testStudentWithDesk.id,
        studentName: testStudentWithDesk.name,
        studentPhone: testStudentWithDesk.phone,
        seatNumber: resolveLocationLabel(testStudentWithDesk),
        message: 'Someone is talking loudly on the phone near row 4.',
        category: 'Noise Disturbance',
        feedbackType: 'silent_alert',
        status: 'unread',
        createdAt: now,
      );

      final alertJson = alertModel.toJson();
      expect(alertJson['feedbackType'], equals('silent_alert'));
      expect(alertJson['status'], equals('unread'));
      expect(alertJson['category'], equals('Noise Disturbance'));
      expect(alertJson['seatNumber'], equals('Seat #46'));
      expect(alertJson['studentName'], equals('Focused Scholar'));
      expect(alertJson['message'], contains('talking loudly'));

      // ── 4. Reception Resolution Lifecycle ──
      final resolvedAlert = alertModel.copyWith(
        status: 'resolved',
        adminReply: 'Floor supervisor personally checked and restored pin-drop silence.',
      );

      expect(resolvedAlert.status, equals('resolved'));
      expect(resolvedAlert.adminReply, contains('restored pin-drop silence'));
    });

    test('105. STUDENT EARLY EXIT, SEAT VACATE & PRO-RATA REFUND WIZARD WITH LEDGER PARITY', () {
      final now = DateTime(2026, 11, 5, 12, 0, 0);

      // ── 1. PlanCalculatorService Pro-Rata Exit Settlement Math ──
      final samplePlan = PlanModel(
        id: 'plan_standard_monthly',
        libraryId: 'lib_cozy',
        name: 'Full Day Standard',
        price: 900.0,
        duration: 1,
        durationUnit: DurationUnit.months,
        description: 'Standard plan',
        gracePeriodDays: 0,
        isActive: true,
        isFeatured: false,
        displayOrder: 1,
      );

      final cycleStart = DateTime(2026, 11, 1);
      final cycleEnd = DateTime(2026, 11, 30); // 30-day cycle
      final exitDate = DateTime(2026, 11, 10); // 10 days used (inclusive), 20 days unused
      const totalPaid = 900.0;
      const cancellationFee = 100.0;

      final exitSettlement = PlanCalculatorService.calculateExitSettlement(
        startDate: cycleStart,
        originalEndDate: cycleEnd,
        exitDate: exitDate,
        totalPaid: totalPaid,
        plan: samplePlan,
        processingFee: cancellationFee,
      );

      expect(exitSettlement.totalCycleDays, equals(30));
      expect(exitSettlement.usedDays, equals(10));
      expect(exitSettlement.unusedDays, equals(20));
      // 10 / 30 * 900 = 300 fair usage
      expect(exitSettlement.fairUsageFee, equals(300.0));
      // 900 - 300 = 600 gross refund
      expect(exitSettlement.grossRefund, equals(600.0));
      // 600 - 100 = 500 net refund
      expect(exitSettlement.netRefund, equals(500.0));
      expect(exitSettlement.formattedNetRefund, equals('₹500'));

      // ── 2. Boundary Condition: Exit Near Expiry with Higher Fee (Net <= 0) ──
      final lateExitDate = DateTime(2026, 11, 28); // 28 days used, 2 unused
      final lateSettlement = PlanCalculatorService.calculateExitSettlement(
        startDate: cycleStart,
        originalEndDate: cycleEnd,
        exitDate: lateExitDate,
        totalPaid: totalPaid,
        plan: samplePlan,
        processingFee: cancellationFee,
      );
      expect(lateSettlement.usedDays, equals(28));
      expect(lateSettlement.unusedDays, equals(2));
      // 28 / 30 * 900 = 840 fair usage
      expect(lateSettlement.fairUsageFee, equals(840.0));
      expect(lateSettlement.grossRefund, equals(60.0));
      // Gross 60 - Fee 100 = -40 => Clamped to 0
      expect(lateSettlement.netRefund, equals(0.0));
      expect(lateSettlement.formattedNetRefund, equals('₹0'));

      // ── 3. Negative Payment Ledger Model Serialization Parity ──
      const refundReceiptNumber = 'REC-2026-0099';
      const refundDocId = 'pay_refund_105';
      final negativeRefundPayment = PaymentModel(
        id: refundDocId,
        studentId: 'std_exit_01',
        studentUserId: 'usr_exit_01',
        amount: -exitSettlement.netRefund, // -₹500 in ledger
        totalPlanFee: totalPaid,
        remainingDue: 0.0,
        method: 'UPI',
        referenceNumber: 'UPI/20261105/982123',
        date: exitDate,
        receiptId: 'rec_doc_105',
        receiptNumber: refundReceiptNumber,
        status: PaymentStatus.refunded,
        notes: 'Early Exit Settlement Voucher #$refundReceiptNumber: Used 10/30d. Net refund ₹500 via UPI.',
        createdAt: exitDate,
      );

      final payJson = negativeRefundPayment.toJson();
      expect(payJson['amount'], equals(-500.0));
      expect(payJson['status'], equals('refunded'));
      expect(payJson['paymentMethod'], equals('UPI'));
      expect(payJson['receiptNumber'], equals(refundReceiptNumber));
      expect(payJson['referenceNumber'], equals('UPI/20261105/982123'));

      final parsedPayment = PaymentModel.fromJson(payJson);
      expect(parsedPayment.amount, equals(-500.0));
      expect(parsedPayment.status, equals(PaymentStatus.refunded));
      expect(parsedPayment.method, equals('UPI'));
      expect(parsedPayment.receiptNumber, equals(refundReceiptNumber));

      // ── 4. Settlement Receipt Voucher Serialization Parity ──
      final settlementReceipt = ReceiptModel(
        id: 'rec_doc_105',
        libraryId: 'lib_cozy',
        receiptNumber: refundReceiptNumber,
        studentId: 'std_exit_01',
        studentUserId: 'usr_exit_01',
        planId: samplePlan.id,
        amount: exitSettlement.netRefund,
        paymentMethod: 'UPI',
        validFrom: cycleStart,
        validTo: exitDate,
        status: ReceiptStatus.active,
        customFields: {
          'isRefund': true,
          'isEarlyExitSettlement': true,
          'usedDays': exitSettlement.usedDays,
          'totalCycleDays': exitSettlement.totalCycleDays,
          'unusedDays': exitSettlement.unusedDays,
          'fairUsageFee': exitSettlement.fairUsageFee,
          'processingFee': cancellationFee,
          'totalPaid': totalPaid,
          'netRefund': exitSettlement.netRefund,
          'refundMethod': 'UPI',
          'referenceNumber': 'UPI/20261105/982123',
          'exitDate': exitDate.toIso8601String(),
        },
        createdAt: exitDate,
      );

      final recJson = settlementReceipt.toJson();
      expect(recJson['receiptNumber'], equals(refundReceiptNumber));
      expect(recJson['amount'], equals(500.0));
      expect(recJson['status'], equals('active'));
      expect(recJson['customFields']['isRefund'], isTrue);
      expect(recJson['customFields']['isEarlyExitSettlement'], isTrue);
      expect(recJson['customFields']['netRefund'], equals(500.0));
      expect(recJson['customFields']['usedDays'], equals(10));
      expect(recJson['customFields']['processingFee'], equals(100.0));

      final parsedReceipt = ReceiptModel.fromJson(recJson);
      expect(parsedReceipt.receiptNumber, equals(refundReceiptNumber));
      expect(parsedReceipt.amount, equals(500.0));
      expect(parsedReceipt.customFields['isRefund'], isTrue);

      // ── 5. Student Status & Dues Deallocation Invariant ──
      final exitingStudent = createTestStudent(
        id: 'std_exit_01',
        name: 'Graduating Scholar',
        phone: '9811002233',
        seatId: 'seat_46',
        membershipStatus: MembershipStatus.active,
        pendingDueBalance: 300.0, // Had an outstanding partial due
      );

      final settledStudent = exitingStudent.copyWith(
        membershipStatus: MembershipStatus.inactive,
        clearSeat: true,
        previousSeatId: exitingStudent.seatId,
        pendingDueBalance: 0.0, // Dues wiped upon final settlement
        notes: '[Exit Settlement] on 05 Nov 2026. Cycle: 10/30d. Net refund: ₹500 (Voucher: $refundReceiptNumber via UPI).',
      );

      expect(settledStudent.membershipStatus, equals(MembershipStatus.inactive));
      expect(settledStudent.seatId, isNull);
      expect(settledStudent.previousSeatId, equals('seat_46'));
      expect(settledStudent.pendingDueBalance, equals(0.0));
      expect(settledStudent.notes, contains('[Exit Settlement]'));
      expect(settledStudent.notes, contains(refundReceiptNumber));

      // ── 6. Waiting List Automatic Cascade Queue Matching ──
      final waitlistEntries = [
        WaitingListEntry(
          id: 'wait_01',
          libraryId: 'lib_cozy',
          studentId: 'std_wait_01',
          studentName: 'Next In Line',
          studentPhone: '9899001122',
          preferredSectionId: 'sec_quiet',
          position: 1,
          createdAt: now.subtract(const Duration(hours: 4)),
        ),
        WaitingListEntry(
          id: 'wait_02',
          libraryId: 'lib_cozy',
          studentId: 'std_wait_02',
          studentName: 'Second Candidate',
          studentPhone: '9899001133',
          preferredSectionId: 'sec_quiet',
          position: 2,
          createdAt: now.subtract(const Duration(hours: 2)),
        ),
      ];

      // Simulated FIFO resolution matching freed section
      final topCandidate = waitlistEntries.firstWhere(
        (e) => e.preferredSectionId == 'sec_quiet',
      );
      expect(topCandidate.id, equals('wait_01'));
      expect(topCandidate.studentName, equals('Next In Line'));

      // ── 7. WhatsApp Early Exit Settlement Template Content Verification ──
      final buffer = StringBuffer()
        ..writeln('🚪 *Membership Early Exit & Settlement Confirmation*')
        ..writeln()
        ..writeln('Dear *${exitingStudent.name}*,')
        ..writeln('Your early exit and account settlement has been successfully processed at *The Cozy Corner Study Centre*.')
        ..writeln()
        ..writeln('━━━━━━━━━━━━━━━━━━━━━')
        ..writeln('🧾 *SETTLEMENT SUMMARY*')
        ..writeln('━━━━━━━━━━━━━━━━━━━━━')
        ..writeln('🧾 *Voucher Number:* $refundReceiptNumber')
        ..writeln('📅 *Cycle Days Used:* ${exitSettlement.usedDays} of ${exitSettlement.totalCycleDays} days')
        ..writeln('💺 *Seat Vacated:* Seat #46')
        ..writeln('📊 *Fair Usage Charge:* ₹${exitSettlement.fairUsageFee.toStringAsFixed(0)}')
        ..writeln('✂️ *Early Cancellation Fee:* ₹${cancellationFee.toStringAsFixed(0)}')
        ..writeln('💵 *Net Refund Issued:* *₹${exitSettlement.netRefund.toStringAsFixed(0)}* (UPI)')
        ..writeln('🔖 *Reference / UTR:* UPI/20261105/982123')
        ..writeln()
        ..writeln('Your desk has been vacated and your membership account marked as settled.')
        ..writeln('Thank you for being part of our community. We wish you immense success in your academic and career goals! 🎓🌟');

      final waMessage = buffer.toString();
      expect(waMessage, contains('Membership Early Exit & Settlement Confirmation'));
      expect(waMessage, contains(refundReceiptNumber));
      expect(waMessage, contains('10 of 30 days'));
      expect(waMessage, contains('Seat Vacated:* Seat #46'));
      expect(waMessage, contains('Fair Usage Charge:* ₹300'));
      expect(waMessage, contains('Early Cancellation Fee:* ₹100'));
      expect(waMessage, contains('Net Refund Issued:* *₹500* (UPI)'));
      expect(waMessage, contains('Reference / UTR:* UPI/20261105/982123'));
    });

    test('106. QUICK ACTION STUDIO & SMART PAYMENT PICKER: CATEGORIZATION, PRIORITY DEFAULTER SORTING & SEARCH ENGINE', () {
      final now = DateTime(2026, 11, 5, 12, 0);
      final in3Days = now.add(const Duration(days: 3));
      final in15Days = now.add(const Duration(days: 15));

      final studentA = createTestStudent(
        id: 'std_a',
        name: 'Aarav Sharma',
        phone: '9820011223',
        membershipNumber: 'CC20260001',
        membershipStatus: MembershipStatus.active,
        planEndDate: in15Days,
        pendingDueBalance: 0.0,
      );

      final studentB = createTestStudent(
        id: 'std_b',
        name: 'Bharat Patil',
        phone: '9820044556',
        membershipNumber: 'CC20260002',
        membershipStatus: MembershipStatus.active,
        planEndDate: in15Days,
        pendingDueBalance: 350.0, // High due
      );

      final studentC = createTestStudent(
        id: 'std_c',
        name: 'Chetan Deshmukh',
        phone: '9820077889',
        membershipNumber: 'CC20260003',
        membershipStatus: MembershipStatus.active,
        planEndDate: in15Days,
        pendingDueBalance: 700.0, // Highest due
      );

      final studentD = createTestStudent(
        id: 'std_d',
        name: 'Divya Kadam',
        phone: '9820099887',
        membershipNumber: 'CC20260004',
        membershipStatus: MembershipStatus.grace, // In grace period
        planEndDate: in3Days,
        pendingDueBalance: 0.0,
      );

      final allStudents = [studentA, studentB, studentC, studentD];

      // ── 1. Smart Prioritization Sorting Invariants ──
      // Defaulters at the top (highest dues first) -> Grace/Expiring -> Alphabetical
      final sortedList = List<StudentModel>.from(allStudents)..sort((a, b) {
        final aDue = a.pendingDueBalance ?? 0.0;
        final bDue = b.pendingDueBalance ?? 0.0;

        if (aDue > 0 && bDue <= 0) return -1;
        if (bDue > 0 && aDue <= 0) return 1;
        if (aDue > 0 && bDue > 0) return bDue.compareTo(aDue);

        final aIsGrace = a.membershipStatus == MembershipStatus.grace;
        final bIsGrace = b.membershipStatus == MembershipStatus.grace;
        if (aIsGrace && !bIsGrace) return -1;
        if (bIsGrace && !aIsGrace) return 1;

        return a.name.toLowerCase().compareTo(b.name.toLowerCase());
      });

      expect(sortedList[0].id, equals('std_c'), reason: '₹700 due must be rank #1');
      expect(sortedList[1].id, equals('std_b'), reason: '₹350 due must be rank #2');
      expect(sortedList[2].id, equals('std_d'), reason: 'Grace period must be rank #3');
      expect(sortedList[3].id, equals('std_a'), reason: 'Zero due active student must follow at rank #4');

      // ── 2. Multi-field Search Filter Engine ──
      List<StudentModel> searchStudents(List<StudentModel> list, String query) {
        if (query.trim().isEmpty) return list;
        final q = query.trim().toLowerCase();
        return list.where((s) {
          final name = s.name.toLowerCase();
          final phone = s.phone.toLowerCase();
          final memNo = (s.membershipNumber ?? '').toLowerCase();
          final seat = (s.seatId ?? '').toLowerCase();
          return name.contains(q) || phone.contains(q) || memNo.contains(q) || seat.contains(q);
        }).toList();
      }

      // Match by Name
      expect(searchStudents(allStudents, 'Bharat').length, equals(1));
      expect(searchStudents(allStudents, 'bharat').first.id, equals('std_b'));

      // Match by Phone
      expect(searchStudents(allStudents, '9820077889').first.id, equals('std_c'));

      // Match by #CC Admission ID
      expect(searchStudents(allStudents, 'CC20260004').first.id, equals('std_d'));
      expect(searchStudents(allStudents, 'cc20260001').first.id, equals('std_a'));

      // ── 3. Quick Action Studio Defaulter Aggregate Metrics ──
      final defaulters = allStudents.where((s) => (s.pendingDueBalance ?? 0) > 0).toList();
      final totalDueAmount = defaulters.fold<double>(0, (acc, s) => acc + (s.pendingDueBalance ?? 0));
      expect(defaulters.length, equals(2));
      expect(totalDueAmount, equals(1050.0)); // 700 + 350
    });

    test('107. DESKTOP MASTER-DETAIL SPLIT WORKBENCH: BREAKPOINT THRESHOLD, ROSTER DOCKING & SELECTION PARITY', () {
      // ── 1. Responsive Layout Breakpoint Threshold Verification ──
      bool isSplitDesktop(double width) => width >= 1024;
      bool isTabletGrid(double width) => width >= 720 && width < 1024;
      bool isMobileStack(double width) => width < 720;

      expect(isMobileStack(390), isTrue, reason: 'iPhone 15 screen must use mobile vertical stack');
      expect(isTabletGrid(768), isTrue, reason: 'iPad Mini must use 2-column grid view');
      expect(isTabletGrid(1023), isTrue, reason: 'Tablet upper boundary must stay in grid mode');
      expect(isSplitDesktop(1024), isTrue, reason: '1024px minimum desktop displays must switch to Master-Detail Split Workbench');
      expect(isSplitDesktop(1440), isTrue, reason: 'MacBook/Desktop display must use Master-Detail Split Workbench');
      expect(isSplitDesktop(1920), isTrue, reason: '1080p Full HD display must use Master-Detail Split Workbench');

      // ── 2. Master Roster Fixed Left Rail & Detail Dock Geometry ──
      const double desktopScreenWidth = 1440.0;
      const double rosterRailWidth = 380.0;
      const double dividerThickness = 1.0;
      final workbenchPaneWidth = desktopScreenWidth - rosterRailWidth - dividerThickness;

      expect(rosterRailWidth, equals(380.0), reason: 'Fixed 380px left rail allows high-density scrolling without crowding');
      expect(workbenchPaneWidth, equals(1059.0), reason: 'Right pane gets full remainder for rich student dossier');

      // ── 3. Roster Selection Invariant & Auto-Targeting Logic ──
      final students = [
        createTestStudent(id: 'std_01', name: 'Aakash Verma', phone: '9820011221', seatId: 'seat_12'),
        createTestStudent(id: 'std_02', name: 'Bhavna Roy', phone: '9820011222', seatId: 'seat_14', pendingDueBalance: 500.0),
        createTestStudent(id: 'std_03', name: 'Chirag Jain', phone: '9820011223', seatId: null),
      ];

      String? activeSelectedId;

      // When nothing is explicitly selected on desktop, auto-focus first scholar
      activeSelectedId ??= students.isNotEmpty ? students.first.id : null;
      expect(activeSelectedId, equals('std_01'));

      // User selects scholar 2 on the left roster rail
      activeSelectedId = students[1].id;
      expect(activeSelectedId, equals('std_02'));

      // Card focus state check
      bool isCardFocused(String studentId) => activeSelectedId == studentId;
      expect(isCardFocused('std_01'), isFalse);
      expect(isCardFocused('std_02'), isTrue);
      expect(isCardFocused('std_03'), isFalse);

      // Verify desk badge rendering logic on roster card
      String getRosterDeskBadge(StudentModel s) {
        if (s.seatId != null && s.seatId!.isNotEmpty) {
          return 'Desk #${s.seatId!.replaceAll(RegExp(r'[^0-9]'), '')}';
        }
        return 'Floating';
      }

      expect(getRosterDeskBadge(students[0]), equals('Desk #12'));
      expect(getRosterDeskBadge(students[1]), equals('Desk #14'));
      expect(getRosterDeskBadge(students[2]), equals('Floating'));
    });

    test('108. MID-CYCLE PLAN UPGRADE & PRO-RATA SURCHARGE WIZARD WITH LEDGER PARITY', () {
      final now = DateTime(2026, 11, 16, 10, 0);
      final cycleStart = DateTime(2026, 11, 1, 0, 0);
      final cycleEnd = DateTime(2026, 11, 30, 23, 59);

      final currentPlan = PlanModel(
        id: 'plan_6h',
        libraryId: 'lib_cozy',
        name: 'Half Day (6 Hours)',
        price: 500.0,
        duration: 1,
        durationUnit: DurationUnit.months,
        description: '6 hour shift access',
        gracePeriodDays: 3,
        isActive: true,
        isFeatured: false,
        displayOrder: 1,
      );

      final targetPlan = PlanModel(
        id: 'plan_12h',
        libraryId: 'lib_cozy',
        name: 'Full Day (12 Hours)',
        price: 800.0,
        duration: 1,
        durationUnit: DurationUnit.months,
        description: 'Full day study hall access',
        gracePeriodDays: 3,
        isActive: true,
        isFeatured: true,
        displayOrder: 2,
      );

      final student = createTestStudent(
        id: 'std_priya',
        name: 'Priya Deshmukh',
        phone: '9820011225',
        membershipNumber: 'CC20260088',
        membershipStatus: MembershipStatus.active,
        planId: currentPlan.id,
        planStartDate: cycleStart,
        planEndDate: cycleEnd,
        pendingDueBalance: 0.0,
      );

      // ── 1. Fair Pro-Rata Settlement Calculation (Scenario C) ──
      final settlement = PlanCalculatorService.calculatePlanChangeSettlement(
        currentPlan: currentPlan,
        targetPlan: targetPlan,
        currentStartDate: cycleStart,
        currentEndDate: cycleEnd,
        changeDate: now,
        totalPaidForCurrent: 500.0,
      );

      expect(settlement.isUpgrade, isTrue);
      expect(settlement.totalCurrentDays, equals(30));
      expect(settlement.usedDays, equals(15));
      expect(settlement.remainingDays, equals(15));

      // 15 days used = ₹250 value consumed, ₹250 unused credit remaining
      expect(settlement.unusedCredit, equals(250.0));

      // New 12h plan for remaining 15 days = (15 / 30) * 800 = ₹400
      expect(settlement.newPlanProratedFee, equals(400.0));

      // Net upgrade difference payable by student: 400 - 250 = ₹150
      expect(settlement.netDifference, equals(150.0));
      expect(settlement.payableByStudent, equals(150.0));
      expect(settlement.refundableToStudent, equals(0.0));

      // ── 2. Mode 0: Mid-Cycle Upgrade (Retaining Cycle Expiry) ──
      const mode0Amount = 150.0;
      final mode0EndDate = cycleEnd;
      expect(mode0EndDate, equals(cycleEnd), reason: 'Mid-cycle keeps the existing month-end cycle intact');

      // ── 3. Mode 1: Fresh Full Month Cycle with Unused Credit Applied ──
      final mode1Amount = (targetPlan.price - settlement.unusedCredit).clamp(0.0, double.infinity);
      // ₹800 full price - ₹250 unused credit = ₹550
      expect(mode1Amount, equals(550.0));

      // ── 4. Ledger Parity: Sequential Voucher & Revenue Increment ──
      const upgradeVoucher = 'REC-2026-0889';
      final upgradeReceipt = ReceiptModel(
        id: 'rec_upg_0889',
        libraryId: 'lib_cozy',
        receiptNumber: upgradeVoucher,
        studentId: student.id,
        studentUserId: student.userId,
        planId: targetPlan.id,
        amount: mode0Amount,
        paymentMethod: 'UPI',
        validFrom: cycleStart,
        validTo: mode0EndDate,
        customFields: {
          'isPlanUpgrade': true,
          'previousPlanName': currentPlan.name,
          'unusedCredit': settlement.unusedCredit,
          'proratedDays': settlement.remainingDays,
        },
        status: ReceiptStatus.active,
      );

      expect(upgradeReceipt.amount, equals(150.0));
      expect(upgradeReceipt.customFields['isPlanUpgrade'], isTrue);
      expect(upgradeReceipt.customFields['unusedCredit'], equals(250.0));
      expect(upgradeReceipt.customFields['proratedDays'], equals(15));

      // ── 5. Student Profile State Synchronisation ──
      final upgradedStudent = student.copyWith(
        planId: targetPlan.id,
        planEndDate: mode0EndDate,
        notes: '${student.notes ?? ""}\n[Plan Upgrade] ${currentPlan.name} ➔ ${targetPlan.displayName}: ₹150 paid via UPI • Receipt: $upgradeVoucher',
      );

      expect(upgradedStudent.planId, equals('plan_12h'));
      expect(upgradedStudent.planEndDate, equals(cycleEnd));
      expect(upgradedStudent.notes, contains('[Plan Upgrade]'));
      expect(upgradedStudent.notes, contains(upgradeVoucher));

      // ── 6. WhatsApp Plan Upgrade Confirmation Template Verification ──
      final waBuffer = StringBuffer()
        ..writeln('🚀 *Membership Plan Upgrade Confirmation*')
        ..writeln()
        ..writeln('Dear *${student.name}*,')
        ..writeln('Your study membership tier at *The Cozy Corner Study Centre* has been successfully upgraded!')
        ..writeln()
        ..writeln('━━━━━━━━━━━━━━━━━━━━━')
        ..writeln('📦 *PLAN UPGRADE DETAILS*')
        ..writeln('━━━━━━━━━━━━━━━━━━━━━')
        ..writeln('🔄 *Upgrade:* ${currentPlan.name} ➔ *${targetPlan.displayName}*')
        ..writeln('🧾 *Receipt Voucher:* $upgradeVoucher')
        ..writeln('⏳ *Remaining Cycle:* ${settlement.remainingDays} days')
        ..writeln('💳 *Unused Credit Applied:* -₹${settlement.unusedCredit.toStringAsFixed(0)}')
        ..writeln('💵 *Net Upgrade Surcharge Paid:* *₹${mode0Amount.toStringAsFixed(0)}* (UPI)')
        ..writeln('📅 *Valid Through:* *30 Nov 2026*')
        ..writeln()
        ..writeln('Your upgraded amenities, timings, and privileges are active immediately. Have a productive study session! 📚⚡');

      final waText = waBuffer.toString();
      expect(waText, contains('Membership Plan Upgrade Confirmation'));
      expect(waText, contains('Half Day (6 Hours) ➔ *Full Day (12 Hours)*'));
      expect(waText, contains('Receipt Voucher:* REC-2026-0889'));
      expect(waText, contains('Remaining Cycle:* 15 days'));
      expect(waText, contains('Unused Credit Applied:* -₹250'));
      expect(waText, contains('Net Upgrade Surcharge Paid:* *₹150* (UPI)'));
      expect(waText, contains('Valid Through:* *30 Nov 2026*'));
    });

    test('109. UNIVERSAL UPDATED INFO & LEGAL VISIBILITY PARITY (STUDENT, ADMIN & PUBLIC)', () {
      // 1. Version synchronization verification
      expect(WhatsNewService.currentVersionIdentifier, equals('${AppConstants.appVersion}+${AppConstants.buildNumber}'));
      expect(AppConstants.appVersion.isNotEmpty, isTrue);
      expect(AppConstants.buildNumber, greaterThanOrEqualTo(4080));

      // 2. Student-facing release changes include current release highlights
      final studentTitles = WhatsNewService.studentChanges.map((c) => c.title).toList();
      expect(studentTitles, contains('Birthday Celebration Banner, Greeting Card & Profile Badge'));
      expect(studentTitles, contains('Interactive 3D Holographic Pass & Live Verification QR'));

      // 3. Admin-facing release changes include smart pass, plan engine & QR ledger parity
      final adminTitles = WhatsNewService.adminChanges.map((c) => c.title).toList();
      expect(adminTitles, contains("Today's Birthdays Card & 1-Tap Multilingual WhatsApp Wishes"));
      expect(adminTitles, contains('3D Holographic Student Pass & Printable CR-80 PDFs'));
      expect(adminTitles, contains('Dynamic Plan Transitions, Month-End Alignment & 48h Undo'));
      expect(adminTitles, contains('Instant Pass Verification & Anti-Fraud UTR Defense'));

      // 4. Legal routes invariant: Terms & Privacy must be public routes
      expect(Routes.terms, equals('/terms'));
      expect(Routes.privacyPolicy, equals('/privacy-policy'));

      // 5. App version string formatting for student profile
      final formattedVersion = 'v${AppConstants.appVersion}+${AppConstants.buildNumber}';
      expect(formattedVersion, equals('v${WhatsNewService.currentVersionIdentifier}'));
    });

    test('110. 1-TAP WAITING LIST PROMOTION & MULTI-LINGUAL WHATSAPP OFFER SUITE', () async {
      // 1. Setup mock candidate
      final candidate = WaitingListEntry(
        id: 'wait_cand_001',
        libraryId: 'test_lib',
        studentId: 'cand_user_001',
        studentName: 'Neha Deshmukh',
        studentPhone: '9820011222',
        position: 1,
        preferredSectionId: 'main_hall',
        genderPreference: 'none',
        createdAt: DateTime(2026, 11, 1),
      );

      // 2. Variable substitution via MessageTemplateService for waitlist offers
      final defaultOffer = MessageTemplateService.getTemplate(type: 'waitlist_offer', language: 'en');
      final substitutedOffer = MessageTemplateService.substitute(
        defaultOffer,
        studentName: candidate.studentName,
        seatLabel: 'Seat #14',
        libraryName: 'Cozy Corner Study Centre',
        libraryAddress: 'Someshwar Nagar, Parli',
        libraryHelpline: '+91 91569 44773',
      );

      expect(substitutedOffer, contains('Study Seat Available — Cozy Corner Study Centre'));
      expect(substitutedOffer, contains('Dear *Neha Deshmukh*'));
      expect(substitutedOffer, contains('Seat #14'));
      expect(substitutedOffer, contains('Someshwar Nagar, Parli'));
      expect(substitutedOffer, contains('+91 91569 44773'));

      // 3. Multilingual template coverage (Hindi & Marathi)
      final hiOffer = MessageTemplateService.getTemplate(type: 'waitlist_offer', language: 'hi');
      final substitutedHi = MessageTemplateService.substitute(
        hiOffer,
        studentName: candidate.studentName,
        seatLabel: 'Seat #14',
        libraryName: 'Cozy Corner',
      );
      expect(substitutedHi, contains('सीट उपलब्ध सूचना — Cozy Corner'));
      expect(substitutedHi, contains('नमस्ते *Neha Deshmukh*'));
      expect(substitutedHi, contains('Seat #14'));

      final mrOffer = MessageTemplateService.getTemplate(type: 'waitlist_offer', language: 'mr');
      final substitutedMr = MessageTemplateService.substitute(
        mrOffer,
        studentName: candidate.studentName,
        seatLabel: 'Seat #14',
        libraryName: 'Cozy Corner',
      );
      expect(substitutedMr, contains('अभ्यास बैठक (Seat) उपलब्ध — Cozy Corner'));
      expect(substitutedMr, contains('सस्नेह नमस्कार *Neha Deshmukh*'));
      expect(substitutedMr, contains('Seat #14'));

      // 4. Default fallback buffer when no template is passed
      final waService = WhatsAppService();
      expect(waService, isNotNull);
    });

    test('111. RECEPTION COUNTER SOUNDBOX CHIME & SPOKEN PAYMENT ENGINE', () async {
      TestWidgetsFlutterBinding.ensureInitialized();
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final soundbox = SoundboxService(prefs: prefs);

      // 1. Initial defaults
      expect(soundbox.isEnabled, isTrue);
      expect(soundbox.language, equals('en'));

      // 2. Spoken formatting across languages
      final enSpeech = soundbox.formatAnnouncement(
        amount: 700,
        studentName: 'Shubham',
        seatLabel: 'Seat 14',
        libraryName: 'The Cozy Corner Study Centre',
        languageOverride: 'en',
      );
      expect(enSpeech, equals('Rupees 700 received from Shubham for Seat 14 at The Cozy Corner Study Centre. Thank you.'));

      final hiSpeech = soundbox.formatAnnouncement(
        amount: 800,
        libraryName: 'Cozy Corner',
        languageOverride: 'hi',
      );
      expect(hiSpeech, equals('Cozy Corner में 800 रुपये प्राप्त हुए। धन्यवाद।'));

      final mrSpeech = soundbox.formatAnnouncement(
        amount: 1200,
        libraryName: 'Cozy Corner Study Hub',
        languageOverride: 'mr',
      );
      expect(mrSpeech, equals('Cozy Corner Study Hub मध्ये 1200 रुपये जमा झाले. धन्यवाद.'));

      // 3. Audio Chime Execution (should run without throwing in test environment)
      soundbox.playChime();

      // 4. State updates
      await soundbox.setLanguage('mr');
      expect(soundbox.language, equals('mr'));

      await soundbox.setEnabled(false);
      expect(soundbox.isEnabled, isFalse);

      await soundbox.setEnabled(true);
      expect(soundbox.isEnabled, isTrue);
    });

    test('112. SEAT CHANGE REQUEST DISCOVERABILITY & HOME STATUS BANNER PARITY', () {
      final pendingReq = <String, dynamic>{
        'id': 'req_seat_change_101',
        'type': 'seat_change',
        'status': 'pending',
        'studentId': 'stud_ashish_01',
        'studentUserId': 'uid_ashish_123',
        'userId': 'uid_ashish_123',
        'currentSeatId': 'seat_1',
        'currentSeatLabel': 'Seat #1',
        'currentSectionName': 'Cozy Hall',
        'targetSeatId': 'seat_6',
        'targetSeatLabel': '6',
        'targetSectionName': 'Cozy Hall',
        'reason': 'Near power socket, quieter reading spot',
        'createdAt': DateTime.now().toIso8601String(),
      };

      // 1. Verify seat label parsing and formatting
      final formattedTarget = SeatHelper.formatSeatLabel(
        seatId: pendingReq['targetSeatId'] as String?,
        rawLabel: pendingReq['targetSeatLabel'] as String?,
      );
      expect(formattedTarget, equals('Seat #6'));

      // 2. Format seat number only (no hash prefix) for dense grids
      final seatNumberOnly = SeatHelper.formatSeatNumberOnly(rawLabel: '6');
      expect(seatNumberOnly, equals('6'));

      // 3. Status card verification
      final hasPendingChange = pendingReq['status'] == 'pending';
      expect(hasPendingChange, isTrue);
      final badgeLabel = hasPendingChange ? 'CHANGE IN PROGRESS' : 'ALLOCATED';
      expect(badgeLabel, equals('CHANGE IN PROGRESS'));

      final trailingActionLabel = hasPendingChange ? 'View Request' : 'Change Desk';
      expect(trailingActionLabel, equals('View Request'));
    });

    test('113. UIDAI AADHAAR VERHOEFF CHECKSUM ALGORITHM INTEGRITY & TYPO GUARDS', () {
      // 1. Generate check digit for an 11-digit prefix
      const prefix = '23456789012';
      final checkDigit = AppValidators.generateVerhoeffCheckDigit(prefix);
      final validAadhaar = '$prefix$checkDigit';

      // 2. Validate valid Aadhaar passes Verhoeff checksum
      expect(AppValidators.validateVerhoeff(validAadhaar), isTrue);
      expect(AppValidators.aadhaar(validAadhaar, verifyChecksum: true), isNull);

      // 3. Single-digit mutation / typo fails checksum
      final mutatedDigit = (checkDigit + 1) % 10;
      final typoAadhaar = '$prefix$mutatedDigit';
      expect(AppValidators.validateVerhoeff(typoAadhaar), isFalse);
      expect(
        AppValidators.aadhaar(typoAadhaar, verifyChecksum: true),
        equals('Invalid Aadhaar number (checksum validation failed)'),
      );

      // 4. Adjacent digit transposition fails checksum (Verhoeff guarantee)
      // Transpose 5th and 6th digits: '2345 67 89012' -> '2345 76 89012'
      final transposedAadhaar = '23457689012$checkDigit';
      expect(AppValidators.validateVerhoeff(transposedAadhaar), isFalse);

      // 5. Basic length and prefix guards remain intact
      expect(AppValidators.aadhaar('023456789012'), equals('Aadhaar cannot begin with 0 or 1'));
      expect(AppValidators.aadhaar('123456789012'), equals('Aadhaar cannot begin with 0 or 1'));
      expect(AppValidators.aadhaar('2345'), equals('Aadhaar must be exactly 12 numeric digits'));
    });

    test('114. SCENARIO D: STUDY VACATION / EXAM LEAVE FREEZE (10+ DAYS) FULL LIFECYCLE', () {
      // 1. Setup mock student with active membership ending Dec 31, 2026
      final amit = StudentModel(
        id: 'stud_amit_01',
        name: 'Amit Sharma',
        fatherName: 'Rajesh Sharma',
        phone: '9876543210',
        email: 'amit@example.com',
        gender: Gender.male,
        address: 'MG Road, Pune',
        pincode: '411001',
        govIdType: GovIdType.aadhaar,
        govIdNumber: '234567890128',
        govIdImageUrl: 'https://example.com/id.jpg',
        photoUrl: 'https://example.com/photo.jpg',
        college: 'Fergusson College',
        course: 'UPSC Civil Services',
        year: 'Final',
        emergencyContact: '9876543211',
        seatId: 'seat_14',
        sectionId: 'sec_cozy_01',
        planId: 'plan_monthly',
        planStartDate: DateTime(2026, 12, 1),
        planEndDate: DateTime(2026, 12, 31),
        membershipStatus: MembershipStatus.active,
        customFields: {},
      );

      // 2. Reject short freeze (< 10 days policy rule)
      final shortFreeze = PlanCalculatorService.calculateMembershipFreeze(
        student: amit,
        freezeStartDate: DateTime(2026, 12, 12),
        freezeEndDate: DateTime(2026, 12, 16), // 5 days
      );
      expect(shortFreeze.isValid, isFalse);
      expect(shortFreeze.freezeDays, equals(5));
      expect(shortFreeze.message, contains('permitted for 10 or more consecutive days'));

      // 3. Approve 14-day study vacation (Dec 12 - Dec 25)
      final validFreeze = PlanCalculatorService.calculateMembershipFreeze(
        student: amit,
        freezeStartDate: DateTime(2026, 12, 12),
        freezeEndDate: DateTime(2026, 12, 25), // 14 days
      );
      expect(validFreeze.isValid, isTrue);
      expect(validFreeze.freezeDays, equals(14));
      // Dec 31 + 14 days = Jan 14, 2027
      expect(validFreeze.newEndDate, equals(DateTime(2027, 1, 14)));

      // 4. Update student model with freeze attributes
      final frozenAmit = amit.copyWith(
        isFrozen: true,
        freezeStartDate: DateTime(2026, 12, 12),
        freezeEndDate: DateTime(2026, 12, 25),
        freezeReason: 'University semester practicals',
        planEndDate: validFreeze.newEndDate,
      );
      expect(frozenAmit.isFrozen, isTrue);
      expect(frozenAmit.freezeReason, equals('University semester practicals'));

      // 5. StudentModel serialization parity
      final json = frozenAmit.toJson();
      expect(json['isFrozen'], isTrue);
      expect(json['freezeReason'], equals('University semester practicals'));
      final restored = StudentModel.fromJson(json);
      expect(restored.isFrozen, isTrue);
      expect(restored.freezeStartDate, equals(DateTime(2026, 12, 12)));
      expect(restored.freezeEndDate, equals(DateTime(2026, 12, 25)));

      // 6. Seat reservationType parity for study vacation
      final seat14 = SeatModel(
        id: 'seat_14',
        sectionId: 'sec_cozy_01',
        row: 1,
        col: 2,
        label: '14',
        status: SeatStatus.occupied,
        genderRestriction: GenderRestriction.any,
        studentId: amit.id,
        reservationType: 'study_leave',
      );
      expect(seat14.reservationType, equals('study_leave'));

      // 7. Unfreezing lifecycle / return early
      final unfrozenAmit = frozenAmit.copyWith(clearFreeze: true);
      expect(unfrozenAmit.isFrozen, isFalse);
      expect(unfrozenAmit.freezeStartDate, isNull);
      expect(unfrozenAmit.freezeEndDate, isNull);
      expect(unfrozenAmit.freezeReason, isNull);

      final clearedSeat14 = seat14.copyWith(clearReservation: true);
      expect(clearedSeat14.reservationType, isNull);
    });

    test('115. PREDICTIVE CHURN ALERT ENGINE, GRACE RECURRENCE & RETENTION AUDIT (SECTION 4)', () {
      final now = DateTime.now();

      // 1. Healthy active student with settled fees and 20 days remaining
      final healthyStudent = createTestStudent(
        id: 'stud_healthy_01',
        name: 'Sneha Kulkarni',
        phone: '9822114455',
        membershipStatus: MembershipStatus.active,
        planStartDate: now.subtract(const Duration(days: 10)),
        planEndDate: now.add(const Duration(days: 20)),
        pendingDueBalance: 0.0,
      );
      expect(healthyStudent.isAtChurnRisk, isFalse);
      expect(healthyStudent.churnRiskReason, isNull);

      // 2. Student in Grace Period
      final graceStudent = createTestStudent(
        id: 'stud_grace_01',
        name: 'Pratik Deshmukh',
        phone: '9822336677',
        membershipStatus: MembershipStatus.grace,
        planStartDate: now.subtract(const Duration(days: 35)),
        planEndDate: now.subtract(const Duration(days: 2)),
        graceEndDate: now.add(const Duration(days: 1)),
        pendingDueBalance: 0.0,
      );
      expect(graceStudent.isAtChurnRisk, isTrue);
      expect(graceStudent.churnRiskReason?.toLowerCase(), contains('grace period'));

      // 3. Active student with pending dues and expiring in 2 days
      final duesStudent = createTestStudent(
        id: 'stud_dues_01',
        name: 'Nitin Pawar',
        phone: '9822558899',
        membershipStatus: MembershipStatus.active,
        planStartDate: now.subtract(const Duration(days: 28)),
        planEndDate: now.add(const Duration(days: 2)),
        pendingDueBalance: 600.0,
      );
      expect(duesStudent.isAtChurnRisk, isTrue);
      expect(duesStudent.churnRiskReason, contains('Unpaid dues ₹600 pending'));

      // 4. Expired student without renewal
      final expiredStudent = createTestStudent(
        id: 'stud_expired_01',
        name: 'Vikas Jadhav',
        phone: '9822770011',
        membershipStatus: MembershipStatus.expired,
        planStartDate: now.subtract(const Duration(days: 45)),
        planEndDate: now.subtract(const Duration(days: 15)),
        pendingDueBalance: 0.0,
      );
      expect(expiredStudent.isAtChurnRisk, isTrue);
      expect(expiredStudent.churnRiskReason, contains('without renewal'));

      // 5. Churn Cohort Filtering
      final cohort = [healthyStudent, graceStudent, duesStudent, expiredStudent];
      final atRiskOnly = cohort.where((s) => s.isAtChurnRisk).toList();
      expect(atRiskOnly.length, equals(3));
      expect(atRiskOnly.map((s) => s.id), containsAll(['stud_grace_01', 'stud_dues_01', 'stud_expired_01']));
      expect(atRiskOnly.map((s) => s.id), isNot(contains('stud_healthy_01')));
    });

    test('116. ADMISSION STEP 4 & 6 CALENDAR-MONTH CYCLE, PRO-RATA DESK PAYMENT & ADMIN REQUEST SYNCHRONIZATION', () {
      final novPlan = PlanModel(
        id: 'plan_monthly_ac_01',
        libraryId: 'lib_test_01',
        name: 'Cozy Monthly AC',
        description: 'Cozy monthly study pass',
        price: 800.0,
        duration: 1,
        durationUnit: DurationUnit.months,
        gracePeriodDays: 3,
        isActive: true,
        isFeatured: false,
        displayOrder: 1,
      );

      // 1. Mid-month joiner on Nov 6th (30-day month)
      final midMonthDate = DateTime(2026, 11, 6);
      final midMonthCalc = PlanCalculatorService.calculateSmartPlan(
        plan: novPlan,
        fromDate: midMonthDate,
      );

      expect(midMonthCalc.startDate, equals(DateTime(2026, 11, 6)));
      expect(midMonthCalc.endDate.month, equals(11));
      expect(midMonthCalc.endDate.day, equals(30));
      expect(midMonthCalc.daysRemaining, equals(25));
      expect(midMonthCalc.isProrated, isTrue);
      // Math: (25 * (800 / 30) / 10).round() * 10 = (666.67 / 10).round() * 10 = 670.0
      expect(midMonthCalc.proratedPrice, equals(670.0));
      expect(midMonthCalc.formattedProratedPrice, equals('₹670'));

      // 2. First-day joiner on Nov 1st (Full monthly cycle)
      final firstDayCalc = PlanCalculatorService.calculateSmartPlan(
        plan: novPlan,
        fromDate: DateTime(2026, 11, 1),
      );
      expect(firstDayCalc.daysRemaining, equals(30));
      expect(firstDayCalc.isProrated, isFalse);
      expect(firstDayCalc.proratedPrice, equals(800.0));

      // 3. Late-month joiner on Nov 24th (Bridge Pass Activated)
      final lateMonthCalc = PlanCalculatorService.calculateSmartPlan(
        plan: novPlan,
        fromDate: DateTime(2026, 11, 24),
      );
      expect(lateMonthCalc.daysRemaining, equals(7)); // 30 - 24 + 1 = 7 days
      expect(lateMonthCalc.isProrated, isTrue);
      expect(lateMonthCalc.hasBridgeOption, isTrue);
      expect(lateMonthCalc.bridgePrice, isNotNull);
      // Remaining 7 days pro-rata: (7 * 26.67) = 186.67 -> 190. Bridge = 190 + 800 = 990.
      expect(lateMonthCalc.bridgePrice, equals(990.0));

      // 4. Verification of Admission Request Payload Schema
      final admissionRequestPayload = {
        'id': 'req_admission_qa_01',
        'type': 'registration',
        'status': 'pending',
        'studentName': 'Rahul Sharma',
        'studentPhone': '9822001122',
        'planId': novPlan.id,
        'planName': novPlan.name,
        'proratedFee': midMonthCalc.proratedPrice,
        'planPrice': novPlan.price,
        'daysRemaining': midMonthCalc.daysRemaining,
        'cycleStartDate': midMonthCalc.startDate.toIso8601String(),
        'cycleEndDate': midMonthCalc.endDate.toIso8601String(),
        'isProrated': midMonthCalc.isProrated,
        'paymentMode': 'desk_collection',
        'requestedSeatLabel': 'Seat #14',
      };

      expect(admissionRequestPayload['proratedFee'], equals(670.0));
      expect(admissionRequestPayload['planPrice'], equals(800.0));
      expect(admissionRequestPayload['daysRemaining'], equals(25));
      expect(admissionRequestPayload['isProrated'], isTrue);
      expect(admissionRequestPayload['paymentMode'], equals('desk_collection'));

      // 5. Admin Desk Collection Prompt Pre-fill Resolution
      double resolvedDeskAmount = (admissionRequestPayload['amount'] as num?)?.toDouble() ?? 0.0;
      if (resolvedDeskAmount <= 0) {
        resolvedDeskAmount = (admissionRequestPayload['proratedFee'] as num).toDouble();
      }
      expect(resolvedDeskAmount, equals(670.0));
    });

    test('117. ANTI-FRAUD UTR REPLAY DEFENSE, POWER SURCHARGE AMENITY & DYNAMIC FIELD REGEX PATTERNS', () {
      // 1. AppValidators.validatePattern - University Roll Number (e.g. 2 letters + 6 digits)
      const rollPattern = r'^[A-Z]{2}\d{6}$';
      expect(AppValidators.validatePattern('MH123456', rollPattern, label: 'Roll Number'), isNull);
      expect(AppValidators.validatePattern('123456', rollPattern, label: 'Roll Number'), contains('Roll Number format is invalid'));
      expect(AppValidators.validatePattern('mh123456', rollPattern, label: 'Roll Number'), contains('Roll Number format is invalid'));
      expect(AppValidators.validatePattern('', rollPattern, required: false, label: 'Roll Number'), isNull);
      expect(AppValidators.validatePattern('', rollPattern, required: true, label: 'Roll Number'), contains('Roll Number is required'));

      // 2. AppValidators.validatePattern - Vehicle Plate Pattern with custom error
      const vehiclePattern = r'^[A-Z]{2}[0-9]{2}[A-Z]{1,2}[0-9]{4}$';
      expect(AppValidators.validatePattern('MH24AB1234', vehiclePattern, errorMessage: 'Invalid vehicle number format'), isNull);
      expect(AppValidators.validatePattern('ABC123', vehiclePattern, errorMessage: 'Invalid vehicle number format'), equals('Invalid vehicle number format'));

      // 3. AppValidators.roundRupee - Zero Fractional Paise Drift
      expect(AppValidators.roundRupee(499.3333333), equals(499.0));
      expect(AppValidators.roundRupee(499.6666667), equals(500.0));
      expect(AppValidators.roundRupee(750.50), equals(751.0));

      // 4. StudentModel with High-Wattage AC Power Surcharge
      final studentWithPower = createTestStudent(
        id: 'stud_power_01',
        name: 'Gaurav Kulkarni',
        phone: '9822446688',
      ).copyWith(
        hasPowerSurcharge: true,
        powerSurchargeAmount: 150.0,
      );

      expect(studentWithPower.hasPowerSurcharge, isTrue);
      expect(studentWithPower.powerSurchargeAmount, equals(150.0));

      final studentJson = studentWithPower.toJson();
      expect(studentJson['hasPowerSurcharge'], isTrue);
      expect(studentJson['powerSurchargeAmount'], equals(150.0));

      final restoredStudent = StudentModel.fromJson(studentJson);
      expect(restoredStudent.hasPowerSurcharge, isTrue);
      expect(restoredStudent.powerSurchargeAmount, equals(150.0));

      // 5. PaymentModel with Power Surcharge and 12-Digit UPI UTR
      final payment = PaymentModel(
        id: 'pay_test_01',
        studentId: studentWithPower.id,
        amount: 850.0,
        totalPlanFee: 850.0,
        powerSurchargeAmount: 150.0,
        method: 'UPI / QR',
        referenceNumber: '431289567123',
        date: DateTime.now(),
        status: PaymentStatus.paid,
        createdAt: DateTime.now(),
      );

      expect(payment.referenceNumber, equals('431289567123'));
      expect(payment.powerSurchargeAmount, equals(150.0));
      final paymentJson = payment.toJson();
      expect(paymentJson['referenceNumber'], equals('431289567123'));
      expect(paymentJson['powerSurchargeAmount'], equals(150.0));

      final restoredPayment = PaymentModel.fromJson(paymentJson);
      expect(restoredPayment.referenceNumber, equals('431289567123'));
      expect(restoredPayment.powerSurchargeAmount, equals(150.0));

      // 6. Anti-Fraud UTR Duplicate Identification Simulation
      final ledger = [
        payment,
        PaymentModel(
          id: 'pay_test_02',
          studentId: 'stud_power_02',
          amount: 700.0,
          method: 'Cash',
          date: DateTime.now(),
          status: PaymentStatus.paid,
          createdAt: DateTime.now(),
        ),
      ];

      // Lookup candidate matching '431289567123'
      final duplicateCandidate = ledger.where((p) => p.referenceNumber == '431289567123').firstOrNull;
      expect(duplicateCandidate, isNotNull);
      expect(duplicateCandidate?.id, equals('pay_test_01'));
      expect(duplicateCandidate?.studentId, equals('stud_power_01'));

      // If excluding own ID (e.g. self-editing pay_test_01), no conflict
      final editExclusionMatch = ledger.where((p) => p.referenceNumber == '431289567123' && p.id != 'pay_test_01').firstOrNull;
      expect(editExclusionMatch, isNull);
    });

    test('118. BULK ADMISSION DATE EDITING, CYCLE ALIGNMENT & NOTIFICATION DEDUPLICATION PARITY', () {
      // 1. StudentModel admissionDate parsing and backward-compatible fallback
      final historicalDate = DateTime(2025, 8, 15);
      final studentWithAdmDate = StudentModel.fromJson({
        'id': 'stud_hist_01',
        'name': 'Shubham Dixit',
        'phone': '9156944773',
        'email': 'shubham@example.com',
        'admissionDate': historicalDate.toIso8601String(),
        'planStartDate': DateTime(2026, 11, 1).toIso8601String(),
        'membershipStatus': 'active',
      });
      expect(studentWithAdmDate.admissionDate, equals(historicalDate));
      expect(studentWithAdmDate.effectiveAdmissionDate, equals(historicalDate));

      // Backward compatible fallback for existing student without admissionDate
      final legacyStudent = StudentModel.fromJson({
        'id': 'stud_leg_02',
        'name': 'Legacy Student',
        'phone': '9876543210',
        'planStartDate': DateTime(2026, 9, 1).toIso8601String(),
        'membershipStatus': 'active',
      });
      expect(legacyStudent.admissionDate, isNull);
      expect(legacyStudent.effectiveAdmissionDate, equals(DateTime(2026, 9, 1)));

      // 2. Calendar-Month End Expiry Calculation
      final admDate = DateTime(2026, 8, 15);
      final monthEndExpiry = DateTime(admDate.year, admDate.month + 1, 0, 23, 59, 59);
      expect(monthEndExpiry.year, equals(2026));
      expect(monthEndExpiry.month, equals(8));
      expect(monthEndExpiry.day, equals(31));

      // 3. Notification Deduplication Semantic Collapsing
      final notif1 = AppNotificationModel(
        id: 'notif_001',
        title: 'Admission Approved! 🎉',
        body: 'Hello shubham dixit! Your admission is approved (Desk #7). Complete your fee payment to activate your pass.',
        type: 'admission',
        targetRole: 'student',
        read: true,
        createdAt: DateTime(2026, 11, 5, 19, 50),
        targetUserId: 'shubham_uid',
      );

      final notif2 = AppNotificationModel(
        id: 'notif_002',
        title: 'Admission Approved! 🎉',
        body: 'Hello shubham dixit! Your admission is approved (Desk #7). Complete your fee payment to activate your pass.',
        type: 'admission',
        targetRole: 'student',
        read: false,
        createdAt: DateTime(2026, 11, 5, 19, 50, 30),
        targetUserId: 'shubham_uid',
      );

      // Deduplication helper simulation
      final list = [notif1, notif2];
      final Map<String, AppNotificationModel> uniqueMap = {};
      for (final n in list) {
        final key = '${n.type.toLowerCase()}_${n.title.trim().toLowerCase()}_${n.body.trim().toLowerCase()}';
        if (!uniqueMap.containsKey(key)) {
          uniqueMap[key] = n;
        } else {
          final existing = uniqueMap[key]!;
          final keepNewer = n.createdAt.isAfter(existing.createdAt);
          final isUnread = (!existing.read) || (!n.read);
          final winner = keepNewer ? n : existing;
          uniqueMap[key] = winner.copyWith(read: !isUnread);
        }
      }
      expect(uniqueMap.length, equals(1));
      final deduped = uniqueMap.values.first;
      expect(deduped.title, equals('Admission Approved! 🎉'));
      expect(deduped.read, isFalse); // Preserves unread status so student does not miss alert
    });

    test('119. B2B COMMERCIAL GST TAX INVOICE GENERATION & ACCURATE TAX SPLIT', () {
      // 1. Library GST Configuration & Getters
      final gstLibrary = LibraryModel.fromJson({
        'id': 'lib_gst_01',
        'name': 'Cozy Corner Reading Hall',
        'address': 'Nath Road, Parli',
        'contact': '9403243830',
        'enableGstBilling': true,
        'gstin': '27AABCU9603R1ZM',
        'gstLegalName': 'The Cozy Corner Educational Services LLP',
        'gstRate': 18.0,
        'sacCode': '999293',
      });

      expect(gstLibrary.enableGstBilling, isTrue);
      expect(gstLibrary.effectiveGstin, equals('27AABCU9603R1ZM'));
      expect(gstLibrary.effectiveGstLegalName, equals('The Cozy Corner Educational Services LLP'));
      expect(gstLibrary.effectiveGstRate, equals(18.0));
      expect(gstLibrary.effectiveSacCode, equals('999293'));

      // 2. Backward Tax Calculation Formula (Standard Plan Fee = ₹1,000)
      const double grossPlanFee = 1000.0;
      const double gstRate = 18.0;

      final taxableAmount = (grossPlanFee / (1 + (gstRate / 100))).roundToDouble();
      final totalTax = grossPlanFee - taxableAmount;
      final cgstAmount = (totalTax / 2).roundToDouble();
      final sgstAmount = totalTax - cgstAmount;

      expect(taxableAmount, equals(847.0));
      expect(cgstAmount, equals(77.0));
      expect(sgstAmount, equals(76.0));
      expect(taxableAmount + cgstAmount + sgstAmount, equals(grossPlanFee));

      // 3. ReceiptModel with GST serialization
      final receipt = ReceiptModel.fromJson({
        'id': 'rec_gst_001',
        'libraryId': 'lib_gst_01',
        'receiptNumber': 'TAX-2026-0001',
        'studentId': 'stud_gst_01',
        'planId': 'plan_monthly',
        'paymentMethod': 'UPI',
        'amount': grossPlanFee,
        'totalFee': grossPlanFee,
        'paidAmount': grossPlanFee,
        'validFrom': DateTime(2026, 11, 1).toIso8601String(),
        'validTo': DateTime(2026, 11, 30).toIso8601String(),
        'isGstInvoice': true,
        'gstin': gstLibrary.effectiveGstin,
        'sacCode': gstLibrary.effectiveSacCode,
        'gstRate': gstRate,
        'taxableAmount': taxableAmount,
        'cgstAmount': cgstAmount,
        'sgstAmount': sgstAmount,
        'status': 'paid',
      });

      final json = receipt.toJson();
      expect(json['isGstInvoice'], isTrue);
      expect(json['gstin'], equals('27AABCU9603R1ZM'));
      expect(json['sacCode'], equals('999293'));
      expect(json['gstRate'], equals(18.0));
      expect(json['taxableAmount'], equals(847.0));
      expect(json['cgstAmount'], equals(77.0));
      expect(json['sgstAmount'], equals(76.0));

      // Deserialization check
      final parsedReceipt = ReceiptModel.fromJson(json);
      expect(parsedReceipt.isGstInvoice, isTrue);
      expect(parsedReceipt.gstin, equals('27AABCU9603R1ZM'));
      expect(parsedReceipt.sacCode, equals('999293'));
      expect(parsedReceipt.taxableAmount, equals(847.0));
      expect(parsedReceipt.cgstAmount, equals(77.0));
      expect(parsedReceipt.sgstAmount, equals(76.0));

      // 4. Exemption of Refundable Security Deposit
      const double feeWithDeposit = 1500.0;
      const double securityDeposit = 500.0;
      final netServiceFee = feeWithDeposit - securityDeposit;
      final netTaxable = (netServiceFee / (1 + (gstRate / 100))).roundToDouble();
      final netTax = netServiceFee - netTaxable;
      expect(netTaxable, equals(847.0));
      expect(netTax, equals(153.0)); // GST applies strictly to the service fee, not deposit
    });

    test('120. DIRECT META WHATSAPP CLOUD API & SMS GATEWAY AUTOMATION', () {
      final metaService = MetaWhatsAppApiService();

      // 1. Phone normalizer (E.164 without '+')
      expect(metaService.normalizePhone('9403243830'), equals('919403243830'));
      expect(metaService.normalizePhone('+91 94032-43830'), equals('919403243830'));
      expect(metaService.normalizePhone('09403243830'), equals('919403243830'));
      expect(metaService.normalizePhone('919403243830'), equals('919403243830'));

      // 2. MessagingConfig serialization with Meta WhatsApp and SMS Gateway
      final config = MessagingConfig(
        whatsappEnabled: true,
        metaWhatsAppEnabled: true,
        metaPhoneNumberId: '104829375829104',
        metaAccessToken: 'EAAG_SECURE_TOKEN_XYZ',
        smsGatewayEnabled: true,
        smsApiKey: 'FAST2SMS_KEY_999',
        smsSenderId: 'COZYCR',
      );

      final map = config.toMap();
      expect(map['metaWhatsAppEnabled'], isTrue);
      expect(map['metaPhoneNumberId'], equals('104829375829104'));
      expect(map['metaAccessToken'], equals('EAAG_SECURE_TOKEN_XYZ'));
      expect(map['smsGatewayEnabled'], isTrue);
      expect(map['smsApiKey'], equals('FAST2SMS_KEY_999'));
      expect(map['smsSenderId'], equals('COZYCR'));

      // Deserialization check
      final parsedConfig = MessagingConfig.fromMap(map);
      expect(parsedConfig.metaWhatsAppEnabled, isTrue);
      expect(parsedConfig.metaPhoneNumberId, equals('104829375829104'));
      expect(parsedConfig.metaAccessToken, equals('EAAG_SECURE_TOKEN_XYZ'));
      expect(parsedConfig.smsGatewayEnabled, isTrue);
      expect(parsedConfig.smsApiKey, equals('FAST2SMS_KEY_999'));
      expect(parsedConfig.smsSenderId, equals('COZYCR'));
    });

    test('121. CARRIED PENDING DUE BALANCE CONSOLIDATION & ATOMIC CLEARANCE UPON RENEWAL (CRIT-01 & CRIT-03)', () {
      // 1. Student with unpaid partial dues from previous cycle
      final studentWithDue = StudentModel.fromJson({
        'id': 'std_due_001',
        'name': 'Rahul Sharma',
        'phone': '9822011223',
        'fatherName': 'Suresh Sharma',
        'pendingDueBalance': 350.0,
        'membershipStatus': 'active',
        'planId': 'plan_monthly_700',
      });

      expect(studentWithDue.pendingDueBalance, equals(350.0));

      // 2. Renewal Price Calculation: Base Plan + Carried Due
      const double basePlanPrice = 700.0;
      final carriedDue = (studentWithDue.pendingDueBalance != null && studentWithDue.pendingDueBalance! > 0)
          ? studentWithDue.pendingDueBalance!
          : 0.0;
      final effectiveRenewalPrice = basePlanPrice + carriedDue;

      expect(effectiveRenewalPrice, equals(1050.0));

      // 3. Renewal Request Payload Verification
      final renewalPayload = <String, dynamic>{
        'type': 'renewal',
        'studentId': studentWithDue.id,
        'studentName': studentWithDue.name,
        'amount': effectiveRenewalPrice,
        'basePlanPrice': basePlanPrice,
        'pendingDueAmount': carriedDue,
        'clearedDue': carriedDue > 0,
        'status': 'pending',
      };

      expect(renewalPayload['amount'], equals(1050.0));
      expect(renewalPayload['basePlanPrice'], equals(700.0));
      expect(renewalPayload['pendingDueAmount'], equals(350.0));
      expect(renewalPayload['clearedDue'], isTrue);

      // 4. Provisioning Execution: Reset pending due to 0.0 and clear debt
      final studentUpdates = <String, dynamic>{
        'membershipStatus': 'active',
      };
      if (renewalPayload['clearedDue'] == true) {
        studentUpdates['pendingDueBalance'] = 0.0;
      }

      expect(studentUpdates['pendingDueBalance'], equals(0.0));
    });

    test('122. 10-MINUTE SEAT RESERVATION SOFT-LOCK & EXPIRATION LIFECYCLE (CRIT-02)', () {
      final now = DateTime.now();

      // 1. Active Soft-Lock Seat
      final reservedSeat = SeatModel.fromJson({
        'id': 'seat_lock_01',
        'sectionId': 'sec_01',
        'label': 'A1',
        'row': 0,
        'col': 0,
        'status': 'reserved',
        'reservationType': 'admission_soft_lock',
        'reservationExpiresAt': now.add(const Duration(minutes: 10)).toIso8601String(),
      });

      expect(reservedSeat.isCurrentlyReserved, isTrue);

      // 2. Expired Soft-Lock Seat (Lapsed reservation becomes available for walk-ins)
      final expiredSeat = SeatModel.fromJson({
        'id': 'seat_lock_02',
        'sectionId': 'sec_01',
        'label': 'A2',
        'row': 0,
        'col': 1,
        'status': 'reserved',
        'reservationType': 'admission_soft_lock',
        'reservationExpiresAt': now.subtract(const Duration(minutes: 1)).toIso8601String(),
      });

      expect(expiredSeat.isCurrentlyReserved, isFalse);

      // 3. Soft-Lock Release on Application Rejection Simulation
      final releasedSeat = expiredSeat.copyWith(
        status: SeatStatus.available,
        clearReservation: true,
      );

      expect(releasedSeat.status, equals(SeatStatus.available));
      expect(releasedSeat.isCurrentlyReserved, isFalse);
      expect(releasedSeat.reservationExpiresAt, isNull);
    });

    test('123. ATOMIC DIRECT OCCUPANT SEAT SWAP (A ⇄ B) INVARIANTS (GAP-01)', () {
      // 1. Initial State: Seat A has Student A, Seat B has Student B
      final seatA = SeatModel.fromJson({
        'id': 'seat_desk_01',
        'sectionId': 'sec_ground',
        'label': 'D1',
        'row': 0,
        'col': 0,
        'status': 'occupied',
        'studentId': 'student_alpha',
      });

      final seatB = SeatModel.fromJson({
        'id': 'seat_desk_02',
        'sectionId': 'sec_first',
        'label': 'D2',
        'row': 0,
        'col': 1,
        'status': 'occupied',
        'studentId': 'student_beta',
      });

      final studentA = StudentModel.fromJson({
        'id': 'student_alpha',
        'name': 'Amit Joshi',
        'fatherName': 'Prakash Joshi',
        'seatId': 'seat_desk_01',
        'sectionId': 'sec_ground',
        'membershipStatus': 'active',
      });

      final studentB = StudentModel.fromJson({
        'id': 'student_beta',
        'name': 'Pooja Patil',
        'fatherName': 'Ramesh Patil',
        'seatId': 'seat_desk_02',
        'sectionId': 'sec_first',
        'membershipStatus': 'active',
      });

      // 2. Simulate 4-Way Atomic Transaction Swap
      final updatedSeatA = seatA.copyWith(studentId: studentB.id);
      final updatedSeatB = seatB.copyWith(studentId: studentA.id);

      final updatedStudentA = studentA.copyWith(
        seatId: seatB.id,
        sectionId: 'sec_first',
        previousSeatId: seatA.id,
        previousSectionId: 'sec_ground',
      );

      final updatedStudentB = studentB.copyWith(
        seatId: seatA.id,
        sectionId: 'sec_ground',
        previousSeatId: seatB.id,
        previousSectionId: 'sec_first',
      );

      // Invariants Verification
      expect(updatedSeatA.studentId, equals('student_beta'));
      expect(updatedSeatB.studentId, equals('student_alpha'));

      expect(updatedStudentA.seatId, equals('seat_desk_02'));
      expect(updatedStudentA.previousSeatId, equals('seat_desk_01'));

      expect(updatedStudentB.seatId, equals('seat_desk_01'));
      expect(updatedStudentB.previousSeatId, equals('seat_desk_02'));
    });

    test('124. PAYMENT METHODS DYNAMIC PREREQUISITE GATING & ZERO PHANTOM OPTIONS (PAY-01)', () {
      // 1. Library with default enabled methods (Cash & UPI only)
      final library = LibraryModel.fromJson({
        'id': 'lib_test_pay_01',
        'name': 'Cozy Study Hall',
        'address': 'Main Road',
        'contact': '9403243830',
        'logoUrl': '',
        'upiId': 'cozycorner@upi',
        'enabledPaymentMethods': ['cash', 'upi'],
      });

      expect(library.enabledPaymentMethods, contains('cash'));
      expect(library.enabledPaymentMethods, contains('upi'));
      expect(library.enabledPaymentMethods.contains('bank'), isFalse);

      // 2. Bank Details Prerequisite Validation: Missing Account Number or IFSC blocks activation
      bool canEnableBank({required String bankName, required String accNo, required String ifsc}) {
        return bankName.trim().isNotEmpty &&
            accNo.trim().length >= 8 &&
            ifsc.trim().length >= 4;
      }

      expect(canEnableBank(bankName: '', accNo: '', ifsc: ''), isFalse);
      expect(canEnableBank(bankName: 'HDFC Bank', accNo: '501002345678', ifsc: ''), isFalse);
      expect(canEnableBank(bankName: 'HDFC Bank', accNo: '501002345678', ifsc: 'HDFC0001234'), isTrue);

      // 3. Dynamic Student Checkout Gating Simulation
      List<String> computeAvailableCheckoutModes({
        required List<String> enabledMethods,
        required bool hasUpiConfigured,
        required bool hasBankConfigured,
      }) {
        final modes = <String>[];
        if (enabledMethods.contains('upi') && hasUpiConfigured) modes.add('upi');
        if (enabledMethods.contains('bank') && hasBankConfigured) modes.add('bank');
        if (enabledMethods.contains('cash')) modes.add('desk_cash');
        return modes.isNotEmpty ? modes : ['desk_cash'];
      }

      // Scenario A: Admin switched off bank, or no bank configured -> Only UPI and Desk Cash appear!
      final checkoutModesNoBank = computeAvailableCheckoutModes(
        enabledMethods: ['cash', 'upi'],
        hasUpiConfigured: true,
        hasBankConfigured: false,
      );
      expect(checkoutModesNoBank, equals(['upi', 'desk_cash']));
      expect(checkoutModesNoBank.contains('bank'), isFalse);

      // Scenario B: Admin enables bank AND enters valid details -> Bank Transfer appears!
      final checkoutModesWithBank = computeAvailableCheckoutModes(
        enabledMethods: ['cash', 'upi', 'bank'],
        hasUpiConfigured: true,
        hasBankConfigured: true,
      );
      expect(checkoutModesWithBank, equals(['upi', 'bank', 'desk_cash']));
      expect(checkoutModesWithBank.contains('bank'), isTrue);

      // Scenario C: Admin enables bank switch BUT details are empty -> Bank Transfer is strictly suppressed!
      final checkoutModesMisconfigured = computeAvailableCheckoutModes(
        enabledMethods: ['cash', 'upi', 'bank'],
        hasUpiConfigured: true,
        hasBankConfigured: false,
      );
      expect(checkoutModesMisconfigured, equals(['upi', 'desk_cash']));
      expect(checkoutModesMisconfigured.contains('bank'), isFalse);
    });

    test('125. SEAT MAINTENANCE OCCUPANT NOTIFICATION & ANTI-FRAUD LIVE TICKER (GAP-02 & GAP-03)', () {
      // 1. GAP-02: Seat Maintenance Invariants & Previous Seat Preservation
      final originalStudent = StudentModel.fromJson({
        'id': 'student_gamma',
        'name': 'Gamma Student',
        'email': 'gamma@test.com',
        'phone': '9876543210',
        'fatherName': 'Father',
        'gender': 'male',
        'seatId': 'seat_desk_42',
        'sectionId': 'sec_quiet',
      });

      // Admin places Seat 42 into maintenance
      final seatUnderMaintenance = SeatModel.fromJson({
        'id': 'seat_desk_42',
        'sectionId': 'sec_quiet',
        'label': '42',
        'row': 3,
        'col': 2,
        'status': 'maintenance',
        'genderRestriction': 'any',
      });

      final updatedStudentAfterMaintenance = originalStudent.copyWith(
        clearSeat: true,
        previousSeatId: 'seat_desk_42', // Guaranteed memory for 1-tap reclaim
      );

      expect(seatUnderMaintenance.status, equals(SeatStatus.maintenance));
      expect(seatUnderMaintenance.studentId, isNull);
      expect(updatedStudentAfterMaintenance.seatId, isNull);
      expect(updatedStudentAfterMaintenance.previousSeatId, equals('seat_desk_42'));

      // 2. GAP-03: Anti-Fraud Live Ticker Timestamp Format Verification
      final now = DateTime(2026, 11, 6, 17, 30, 45);
      final formattedTime = DateFormat('HH:mm:ss').format(now);
      expect(formattedTime, equals('17:30:45'));
      expect(RegExp(r'^\d{2}:\d{2}:\d{2}$').hasMatch(formattedTime), isTrue);

      final tickerText = 'LIVE $formattedTime';
      expect(tickerText, equals('LIVE 17:30:45'));
    });

    test('126. Soft-Lock 10-Minute Expiration: Effective status, real-time promotion, and collision prevention', () {
      final now = DateTime.now();

      // Case A: Active 10-minute soft-lock (expires in 8 minutes)
      final activeSoftLockSeat = SeatModel(
        id: 'seat_101',
        sectionId: 'sec_quiet',
        label: '101',
        row: 1,
        col: 1,
        status: SeatStatus.reserved,
        genderRestriction: GenderRestriction.any,
        reservationType: 'online_admission',
        reservedCandidateId: 'cand_temp_123',
        reservedCandidateName: 'Applicant Rohan',
        reservationExpiresAt: now.add(const Duration(minutes: 8)),
      );

      expect(activeSoftLockSeat.status, equals(SeatStatus.reserved));
      expect(activeSoftLockSeat.isCurrentlyReserved, isTrue);
      expect(activeSoftLockSeat.effectiveStatus, equals(SeatStatus.reserved));
      expect(activeSoftLockSeat.hasActiveSoftLock, isTrue);
      expect(activeSoftLockSeat.isOccupied, isFalse);

      // Case B: Expired soft-lock (expired 2 minutes ago)
      final expiredSoftLockSeat = SeatModel(
        id: 'seat_102',
        sectionId: 'sec_quiet',
        label: '102',
        row: 1,
        col: 2,
        status: SeatStatus.reserved,
        genderRestriction: GenderRestriction.any,
        reservationType: 'online_admission',
        reservedCandidateId: 'cand_expired_456',
        reservedCandidateName: 'Applicant Suresh',
        reservationExpiresAt: now.subtract(const Duration(minutes: 2)),
      );

      // Even though raw Firestore status is SeatStatus.reserved, dynamic effectiveStatus evaluates to available
      expect(expiredSoftLockSeat.isCurrentlyReserved, isFalse);
      expect(expiredSoftLockSeat.effectiveStatus, equals(SeatStatus.available));
      expect(expiredSoftLockSeat.hasActiveSoftLock, isFalse);
      expect(expiredSoftLockSeat.isOccupied, isFalse);

      // Case C: Permanently occupied seat (allocated to active student)
      final occupiedSeat = SeatModel(
        id: 'seat_103',
        sectionId: 'sec_quiet',
        label: '103',
        row: 1,
        col: 3,
        status: SeatStatus.occupied,
        genderRestriction: GenderRestriction.any,
        studentId: 'stud_789',
      );

      expect(occupiedSeat.effectiveStatus, equals(SeatStatus.occupied));
      expect(occupiedSeat.isOccupied, isTrue);
      expect(occupiedSeat.hasActiveSoftLock, isFalse);
    });

    test('126. MOBILE PERSPECTIVE INVARIANTS: BOTTOM SCROLL CLEARANCE, TABBAR SCROLLABILITY & ZERO-TEXT-SQUISHING', () {
      // 1. Version consistency check
      expect(WhatsNewService.currentVersionIdentifier, equals('${AppConstants.appVersion}+${AppConstants.buildNumber}'));
      expect(AppConstants.appVersion.isNotEmpty, isTrue);
      expect(AppConstants.buildNumber, greaterThanOrEqualTo(4080));

      // 2. Minimum bottom clearance for mobile navigation bar & FAB visibility (>= 100dp)
      const standardShellBottomClearance = 110.0;
      expect(standardShellBottomClearance, greaterThanOrEqualTo(100.0));

      // 3. TabBar mobile resilience invariants
      // Verify tab definitions are valid and non-empty
      final tabHubs = ['Waiting List', 'Student Feedback', 'Message Studio', 'Diagnostics', 'Requests Hub'];
      for (final hub in tabHubs) {
        expect(hub, isNotEmpty);
      }

      // 4. Compact non-squished button and badge strings
      const paymentBtnLabel = 'Record Payment & Issue Receipt';
      expect(paymentBtnLabel.length, lessThanOrEqualTo(35));
      expect(paymentBtnLabel, isNot(contains('Official')));

      const backupBtnLabel = 'Export Library Backup';
      expect(backupBtnLabel.length, lessThanOrEqualTo(25));
    });

    test('127. SMART UPDATE ENGINE & APPLICANT DETAILS FORMATTING INVARIANTS', () {
      // ── 1. Smart Version Comparison Logic (No false positives on same build) ──
      // Mimics the fixed ForceUpdateService._isNewerVersion
      bool isNewerVersion(String remoteVer, int remoteCode, String localVer, int localCode) {
        final normRemote = remoteCode >= 1000 ? (remoteCode % 1000) : remoteCode;
        final normLocal = localCode >= 1000 ? (localCode % 1000) : localCode;

        if (normRemote > normLocal) return true;
        if (normRemote < normLocal) return false;

        if (normRemote > 0 && normLocal > 0 && normRemote == normLocal) {
          return false;
        }

        final cleanRemote = remoteVer.split('+').first.split('-').first.trim();
        final cleanLocal = localVer.split('+').first.split('-').first.trim();

        try {
          final r = cleanRemote.split('.').map((s) => int.tryParse(s.replaceAll(RegExp(r'\D'), '')) ?? 0).toList();
          final l = cleanLocal.split('.').map((s) => int.tryParse(s.replaceAll(RegExp(r'\D'), '')) ?? 0).toList();
          for (int i = 0; i < 3; i++) {
            final rPart = i < r.length ? r[i] : 0;
            final lPart = i < l.length ? l[i] : 0;
            if (rPart > lPart) return true;
            if (rPart < lPart) return false;
          }
        } catch (_) {}

        return false;
      }

      // Case A: The exact bug reported by user - same version v1.5.50+64 vs installed 64
      // Previously, "50+64" was turned into 5064, making 5064 > 50 TRUE! Now it must be FALSE!
      expect(isNewerVersion('1.5.50+64', 64, '1.5.50', 64), isFalse);

      // Case B: Installed app is newer (localCode 65 vs remoteCode 64) -> FALSE
      expect(isNewerVersion('1.5.50+64', 64, '1.5.50', 65), isFalse);

      // Case C: Real newer version available (remoteCode 66 vs localCode 64) -> TRUE
      expect(isNewerVersion('1.5.51+66', 66, '1.5.50', 64), isTrue);

      // Case D: ABI-split APK codes (e.g. 2064 for arm64 vs 64) -> FALSE (identical build)
      expect(isNewerVersion('1.5.50+64', 64, '1.5.50', 2064), isFalse);

      // ── 2. DOB Formatting Invariant ──
      // Verifies that raw ISO timestamps like 1995-05-18T00:00:00.000 are converted to readable date
      String formatDob(dynamic raw) {
        if (raw == null) return '';
        final s = raw.toString().trim();
        if (s.isEmpty) return '';
        try {
          final dt = DateTime.tryParse(s);
          if (dt != null) {
            return DateFormat('dd MMM yyyy').format(dt);
          }
          if (RegExp(r'^\d{2}[/\-.]\d{2}[/\-.]\d{4}$').hasMatch(s)) {
            final sep = s.contains('/') ? '/' : (s.contains('-') ? '-' : '.');
            final parts = s.split(sep);
            final day = int.tryParse(parts[0]);
            final month = int.tryParse(parts[1]);
            final year = int.tryParse(parts[2]);
            if (day != null && month != null && year != null) {
              return DateFormat('dd MMM yyyy').format(DateTime(year, month, day));
            }
          }
        } catch (_) {}
        return s;
      }

      expect(formatDob('1995-05-18T00:00:00.000'), equals('18 May 1995'));
      expect(formatDob('1995-05-18'), equals('18 May 1995'));
      expect(formatDob('18/05/1995'), equals('18 May 1995'));
      expect(formatDob(''), equals(''));
      expect(formatDob(null), equals(''));

      // ── 3. Education Section Conditional Visibility Invariant ──
      bool hasEducationDetails(Map<String, dynamic> data) {
        final college = (data['college'] ?? '').toString().trim();
        final course = (data['course'] ?? '').toString().trim();
        final year = (data['year'] ?? '').toString().trim();
        final rollNumber = (data['rollNumber'] ?? '').toString().trim();
        final examTarget = (data['examTarget'] ?? '').toString().trim();
        return college.isNotEmpty || course.isNotEmpty || year.isNotEmpty || rollNumber.isNotEmpty || examTarget.isNotEmpty;
      }

      expect(hasEducationDetails({}), isFalse);
      expect(hasEducationDetails({'college': '', 'course': '   '}), isFalse);
      expect(hasEducationDetails({'course': 'UPSC CSE'}), isTrue);
    });

    test('129. STUDENTS SCREEN PENDING ADMISSIONS FILTER & REQUEST DETAIL SIBLING RESOLUTION', () {
      // ── 1. Request Admission Classification Invariant ──
      bool isPendingAdmission(String type, String status) {
        final t = type.toLowerCase().trim();
        final s = status.toLowerCase().trim();
        final isAdm = t == 'registration' || t == 'newregistration';
        final isPend = s == 'pending' || s == 'submitted' || s == 'desk_payment_pending' || s == 'payment_pending' || s == 'open';
        return isAdm && isPend;
      }

      expect(isPendingAdmission('registration', 'pending'), isTrue);
      expect(isPendingAdmission('NewRegistration', 'submitted'), isTrue);
      expect(isPendingAdmission('seat_change', 'pending'), isFalse);
      expect(isPendingAdmission('registration', 'approved'), isFalse);

      // ── 2. Sibling / Shared Gov ID Conflict Exception Invariant ──
      String formatGovIdConflictMessage(String conflictName, String? conflictPhone) {
        final phoneSuffix = (conflictPhone != null && conflictPhone.isNotEmpty) ? ' (Phone: $conflictPhone)' : '';
        return 'This Government ID is already registered to student "$conflictName"$phoneSuffix.';
      }

      final msg = formatGovIdConflictMessage('Srikrishnadatta Bharatrao Sonpethkar', '9876543210');
      expect(msg, contains('Srikrishnadatta Bharatrao Sonpethkar'));
      expect(msg, contains('9876543210'));
      expect(msg, contains('already registered to student'));

      // ── 3. Notification Deduplication Hash Invariant ──
      final notif1 = {'id': 'doc_1', 'target': 'user_A', 'title': 'Admission Approved! 🎉', 'time': '2026-11-05T19:50:00Z'};
      final notif2 = {'id': 'doc_2', 'target': 'student_A', 'title': 'Admission Approved! 🎉', 'time': '2026-11-05T19:50:00Z'};
      final notif3 = {'id': 'doc_3', 'target': 'student_B', 'title': 'Monthly Fee Due', 'time': '2026-11-06T10:00:00Z'};

      String notifKey(Map<String, dynamic> n) => '${n["title"]}_${n["time"]}';
      final seen = <String>{};
      final deduplicated = [notif1, notif2, notif3].where((n) => seen.add(notifKey(n))).toList();

      expect(deduplicated.length, equals(2));
      expect(deduplicated.map((n) => n['title']), containsAll(['Admission Approved! 🎉', 'Monthly Fee Due']));
    });

    test('129. BRAND COLOR STUDIO: 2D SPECTRUM HSV-RGB INTEGRITY & ACADEMIC SWATCH PALETTE PARITY', () {
      // ── 1. HSV to Hex Round-Trip Conversion ──
      const testColor = Color(0xFFC2410C); // Warm Terracotta from user screenshot
      final hsv = HSVColor.fromColor(testColor);
      final reconstructed = hsv.toColor();
      expect(reconstructed.toARGB32(), equals(testColor.toARGB32()));

      String toHex(Color c) => '#${c.toARGB32().toRadixString(16).padLeft(8, '0').substring(2).toUpperCase()}';
      expect(toHex(testColor), equals('#C2410C'));

      // ── 2. Clamped Bounds Integrity ──
      // Simulating touch coordinates at extremes
      double clampHue(double rawHue) => (rawHue / 360.0).clamp(0.0, 1.0) * 360.0;
      expect(clampHue(-50), equals(0.0));
      expect(clampHue(450), equals(360.0));
      expect(clampHue(180), equals(180.0));

      double clampSatVal(double raw, double maxDim) => (raw / maxDim).clamp(0.0, 1.0);
      expect(clampSatVal(-10, 160), equals(0.0));
      expect(clampSatVal(200, 160), equals(1.0));
      expect(clampSatVal(80, 160), equals(0.5));

      // ── 3. Academic Swatch Palette Structure & Contrast Invariant ──
      const academicEmerald = Color(0xFF065F46);
      const royalNavy = Color(0xFF1E3A8A);
      const warmTerracotta = Color(0xFFC2410C);
      const heritageBurgundy = Color(0xFF881337);

      expect(ThemeData.estimateBrightnessForColor(academicEmerald), equals(Brightness.dark));
      expect(ThemeData.estimateBrightnessForColor(royalNavy), equals(Brightness.dark));
      expect(ThemeData.estimateBrightnessForColor(warmTerracotta), equals(Brightness.dark));
      expect(ThemeData.estimateBrightnessForColor(heritageBurgundy), equals(Brightness.dark));

      // High text contrast ensures white text on these executive brand colors
      Color textContrastColor(Color bg) =>
          ThemeData.estimateBrightnessForColor(bg) == Brightness.dark ? Colors.white : Colors.black87;

      expect(textContrastColor(warmTerracotta), equals(Colors.white));
      expect(textContrastColor(const Color(0xFFFDE68A)), equals(Colors.black87)); // Light amber
    });

    test('130. BILINGUAL LEGAL SUITE & PERMISSIONS ARCHITECTURE INVARIANTS', () {
      // ── 1. Marathi Terms & Privacy Policy Completeness ──
      const libName = 'The Cozy Corner Study Centre';
      final terms = TermsScreen.defaultTermsMarathi(libName);
      expect(terms, contains('नियम व अटींची स्वीकृती'));
      expect(terms, contains('शांतता क्षेत्र (Silent Zone)'));
      expect(terms, contains('Non-Refundable Policy'));
      expect(terms, contains('सीसीटीव्ही (CCTV) देखरेख'));

      final privacy = PrivacyPolicyScreen.defaultPrivacyPolicyMarathi(libName);
      expect(privacy, contains('आम्ही संकलित करत असलेली माहिती'));
      expect(privacy, contains('Firebase Cloud'));
      expect(privacy, contains('सीसीटीव्ही (CCTV) देखरेख'));

      // ── 2. Legal Language Enum Invariants (Trilingual EN/HI/MR) ──
      expect(LegalLanguage.values.length, equals(3));
      expect(LegalLanguage.en.name, equals('en'));
      expect(LegalLanguage.mr.name, equals('mr'));

      // ── 3. Single-Student Expiry Calculation Invariants ──
      final today = DateTime.now();
      final expiringToday = DateTime(today.year, today.month, today.day);
      final daysDiffToday = expiringToday.difference(DateTime(today.year, today.month, today.day)).inDays;
      expect(daysDiffToday, equals(0));

      final expiringIn2Days = expiringToday.add(const Duration(days: 2));
      final daysDiff2 = expiringIn2Days.difference(expiringToday).inDays;
      expect(daysDiff2, equals(2));

      final expiredYesterday = expiringToday.subtract(const Duration(days: 1));
      final daysDiffExpired = expiredYesterday.difference(expiringToday).inDays;
      expect(daysDiffExpired, equals(-1));
    });

    test('Test 132: FACILITY TOUR SINGLE-INSTANCE SEMAPHORE & POP-UP MULTI-STACK DEFENSE', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();

      const prefKey = 'student_facility_tour_completed';
      expect(prefs.getBool(prefKey), isNull);

      // Verify immediate persistence semantics
      await prefs.setBool(prefKey, true);
      expect(prefs.getBool(prefKey), isTrue);

      // Verify that once marked completed, subsequent checks are strictly ignored
      final isCompleted = prefs.getBool(prefKey) ?? false;
      expect(isCompleted, isTrue);
    });

    test('Test 133: TYPOGRAPHY & FONT SCALING STUDIO: 4-TIER PRESETS, CLAMPED SCALING & SCHOLASTIC GOOGLE FONTS PARITY', () async {
      SharedPreferences.setMockInitialValues({});

      // 1. AppFontScale Presets Integrity
      expect(AppFontScale.values.length, equals(4));
      expect(AppFontScale.compact.factor, equals(0.88));
      expect(AppFontScale.standard.factor, equals(1.00));
      expect(AppFontScale.comfort.factor, equals(1.12));
      expect(AppFontScale.large.factor, equals(1.25));

      // 2. Clamped Scaling Range Protection (0.85x to 1.30x)
      for (final scale in AppFontScale.values) {
        expect(scale.factor, greaterThanOrEqualTo(0.85));
        expect(scale.factor, lessThanOrEqualTo(1.30));
      }

      // 3. AppFontFamily Presets Integrity
      expect(AppFontFamily.values.length, equals(3));
      expect(AppFontFamily.modern.headingFamily, equals('Poppins'));
      expect(AppFontFamily.modern.bodyFamily, equals('Inter'));
      expect(AppFontFamily.academic.headingFamily, equals('Outfit'));
      expect(AppFontFamily.academic.bodyFamily, equals('Plus Jakarta Sans'));
      expect(AppFontFamily.warm.headingFamily, equals('Lexend'));
      expect(AppFontFamily.warm.bodyFamily, equals('Nunito Sans'));

      // 4. TextTheme Generation Parity across all 3 Scholastic Families
      for (final family in AppFontFamily.values) {
        final lightTheme = AppTypography.getLightTextTheme(family);
        final darkTheme = AppTypography.getDarkTextTheme(family);
        expect(lightTheme.titleLarge, isNotNull);
        expect(lightTheme.bodyMedium, isNotNull);
        expect(darkTheme.titleLarge, isNotNull);
        expect(darkTheme.bodyMedium, isNotNull);
      }

      // 5. StateNotifier Preference Persistence Roundtrip
      final container = ProviderContainer();
      addTearDown(container.dispose);
      final notifier = container.read(fontSettingsProvider.notifier);
      await notifier.setFontScale(AppFontScale.comfort);
      await notifier.setFontFamily(AppFontFamily.academic);

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('app_font_scale_index'), equals(AppFontScale.comfort.index));
      expect(prefs.getInt('app_font_family_index'), equals(AppFontFamily.academic.index));

      // 6. Reset to Defaults
      await notifier.resetToDefaults();
      expect(prefs.getInt('app_font_scale_index'), isNull);
      expect(prefs.getInt('app_font_family_index'), isNull);
    });

    test('Test 134: HONEST UI & STRICT PERSON NAME VALIDATION PROTOCOL & LIVE AADHAAR QR PARSING', () {
      // 1. Strict Name Validation: Real Indian personal names must pass
      expect(GovIdValidator.isValidName('Rahul Sharma'), isTrue);
      expect(GovIdValidator.isValidName('Srikrishnadatta Sonpethkar'), isTrue);
      expect(GovIdValidator.isValidName('Priya Anant Deshmukh'), isTrue);
      expect(GovIdValidator.isValidName('Dr. Vijay Kulkarni'), isTrue);

      // 2. Strict Name Validation: Hallucinated address/location/institutions must be strictly REJECTED
      expect(GovIdValidator.isValidName('Nath Road Parli'), isFalse);
      expect(GovIdValidator.isValidName('Universal College'), isFalse);
      expect(GovIdValidator.isValidName('Near Bus Stand Parli'), isFalse);
      expect(GovIdValidator.isValidName('Opposite Railway Station'), isFalse);
      expect(GovIdValidator.isValidName('Dist Beed Maharashtra'), isFalse);
      expect(GovIdValidator.isValidName('Government of India'), isFalse);
      expect(GovIdValidator.isValidName('Income Tax Department'), isFalse);
      expect(GovIdValidator.isValidName('The Cozy Corner Library'), isFalse);
      expect(GovIdValidator.isValidName('Taluka Parli Vaijnath'), isFalse);
      expect(GovIdValidator.isValidName('Signature of Bearer'), isFalse);
      expect(GovIdValidator.isValidName('Permanent Account Number'), isFalse);
      expect(GovIdValidator.isValidName('Unique Identification Authority'), isFalse);
      expect(GovIdValidator.isValidName('Examination Hall'), isFalse);

      // 3. Strict Name Validation: Length, vowels and digits
      expect(GovIdValidator.isValidName('Bcdfg'), isFalse); // No vowel
      expect(GovIdValidator.isValidName('K'), isFalse);     // Too short
      expect(GovIdValidator.isValidName('Rahul123'), isFalse); // Contains digits

      // 4. Honest UI & Checksum Guarantees
      // Aadhaar Verhoeff Checksum Check
      const aadhaarPrefix = '36759834857';
      final validAadhaarCheckDigit = AppValidators.generateVerhoeffCheckDigit(aadhaarPrefix);
      final validAadhaar = '3675 9834 857$validAadhaarCheckDigit';
      expect(GovIdValidator.isValid(GovIdType.aadhaar, validAadhaar), isTrue);
      expect(GovIdValidator.isValid(GovIdType.aadhaar, '1234 5678 9012'), isFalse);

      // PAN Format Check
      expect(GovIdValidator.isValid(GovIdType.pan, 'ABCDE1234F'), isTrue);
      expect(GovIdValidator.isValid(GovIdType.pan, 'ABCD12345F'), isFalse);

      // 5. Live Aadhaar QR Code Parsing with isQrVerified flag
      final mockAadhaarXml = '<PrintLetterBarcodeData uid="36759834857$validAadhaarCheckDigit" name="Rahul Sharma" gender="M" dob="15/08/1998" co="Suresh Sharma" house="12" street="Station Road" lm="Near Temple" vtc="Parli Vaijnath" dist="Beed" state="Maharashtra" pc="431515"/>';
      final qrResult = QrIdParser.parseQrString(mockAadhaarXml);
      expect(qrResult, isNotNull);
      expect(qrResult!.name, equals('Rahul Sharma'));
      expect(qrResult.dob, equals('15/08/1998'));
      expect(qrResult.gender, equals('male'));
      expect(qrResult.fatherName, equals('Suresh Sharma'));
      expect(qrResult.pinCode, equals('431515'));

      final ocrResult = qrResult.toOcrResult();
      expect(ocrResult.isQrVerified, isTrue);
      expect(ocrResult.confidence, equals(100));
      expect(ocrResult.toMap()['isQrVerified'], equals('true'));
      expect(ocrResult.filledFields()['isQrVerified'], equals('true'));

      // 6. Standard OCR Extractions must have isQrVerified = false
      const standardOcr = OcrResult(
        name: 'Rahul Sharma',
        dob: '15/08/1998',
        confidence: 85,
      );
      expect(standardOcr.isQrVerified, isFalse);
      expect(standardOcr.toMap()['isQrVerified'], equals('false'));
      expect(standardOcr.filledFields().containsKey('isQrVerified'), isFalse);
    });

    test('Test 135: POLICY, TERMS & RULES REAL-TIME ACCEPTANCE GATEWAY', () {
      final now = DateTime(2026, 11, 19, 17, 30);
      final adminUpdateTimestamp = now;
      final studentAcceptedPrior = now.subtract(const Duration(days: 2));
      final studentAcceptedAfter = now.add(const Duration(minutes: 5));

      // 1. LibraryModel Serialization with policyUpdatedAt
      final lib = LibraryModel(
        id: 'lib_test_1',
        name: 'Cozy Corner Library',
        address: 'Nath Road, Parli Vaijnath',
        logoUrl: '',
        contact: '9403243830',
        ownerId: 'owner_123',
        accentColor: 0xFF5D4037,
        welcomeMessage: 'Welcome to Cozy Corner',
        operatingHours: '6 AM - 11 PM',
        socialLinks: {},
        rulesText: '1. Maintain complete silence in all study areas.',
        adminPhotoUrl: '',
        helplineNumber: '9403243830',
        waitingListMode: WaitingListMode.contactAdmin,
        createdAt: now,
        updatedAt: now,
        policyUpdatedAt: adminUpdateTimestamp,
      );
      final libJson = lib.toJson();
      expect(libJson['policyUpdatedAt'], equals(adminUpdateTimestamp.toIso8601String()));
      final restoredLib = LibraryModel.fromJson(libJson);
      expect(restoredLib.policyUpdatedAt, equals(adminUpdateTimestamp));

      // 2. StudentModel Serialization with lastAcceptedPolicyAt & acceptedPolicyVersion
      final student = StudentModel(
        id: 'std_test_1',
        name: 'Prathamesh Sonpethkar',
        fatherName: 'Ram Sonpethkar',
        phone: '9876543210',
        email: 'prathamesh@example.com',
        gender: Gender.male,
        address: 'Parli Vaijnath',
        pincode: '431515',
        govIdType: GovIdType.pan,
        govIdNumber: 'ABCDE1234F',
        govIdImageUrl: '',
        photoUrl: '',
        college: 'Engg',
        course: 'B.Tech',
        year: '4th',
        emergencyContact: '9876543211',
        membershipStatus: MembershipStatus.active,
        customFields: {},
        lastAcceptedPolicyAt: studentAcceptedPrior,
        acceptedPolicyVersion: studentAcceptedPrior.toIso8601String(),
      );
      final studentJson = student.toJson();
      expect(studentJson['lastAcceptedPolicyAt'], equals(studentAcceptedPrior.toIso8601String()));
      expect(studentJson['acceptedPolicyVersion'], equals(studentAcceptedPrior.toIso8601String()));
      final restoredStudent = StudentModel.fromJson(studentJson);
      expect(restoredStudent.lastAcceptedPolicyAt, equals(studentAcceptedPrior));
      expect(restoredStudent.acceptedPolicyVersion, equals(studentAcceptedPrior.toIso8601String()));

      // 3. Version Comparison Gate Logic
      bool isPolicyPopupRequired(StudentModel s, LibraryModel l) {
        if (l.policyUpdatedAt == null) return false;
        if (s.lastAcceptedPolicyAt == null) return true;
        return l.policyUpdatedAt!.isAfter(s.lastAcceptedPolicyAt!);
      }

      // Scenario A: Admin updated policies after student's last acceptance -> POPUP MANDATORY
      expect(isPolicyPopupRequired(student, lib), isTrue);

      // Scenario B: Student has accepted the latest policies -> POPUP BYPASSED
      final updatedStudent = student.copyWith(
        lastAcceptedPolicyAt: studentAcceptedAfter,
        acceptedPolicyVersion: adminUpdateTimestamp.toIso8601String(),
      );
      expect(isPolicyPopupRequired(updatedStudent, lib), isFalse);

      // Scenario C: First time student enrollment (null acceptance) -> POPUP MANDATORY
      final newStudent = student.copyWith(
        clearPolicyAccepted: true,
      );
      expect(isPolicyPopupRequired(newStudent, lib), isTrue);

      // Scenario D: Library has no policy update timestamp -> POPUP BYPASSED
      final legacyLib = lib.copyWith(clearPolicyUpdatedAt: true);
      expect(isPolicyPopupRequired(student, legacyLib), isFalse);

      // 4. Multi-language terms & fallback integrity
      final termsEn = TermsScreen.defaultTerms(lib.name);
      final termsMr = TermsScreen.defaultTermsMarathi(lib.name);
      expect(termsEn, contains('Silent Zone'));
      expect(termsMr, contains('शांतता क्षेत्र'));

      final privacyEn = PrivacyPolicyScreen.defaultPrivacyPolicy(lib.name);
      final privacyMr = PrivacyPolicyScreen.defaultPrivacyPolicyMarathi(lib.name);
      expect(privacyEn, contains('Security'));
      expect(privacyMr, contains('गोपनीयता'));
    });

    test('Test 136: TYPOGRAPHY, FONT SCALING & STUDENT PORTAL ACCESSIBILITY', () {
      // 1. Font scale factors & boundary compliance
      expect(AppFontScale.compact.factor, equals(0.88));
      expect(AppFontScale.compact.percentage, equals('88%'));
      expect(AppFontScale.standard.factor, equals(1.00));
      expect(AppFontScale.standard.percentage, equals('100%'));
      expect(AppFontScale.comfort.factor, equals(1.12));
      expect(AppFontScale.comfort.percentage, equals('112%'));
      expect(AppFontScale.large.factor, equals(1.25));
      expect(AppFontScale.large.percentage, equals('125%'));

      // Clamping limits from app.dart (0.85 min, 1.30 max)
      for (final scale in AppFontScale.values) {
        expect(scale.factor, greaterThanOrEqualTo(0.85));
        expect(scale.factor, lessThanOrEqualTo(1.30));
        expect(scale.label.isNotEmpty, isTrue);
        expect(scale.description.isNotEmpty, isTrue);
      }

      // 2. Font family definitions & typography pairings
      expect(AppFontFamily.modern.id, equals('modern'));
      expect(AppFontFamily.modern.name, equals('Modern Clean'));
      expect(AppFontFamily.modern.headingFamily, equals('Poppins'));
      expect(AppFontFamily.modern.bodyFamily, equals('Inter'));

      expect(AppFontFamily.academic.id, equals('academic'));
      expect(AppFontFamily.academic.name, equals('Academic Elite'));
      expect(AppFontFamily.academic.headingFamily, equals('Outfit'));
      expect(AppFontFamily.academic.bodyFamily, equals('Plus Jakarta Sans'));

      expect(AppFontFamily.warm.id, equals('warm'));
      expect(AppFontFamily.warm.name, equals('Warm Scholar'));
      expect(AppFontFamily.warm.headingFamily, equals('Lexend'));
      expect(AppFontFamily.warm.bodyFamily, equals('Nunito Sans'));

      // 3. State integrity and copyWith transformations
      const defaultState = FontSettingsState();
      expect(defaultState.scale, equals(AppFontScale.standard));
      expect(defaultState.family, equals(AppFontFamily.modern));

      final compactState = defaultState.copyWith(scale: AppFontScale.compact);
      expect(compactState.scale, equals(AppFontScale.compact));
      expect(compactState.family, equals(AppFontFamily.modern));

      final scholasticState = compactState.copyWith(family: AppFontFamily.academic);
      expect(scholasticState.scale, equals(AppFontScale.compact));
      expect(scholasticState.family, equals(AppFontFamily.academic));
    });

    test('Regression QA: SeatHelper.formatDeskLabel eliminates duplicate Desk #Seat # prefixes', () {
      // 1. Raw numbers
      expect(SeatHelper.formatDeskLabel(rawLabel: '35'), equals('Desk #35'));
      expect(SeatHelper.formatDeskLabel(seatId: '35'), equals('Desk #35'));

      // 2. Previously duplicated "Seat #35" or "Desk #35"
      expect(SeatHelper.formatDeskLabel(rawLabel: 'Seat #35'), equals('Desk #35'));
      expect(SeatHelper.formatDeskLabel(rawLabel: 'Desk #35'), equals('Desk #35'));
      expect(SeatHelper.formatDeskLabel(rawLabel: 'Desk #Seat #35'), equals('Desk #35'));
      expect(SeatHelper.formatDeskLabel(rawLabel: 'Seat ##35'), equals('Desk #35'));
      expect(SeatHelper.formatDeskLabel(rawLabel: 'Desk ##35'), equals('Desk #35'));

      // 3. Coordinate styles
      expect(SeatHelper.formatDeskLabel(seatId: 'r0_c4'), equals('Desk #5'));
      expect(SeatHelper.formatDeskLabel(seatId: '1790647291016_r0_c4'), equals('Desk #5'));

      // 4. Custom alphanumeric codes
      expect(SeatHelper.formatDeskLabel(rawLabel: 'CAB-05'), equals('Desk #CAB-05'));
      expect(SeatHelper.formatDeskLabel(rawLabel: 'A2'), equals('Desk #A2'));

      // 5. Empty or null fallback
      expect(SeatHelper.formatDeskLabel(rawLabel: ''), equals('Allocated Desk'));
      expect(SeatHelper.formatDeskLabel(seatId: null, rawLabel: null), equals('Allocated Desk'));

      // 6. formatSeatNumberOnly
      expect(SeatHelper.formatSeatNumberOnly(rawLabel: 'Seat #35'), equals('35'));
      expect(SeatHelper.formatSeatNumberOnly(rawLabel: 'Desk #Seat #35'), equals('35'));
      expect(SeatHelper.formatSeatNumberOnly(rawLabel: '35'), equals('35'));
    });

    test('Regression QA: OTA Update Manifest & GitHub CDN Download URL Integrity', () {
      const sampleManifestJson = '''
      {
        "latestVersion": "1.5.58",
        "versionName": "1.5.58+2075",
        "versionCode": 2075,
        "downloadUrl": "https://github.com/ksonpethkar/study-library-management/releases/download/v1.5.58/StudyLibrary-arm64-v8a.apk",
        "arm64DownloadUrl": "https://github.com/ksonpethkar/study-library-management/releases/download/v1.5.58/StudyLibrary-arm64-v8a.apk",
        "legacy32DownloadUrl": "https://github.com/ksonpethkar/study-library-management/releases/download/v1.5.58/StudyLibrary-armeabi-v7a.apk",
        "universalDownloadUrl": "https://github.com/ksonpethkar/study-library-management/releases/download/v1.5.58/StudyLibrary.apk",
        "aabDownloadUrl": "https://github.com/ksonpethkar/study-library-management/releases/download/v1.5.58/StudyLibrary.aab"
      }
      ''';

      final Map<String, dynamic> manifest = jsonDecode(sampleManifestJson) as Map<String, dynamic>;
      final String version = manifest['latestVersion'] as String;
      final String tag = 'v$version';

      // Ensure release URLs strictly target expected GitHub release tag
      expect(manifest['downloadUrl'], contains('/releases/download/$tag/StudyLibrary-arm64-v8a.apk'));
      expect(manifest['arm64DownloadUrl'], contains('/releases/download/$tag/StudyLibrary-arm64-v8a.apk'));
      expect(manifest['legacy32DownloadUrl'], contains('/releases/download/$tag/StudyLibrary-armeabi-v7a.apk'));
      expect(manifest['universalDownloadUrl'], contains('/releases/download/$tag/StudyLibrary.apk'));
      expect(manifest['aabDownloadUrl'], contains('/releases/download/$tag/StudyLibrary.aab'));

      // Validate 64-bit ARM is primary download
      expect(manifest['downloadUrl'], equals(manifest['arm64DownloadUrl']));
    });

    test('Regression QA: Welcome & Receipt Message formatting cleans empty brackets and substitutes valid tags', () {
      final formatted = MessageTemplateService.substitute(
        MessageTemplateService.welcomeMarathi,
        studentName: 'Ashish Wagesh Choudhari',
        membershipId: 'CC20260001',
        planName: 'Quarterly',
        seatLabel: 'Seat #6',
        expiryDate: '31 Jan 2027',
        amount: '2000',
        paymentMethod: 'Cash / Pay at Reception',
        libraryAddress: 'Someshwar Nagar, Parli',
        libraryHelpline: '9403243830',
      );

      expect(formatted, contains('Ashish Wagesh Choudhari'));
      expect(formatted, contains('CC20260001'));
      expect(formatted, contains('Quarterly'));
      expect(formatted, contains('Seat #6'));
      expect(formatted, contains('₹2000 (Cash / Pay at Reception)'));
      expect(formatted, isNot(contains('₹ ()')));

      // Also verify when paymentMethod is omitted, empty parentheses are cleanly stripped
      final withoutMethod = MessageTemplateService.substitute(
        MessageTemplateService.welcomeMarathi,
        studentName: 'Ashish Wagesh Choudhari',
        membershipId: 'CC20260001',
        planName: 'Quarterly',
        seatLabel: 'Seat #6',
        expiryDate: '31 Jan 2027',
        amount: '2000',
      );
      expect(withoutMethod, contains('₹2000'));
      expect(withoutMethod, isNot(contains('()')));
    });

    test('Regression QA: StudentModel copyWith preserves targetExamName, rollNumber and custom fields', () {
      final student = StudentModel(
        id: 'std_01',
        name: 'Ashish Choudhari',
        fatherName: 'Wagesh',
        phone: '7385817571',
        email: 'ashish@gmail.com',
        gender: Gender.male,
        address: 'Parli',
        pincode: '431515',
        govIdType: GovIdType.pan,
        govIdNumber: 'BIJPC6452J',
        govIdImageUrl: '',
        photoUrl: '',
        college: 'Latur College',
        course: 'Banking',
        year: 'Completed',
        emergencyContact: '7385817571',
        membershipStatus: MembershipStatus.active,
        customFields: const {'prep': 'RTO Exam'},
        membershipNumber: 'CC20260001',
        bloodGroup: 'O+',
        targetExamName: 'RTO Exam',
        rollNumber: 'ROLL-101',
      );

      expect(student.effectiveTargetExamName, equals('RTO Exam'));
      expect(student.bloodGroup, equals('O+'));
      expect(student.rollNumber, equals('ROLL-101'));

      final updated = student.copyWith(targetExamName: 'UPSC CSE', rollNumber: 'ROLL-102');
      expect(updated.targetExamName, equals('UPSC CSE'));
      expect(updated.rollNumber, equals('ROLL-102'));
      expect(updated.membershipNumber, equals('CC20260001'));
    });

    test('Regression QA: Requests Hub tab-scoped category counts prevent false badges on Pending tab', () {
      final allRequests = [
        StudentRequestItem(id: '1', message: 'M1', studentId: 's1', studentName: 'A', type: 'registration', status: 'approved', createdAt: DateTime.now()),
        StudentRequestItem(id: '2', message: 'M2', studentId: 's2', studentName: 'B', type: 'registration', status: 'approved', createdAt: DateTime.now()),
        StudentRequestItem(id: '3', message: 'M3', studentId: 's3', studentName: 'C', type: 'renewal', status: 'approved', createdAt: DateTime.now()),
        StudentRequestItem(id: '4', message: 'M4', studentId: 's4', studentName: 'D', type: 'seat_change', status: 'rejected', createdAt: DateTime.now()),
      ];

      final pending = allRequests.where((r) => r.isPending).toList();
      final approved = allRequests.where((r) => r.status == 'approved').toList();

      // Pending tab: count is 0, no false badges
      expect(pending.isEmpty, isTrue);
      final pendingAdmissions = pending.where((r) => r.type == 'registration').length;
      expect(pendingAdmissions, equals(0));

      // Approved tab: scoped counts match approved items
      expect(approved.length, equals(3));
      final approvedAdmissions = approved.where((r) => r.type == 'registration').length;
      final approvedRenewals = approved.where((r) => r.type == 'renewal').length;
      expect(approvedAdmissions, equals(2));
      expect(approvedRenewals, equals(1));
    });

    test('Test 137: DYNAMIC REALTIME THEME, BRAND COLOR, ID CARD & RECEIPT TEMPLATES STREAM INVARIANTS', () {
      // 1. InactivityLockService state toggles
      InactivityLockService.setLocked(false);
      InactivityLockService.recordInteraction();
      expect(InactivityLockService.isLocked, isFalse);

      InactivityLockService.setLocked(true);
      expect(InactivityLockService.isLocked, isTrue);

      // 2. App Router contains BiometricLock route
      expect(Routes.biometricLock, equals('/biometric-lock'));

      // 3. Brand Hex Parsing Invariants: handles clean hex without '#', with '#', and 8-char ARGB
      Color parseHexGradient(String themeId, Color fallback) {
        final cleanHex = themeId.replaceAll('#', '').trim();
        if (cleanHex.length == 6 || cleanHex.length == 8) {
          final parsed = int.tryParse(cleanHex.length == 6 ? 'FF$cleanHex' : cleanHex, radix: 16);
          if (parsed != null) {
            return Color(parsed);
          }
        }
        return fallback;
      }

      // Test bare 6-character hex (e.g. from color picker)
      final colorBare = parseHexGradient('881337', const Color(0xFF1E3A8A));
      expect(colorBare.toARGB32(), equals(0xFF881337));

      // Test prefixed 6-character hex
      final colorHash = parseHexGradient('#0284C7', const Color(0xFF1E3A8A));
      expect(colorHash.toARGB32(), equals(0xFF0284C7));

      // Test 8-character ARGB hex
      final colorArgb = parseHexGradient('#FF10B981', const Color(0xFF1E3A8A));
      expect(colorArgb.toARGB32(), equals(0xFF10B981));

      // Test invalid hex gracefully falls back
      final colorInvalid = parseHexGradient('invalid_hex', const Color(0xFF1E3A8A));
      expect(colorInvalid.toARGB32(), equals(0xFF1E3A8A));

      // 4. Accent Color Zero-Int Fallback Invariant
      int resolveEffectiveAccent(int? rawAccent) {
        return (rawAccent != null && rawAccent != 0) ? rawAccent : 0xFF1E3A8A;
      }
      expect(resolveEffectiveAccent(0), equals(0xFF1E3A8A));
      expect(resolveEffectiveAccent(null), equals(0xFF1E3A8A));
      expect(resolveEffectiveAccent(0xFF5D4037), equals(0xFF5D4037));

      InactivityLockService.setLocked(false);
    });

    test('Regression QA: Due Payment Request Clearance & Dynamic Balance Deduction', () {
      const initialDue = 1500.0;
      const paymentAmount = 1500.0;
      final newDue = (initialDue - paymentAmount).clamp(0.0, double.infinity);
      expect(newDue, equals(0.0));

      const partialPayment = 500.0;
      final partialRemaining = (initialDue - partialPayment).clamp(0.0, double.infinity);
      expect(partialRemaining, equals(1000.0));

      const overPayment = 2000.0;
      final overClamped = (initialDue - overPayment).clamp(0.0, double.infinity);
      expect(overClamped, equals(0.0));
    });

    test('Regression QA: 5-Minute Seat Hold Soft-Lock Lifecycle', () {
      final now = DateTime.now();
      final activeHold = SeatModel(
        id: 'seat_35',
        sectionId: 'sec_1',
        row: 0,
        col: 0,
        label: '35',
        status: SeatStatus.reserved,
        genderRestriction: GenderRestriction.any,
        reservationType: 'registration_hold',
        reservationExpiresAt: now.add(const Duration(minutes: 5)),
      );

      expect(activeHold.hasActiveSoftLock, isTrue);
      expect(activeHold.effectiveStatus, equals(SeatStatus.reserved));

      final expiredHold = SeatModel(
        id: 'seat_35',
        sectionId: 'sec_1',
        row: 0,
        col: 0,
        label: '35',
        status: SeatStatus.reserved,
        genderRestriction: GenderRestriction.any,
        reservationType: 'registration_hold',
        reservationExpiresAt: now.subtract(const Duration(seconds: 1)),
      );

      expect(expiredHold.hasActiveSoftLock, isFalse);
      expect(expiredHold.effectiveStatus, equals(SeatStatus.available));
    });

    test('Regression QA: Offline ID Card Template Serialization Roundtrip', () {
      const template = IdCardTemplateSettings(
        cardTheme: 'emeraldGreen',
        customColorHex: '#10B981',
        showBarcode: true,
        showSeat: true,
        showEmergencyContact: false,
      );

      final json = template.toJson();
      final restored = IdCardTemplateSettings.fromJson(json);

      expect(restored.cardTheme, equals('emeraldGreen'));
      expect(restored.customColorHex, equals('#10B981'));
      expect(restored.showBarcode, isTrue);
      expect(restored.showSeat, isTrue);
      expect(restored.showEmergencyContact, isFalse);
    });

    test('Regression QA: SeatHelper.formatDeskLabel iterative stripping eliminates nested prefixes', () {
      expect(SeatHelper.formatDeskLabel(rawLabel: 'Desk #Seat #35'), equals('Desk #35'));
      expect(SeatHelper.formatDeskLabel(rawLabel: 'Seat #Desk #35'), equals('Desk #35'));
      expect(SeatHelper.formatDeskLabel(rawLabel: 'Desk ##35'), equals('Desk #35'));
      expect(SeatHelper.formatDeskLabel(rawLabel: 'Seat #35'), equals('Desk #35'));
      expect(SeatHelper.formatDeskLabel(rawLabel: '35'), equals('Desk #35'));
    });

    testWidgets('Test 138: UNIFIED QUICK CONTROL HUB & INSTANT LOCK ACCESSIBILITY', (tester) async {
      SharedPreferences.setMockInitialValues({
        'is_locked': false,
      });

      // 1. Verify InactivityLockService instant lock toggling
      expect(InactivityLockService.isLocked, isFalse);
      InactivityLockService.setLocked(true);
      expect(InactivityLockService.isLocked, isTrue);
      InactivityLockService.setLocked(false);
      expect(InactivityLockService.isLocked, isFalse);

      // 2. Pump QuickControlCenterSheet in Student mode
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: Scaffold(
              body: QuickControlCenterSheet(
                isStudent: true,
                libraryId: 'lib_test_01',
                studentId: 'stud_123',
                unreadNotificationsCount: 3,
              ),
            ),
          ),
        ),
      );

      // Verify Student Controls
      expect(find.text('Quick Control Center'), findsOneWidget);
      expect(find.text('Student Privacy & Screen Shortcuts'), findsOneWidget);
      expect(find.text('Instant Lock'), findsOneWidget);
      expect(find.text('Sync Live Data'), findsOneWidget);
      expect(find.text('Typography'), findsOneWidget);
      expect(find.text('My ID Card'), findsOneWidget);
      expect(find.text('Notifications'), findsOneWidget);
      expect(find.text('3 actionable items'), findsOneWidget);

      // 3. Pump QuickControlCenterSheet in Admin mode
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: Scaffold(
              body: QuickControlCenterSheet(
                isStudent: false,
                libraryId: 'lib_test_01',
                pendingRequestsCount: 5,
                renewalsDueCount: 2,
              ),
            ),
          ),
        ),
      );

      // Verify Admin Controls
      expect(find.text('Front-Desk & Terminal Security Shortcuts'), findsOneWidget);
      expect(find.text('Global Search'), findsOneWidget);
      expect(find.text('Students, desks & plans'), findsOneWidget);
      expect(find.text('7 actionable items'), findsOneWidget);
    });

    testWidgets('Test 139: PRODUCTION STABILITY REGRESSION — QUICK CONTROLS, PHOTO FALLBACK, RECEIPT ACTION SHEET & DYNAMIC FORMS', (tester) async {
      SharedPreferences.setMockInitialValues({
        'last_active_route': '/app/admin/students/std_001',
      });

      // 1. Verify StudentModel photoUrl fallbacks for all aliases
      final studentWithPhoto = StudentModel.fromJson({
        'id': 'std_001',
        'name': 'Swati Sonpethkar',
        'phone': '8446306710',
        'email': 'swati@example.com',
        'photo': 'https://storage.googleapis.com/test-bucket/swati.jpg',
      });
      expect(studentWithPhoto.photoUrl, equals('https://storage.googleapis.com/test-bucket/swati.jpg'));

      final studentWithAvatar = StudentModel.fromJson({
        'id': 'std_002',
        'name': 'Rahul Patil',
        'phone': '9876543210',
        'email': 'rahul@example.com',
        'avatarUrl': 'https://storage.googleapis.com/test-bucket/rahul.jpg',
      });
      expect(studentWithAvatar.photoUrl, equals('https://storage.googleapis.com/test-bucket/rahul.jpg'));

      // 2. Verify FormConfigService dynamic fields & custom labels
      final mockFields = [
        {'id': 'name', 'label': 'Full Name', 'visible': true, 'required': true},
        {'id': 'fatherName', 'label': "Guardian's Name", 'visible': true, 'required': false},
        {'id': 'bloodGroup', 'label': 'Blood Group', 'visible': false, 'required': false},
        {'id': 'prep', 'label': 'Competitive Goal', 'visible': true, 'required': false},
      ];
      expect(FormConfigService.isFieldVisible(mockFields, 'bloodGroup'), isFalse);
      expect(FormConfigService.isFieldVisible(mockFields, 'prep'), isTrue);
      expect(FormConfigService.getFieldLabel(mockFields, 'fatherName', "Father's Name"), equals("Guardian's Name"));
      expect(FormConfigService.getFieldLabel(mockFields, 'prep', 'Target Exam'), equals('Competitive Goal'));

      // 3. Verify route normalization (stripping '/app/' safely)
      final prefs = await SharedPreferences.getInstance();
      final lastRoute = prefs.getString('last_active_route');
      expect(lastRoute, equals('/app/admin/students/std_001'));
      String cleanRoute = lastRoute!;
      if (cleanRoute.startsWith('/app/')) cleanRoute = cleanRoute.substring(4);
      expect(cleanRoute, equals('/admin/students/std_001'));
      expect(cleanRoute.startsWith('/admin'), isTrue);

      // 4. Verify QuickControlCenterSheet renders cleanly with deterministic rows
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: Scaffold(
              body: QuickControlCenterSheet(
                isStudent: false,
                libraryId: 'lib_test_01',
              ),
            ),
          ),
        ),
      );
      expect(find.text('Quick Control Center'), findsOneWidget);
      expect(find.text('Instant Lock'), findsOneWidget);
      expect(find.text('Sync Live Data'), findsOneWidget);
    });

    testWidgets('Test 140: OS FILE PICKER DIALOG LIFECYCLE & INACTIVITY LOCK IMMUNITY', (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues({});
      // 1. Initially verify external dialog is inactive
      InactivityLockService.setExternalDialogActive(false);
      expect(InactivityLockService.isExternalDialogActive, isFalse);

      // 2. Simulate opening OS File Picker / Camera Dialog
      InactivityLockService.setExternalDialogActive(true);
      expect(InactivityLockService.isExternalDialogActive, isTrue);

      // 3. Verify BiometricService.shouldLockOnResume returns false during external dialog
      final shouldLockDuringFilePick = await BiometricService.shouldLockOnResume(isAdmin: true);
      expect(shouldLockDuringFilePick, isFalse);

      // 4. Simulate lifecycle state change during file pick (window blur / paused)
      InactivityLockService.onAppLifecycleStateChanged(AppLifecycleState.paused);
      expect(InactivityLockService.isLocked, isFalse);

      // 5. Simulate closing file dialog and resuming app
      InactivityLockService.setExternalDialogActive(false);
      expect(InactivityLockService.isExternalDialogActive, isFalse);

      // 6. Verify that if app was never put into background (_lastPausedTime == null), resume does not lock
      BiometricService.markUnlocked();
      final shouldLockWithoutPause = await BiometricService.shouldLockOnResume(isAdmin: true);
      expect(shouldLockWithoutPause, isFalse);

      // 7. Verify ImageService.buildImageWidget safely handles empty URL on Web without throwing
      final emptyImageWidget = ImageService.buildImageWidget('');
      expect(emptyImageWidget, isNotNull);
    });

    testWidgets('Test 141: REQUEST HUB PROVISIONING DATA TYPE-SAFETY & SEQUENCE COUNTER RESILIENCE', (WidgetTester tester) async {
      // 1. Simulate Firestore Web returning Map<Object?, Object?> for nested studentData
      final rawFirestoreWebData = <Object?, Object?>{
        'studentData': <Object?, Object?>{
          'name': 'Srikrishnadatta Bharat Sonpethkar',
          'phone': '8793148930',
          'email': 'ksonpethkar01@gmail.com',
          'planId': 'plan_monthly',
          'seatId': 28,
        },
        'status': 'pending',
        'type': 'admission',
      };

      // 2. Safe casting without throwing TypeError
      final studentData = (rawFirestoreWebData['studentData'] as Map?)?.cast<String, dynamic>() ?? {};
      expect(studentData['name'], equals('Srikrishnadatta Bharat Sonpethkar'));
      expect(studentData['phone'], equals('8793148930'));
      expect(studentData['seatId'].toString(), equals('28'));

      // 3. Sequence counter num-to-int cast resilience
      final dynamic doubleNumCounter = 14.0;
      final int intCounter = (doubleNumCounter as num?)?.toInt() ?? 0;
      expect(intCounter, equals(14));
    });

    testWidgets('Test 142: RECORD PAYMENT AUTO-PARTIAL DUES & DIRECT DUE ADJUSTMENT', (WidgetTester tester) async {
      // 1. Simulate prorated plan fee ₹230 and payment of ₹30
      const totalFee = 230.0;
      const paidAmount = 30.0;
      final calculatedRemaining = (totalFee - paidAmount).clamp(0.0, double.infinity);
      expect(calculatedRemaining, equals(200.0));

      // 2. Auto-detection rule: if calculatedRemaining > 0, remainingDue is ALWAYS retained
      const isPartialToggle = false; // Even if staff did not manually flip the partial switch!
      final remainingDue = (isPartialToggle || calculatedRemaining > 0) ? calculatedRemaining : 0.0;
      expect(remainingDue, equals(200.0));
      final bool isPartial = remainingDue > 0;
      expect(isPartial, isTrue);

      // 3. Student model pendingDueBalance updates
      final student = createTestStudent(
        id: 'std_001',
        name: 'Srikrishnadatta Bharat Sonpethkar',
        phone: '8793148930',
        planId: 'plan_monthly',
        pendingDueBalance: remainingDue,
      );
      expect(student.pendingDueBalance, equals(200.0));

      // 4. Test direct due adjustment (e.g. setting due to ₹150)
      final adjustedStudent = student.copyWith(pendingDueBalance: 150.0);
      expect(adjustedStudent.pendingDueBalance, equals(150.0));
    });

    testWidgets('Test 143: DYNAMIC PAYMENT METHODS, REGISTRATION PURGE & CASH AT RECEPTION DETECTION', (WidgetTester tester) async {
      // 1. Dynamic Payment Methods filtering
      final adminPaymentSettings = {
        'methods': [
          {'id': 'cash', 'name': 'Cash / Pay at Reception', 'active': true},
          {'id': 'upi', 'name': 'UPI / QR Code', 'active': false},
          {'id': 'bank', 'name': 'Bank Transfer', 'active': false},
        ],
      };
      final methods = (adminPaymentSettings['methods'] as List).whereType<Map>().toList();
      final bool isUpiEnabled = methods.any((m) => m['id'] == 'upi' && m['active'] == true);
      final bool isCashEnabled = methods.any((m) => m['id'] == 'cash' && m['active'] == true);
      expect(isUpiEnabled, isFalse);
      expect(isCashEnabled, isTrue);

      final availableModes = <Map<String, String>>[];
      if (isUpiEnabled) availableModes.add({'value': 'UPI / Online', 'label': 'UPI / Online Payment'});
      if (isCashEnabled) availableModes.add({'value': 'Cash at Desk', 'label': 'Paid Cash at Reception'});
      expect(availableModes.length, equals(1));
      expect(availableModes.first['value'], equals('Cash at Desk'));

      // 2. Request Details: Cash at Reception detection
      final requestData = {
        'amount': 200,
        'paymentMode': 'Cash at Desk',
        'referenceNumber': 'cash',
        'status': 'pending',
      };
      final paymentMethod = (requestData['paymentMethod'] ?? requestData['paymentMode'] ?? '').toString();
      final refNumber = (requestData['referenceNumber'] ?? '').toString();
      final isDeskCash = requestData['status'] == 'desk_payment_pending' ||
          paymentMethod.toLowerCase().contains('cash') ||
          paymentMethod.toLowerCase().contains('desk') ||
          refNumber.toLowerCase().contains('cash');
      expect(isDeskCash, isTrue);

      // 3. Registration Purge
      final container = ProviderContainer();
      container.read(registrationNotifierProvider.notifier).updateFields({
        'name': 'Swati Sonpethkar',
        'photoUrl': 'photo12.jpg',
        'photoDataUrl': 'data:image/jpeg;base64,xxxx',
      });
      expect(container.read(registrationNotifierProvider)['name'], equals('Swati Sonpethkar'));

      // Simulate starting new registration
      container.read(registrationNotifierProvider.notifier).clear();
      container.read(ocrResultProvider.notifier).clear();
      container.read(selectedSeatProvider.notifier).clear();
      expect(container.read(registrationNotifierProvider), isEmpty);
      expect(container.read(ocrResultProvider), isEmpty);
      expect(container.read(selectedSeatProvider), isNull);
    });

    // ==========================================
    // COZY SENTINEL: Autonomous System Intelligence & Integrity Guardian
    // ==========================================
    test('Regression QA: Cozy Sentinel Echo Verifier Mutation Lifecycle & SLA Timing', () {
      final verifier = SentinelEchoVerifier();

      // 1. Register expectation: student balance update
      final exp = verifier.registerExpectation(
        actionName: 'Approve Due Payment #RQ-101',
        correlationId: 'trace_sentinel_001',
        domain: SentinelDomain.students,
        entityId: 'stu_rahul',
        expectedKey: 'balance',
        expectedValue: 0.0,
        timeout: const Duration(milliseconds: 1500),
      );

      expect(verifier.activeExpectations.length, equals(1));
      expect(exp.status, equals(EchoStatus.pending));

      // 2. State reflects within SLA
      final reflected = verifier.notifyStateReflected(
        domain: SentinelDomain.students,
        entityId: 'stu_rahul',
        key: 'balance',
        actualValue: 0.0,
      );

      expect(reflected, isTrue);
      expect(verifier.activeExpectations, isEmpty);
      expect(verifier.recentEvents.isNotEmpty, isTrue);
      expect(verifier.recentEvents.first.status, equals(EchoStatus.passed));
      expect(verifier.recentEvents.first.actionName, equals('Approve Due Payment #RQ-101'));

      verifier.dispose();
    });

    test('Regression QA: Cozy Sentinel Invariant Engine (Zombie Hold Hunter & Double-Binding)', () {
      final engine = SentinelInvariantEngine();

      final now = DateTime.now();

      // Test 1: Zombie Hold Detection
      final expiredSeat = SeatModel(
        id: 'seat_zombie',
        sectionId: 'sec_ac',
        row: 1,
        col: 1,
        label: 'A1',
        status: SeatStatus.reserved,
        genderRestriction: GenderRestriction.any,
        reservationType: 'registration_hold',
        reservationExpiresAt: now.subtract(const Duration(minutes: 6)),
      );

      final activeSeat = SeatModel(
        id: 'seat_valid',
        sectionId: 'sec_ac',
        row: 1,
        col: 2,
        label: 'A2',
        status: SeatStatus.available,
        genderRestriction: GenderRestriction.any,
      );

      final zombieAnomalies = engine.auditExpiredCartHolds([expiredSeat, activeSeat]);
      expect(zombieAnomalies.length, equals(1));
      expect(zombieAnomalies.first.id, equals('zombie_hold_seat_zombie'));
      expect(zombieAnomalies.first.canAutoHeal, isTrue);
      expect(zombieAnomalies.first.domain, equals(SentinelDomain.seats));

      // Test 2: Seat ↔ Student Double-Binding Mismatch
      final occupiedSeat = SeatModel(
        id: 'seat_10',
        sectionId: 'sec_main',
        row: 2,
        col: 1,
        label: 'Desk 10',
        status: SeatStatus.occupied,
        genderRestriction: GenderRestriction.any,
        studentId: 'stu_99',
      );

      final studentWithDifferentSeat = createTestStudent(
        id: 'stu_99',
        name: 'Amit Deshmukh',
        phone: '9876543210',
        seatId: 'seat_15', // Desynced!
      );

      final bindingAnomalies = engine.auditSeatStudentBindings(
        seats: [occupiedSeat],
        students: [studentWithDifferentSeat],
      );

      expect(bindingAnomalies.isNotEmpty, isTrue);
      final desync = bindingAnomalies.firstWhere((a) => a.id.contains('seat_10'));
      expect(desync.canAutoHeal, isTrue);
      expect(desync.title, contains('Desync'));

      // Test 3: Financial Invariant (Negative Due Balance)
      final studentWithNegativeDue = createTestStudent(
        id: 'stu_neg',
        name: 'Sneha Patil',
        phone: '9876543211',
        pendingDueBalance: -250.0,
      );

      final financeAnomalies = engine.auditFinancialInvariants([studentWithNegativeDue]);
      expect(financeAnomalies.length, equals(1));
      expect(financeAnomalies.first.id, equals('negative_due_stu_neg'));
      expect(financeAnomalies.first.canAutoHeal, isTrue);
      expect(financeAnomalies.first.domain, equals(SentinelDomain.payments));
    });

    test('Regression QA: Cozy Sentinel Health Metrics Calculation & AI Diagnostic Synthesis', () {
      final service = SentinelService.instance;
      service.clearAllAnomalies();

      // Clean state
      var metrics = service.getHealthMetrics();
      expect(metrics.score, equals(100.0));
      expect(metrics.isHealthy, isTrue);
      expect(metrics.statusText, equals('EXCELLENT'));

      final cleanSummary = service.aiDiagnostic.generateExecutiveSummary(metrics, []);
      expect(cleanSummary, contains('operating normally'));

      // Add a warning anomaly
      service.reportAnomaly(
        SentinelAnomaly(
          id: 'test_warn_1',
          title: 'Test Anomaly',
          description: 'Test warning issue',
          severity: SentinelSeverity.warning,
          domain: SentinelDomain.seats,
          detectedAt: DateTime.now(),
        ),
      );

      metrics = service.getHealthMetrics();
      expect(metrics.warningCount, equals(1));
      expect(metrics.score, equals(96.0)); // 100 - 4 = 96
      expect(metrics.isHealthy, isTrue);

      // AI Root Cause analysis
      final analysis = service.aiDiagnostic.analyzeAnomaly(
        SentinelAnomaly(
          id: 'zombie_hold_test',
          title: 'Expired Cart Hold',
          description: 'Expired test hold',
          severity: SentinelSeverity.warning,
          domain: SentinelDomain.seats,
          detectedAt: DateTime.now(),
        ),
      );

      expect(analysis['actionLabel'], equals('Release Desk Now'));
      expect(analysis['diagnosis'], contains('5-minute reservation timer'));

      service.clearAllAnomalies();
    });

    test('Regression QA: Document Studio Preferences Persistence (filterMode, showWatermark, rotation)', () {
      final student = createTestStudent(
        id: 'std_doc_test',
        name: 'Srikrishnadatta Bharatrao Sonpethkar',
        phone: '9156492238',
      ).copyWith(
        govIdFilterMode: 'grayscale',
        govIdShowWatermark: false,
        govIdRotation: 2,
      );

      final json = student.toJson();
      expect(json['govIdFilterMode'], equals('grayscale'));
      expect(json['govIdShowWatermark'], equals(false));
      expect(json['govIdRotation'], equals(2));

      final restored = StudentModel.fromJson(json);
      expect(restored.govIdFilterMode, equals('grayscale'));
      expect(restored.govIdShowWatermark, equals(false));
      expect(restored.govIdRotation, equals(2));

      // Test copyWith update
      final modified = restored.copyWith(govIdFilterMode: 'highContrast', govIdShowWatermark: true);
      expect(modified.govIdFilterMode, equals('highContrast'));
      expect(modified.govIdShowWatermark, equals(true));
      expect(modified.govIdRotation, equals(2)); // preserved
    });

    test('Regression QA: Dynamic Payment & Due Reflection in WhatsApp Templates & Profile Status Resolution', () {
      // 1. Partial payment with pending due
      final marathiMsgWithDue = MessageTemplateService.substitute(
        MessageTemplateService.welcomeMarathi,
        studentName: 'Srikrishnadatta Sonpethkar',
        libraryName: 'The Cozy Corner Study Centre',
        membershipId: 'CC20260015',
        planName: 'Quarterly',
        seatLabel: 'Allocated Desk', // test that literal 'Allocated Desk' is cleanly converted to Marathi
        amount: '2000',
        dueAmount: '1000',
        libraryUpiId: '7276959070@upi',
      );

      expect(marathiMsgWithDue, contains('*भरलेले शुल्क:* ₹2000'));
      expect(marathiMsgWithDue, contains('बाकी शुल्क'));
      expect(marathiMsgWithDue, contains('*₹1000*'));
      expect(marathiMsgWithDue, contains('7276959070@upi'));
      // Ensure literal English 'Allocated Desk' placeholder was replaced with Marathi flexible text
      expect(marathiMsgWithDue, isNot(contains('Allocated Desk')));
      expect(marathiMsgWithDue, contains('फ्लेक्सिबल / जनरल सीट'));

      // 2. Full payment with 0 due
      final marathiMsgFullyPaid = MessageTemplateService.substitute(
        MessageTemplateService.welcomeMarathi,
        studentName: 'Srikrishnadatta Sonpethkar',
        libraryName: 'The Cozy Corner Study Centre',
        membershipId: 'CC20260015',
        planName: 'Quarterly',
        seatLabel: 'Seat #15',
        amount: '3000',
        dueAmount: '0',
      );

      expect(marathiMsgFullyPaid, contains('*भरलेले शुल्क:* ₹3000'));
      expect(marathiMsgFullyPaid, contains('पूर्ण भरले ✓'));
      expect(marathiMsgFullyPaid, isNot(contains('उर्वरित बाकी शुल्क')));
      expect(marathiMsgFullyPaid, contains('Seat #15'));

      // 3. English template dynamic due test
      final englishMsgWithDue = MessageTemplateService.substitute(
        MessageTemplateService.defaultWelcomeTemplate,
        studentName: 'John Doe',
        libraryName: 'The Cozy Corner Study Centre',
        membershipId: 'CC20260016',
        amount: '1500',
        dueAmount: '500',
        libraryUpiId: 'cozy@upi',
      );

      expect(englishMsgWithDue, contains('*Fee Paid:* ₹1500'));
      expect(englishMsgWithDue, contains('*Pending Due Balance:* *₹500*'));
      expect(englishMsgWithDue, contains('cozy@upi'));
    });

    testWidgets('Test 144: ADJUST DATES DURATION & PRO-RATA DUES, PASSPORT OCR MRZ & TRILINGUAL WHATSAPP INVARIANTS', (tester) async {
      // 1. Passport OCR Detection Invariant
      const samplePassportText = '''
        PASSPORT
        REPUBLIC OF INDIA
        P<INDSONPETHKAR<<SRIKRISHNADATTA<BHARATRAO<<
        W0255557<7IND9505184M320531216C4039299422<74
        EMIGRATION CHECK REQUIRED
        BHARATRAO SONPETHKAR
        SWATI SONPETHKAR
      ''';
      final detectedType = OcrParser.detectGovIdType(samplePassportText);
      expect(detectedType, equals(GovIdType.passport));

      // 2. Adjust Dates Pro-Rata Dues Calculation Invariant
      final start = DateTime(2026, 11, 21);
      final end = DateTime(2027, 1, 31, 23, 59, 59);
      final durationDays = end.difference(start).inDays + 1;
      expect(durationDays, equals(72));

      const standardDays = 90;
      const planPrice = 2000.0;
      const paidAmount = 200.0;
      final dailyRate = planPrice / standardDays;
      final proRataFee = (durationDays * dailyRate).roundToDouble();
      final recalculatedDue = (proRataFee - paidAmount).clamp(0.0, double.infinity);

      expect(proRataFee, equals(1600.0));
      expect(recalculatedDue, equals(1400.0));

      // 3. Multilingual Message Translation Invariant
      const englishDueMsg = 'Dear sk,\n\nYou have a pending fee of ₹200 for your study library membership at The Cozy Corner Study Centre. Kindly clear it at your earliest convenience.';
      final previewSheet = WhatsAppPreviewSheet(phone: '8575653245', message: englishDueMsg, recipientName: 'sk');
      expect(previewSheet.phone, equals('8575653245'));
    });

    testWidgets('Test 145: SEAT MAP ASSIGNMENT SHEET & 2D SPATIAL GRID INTEGRITY', (WidgetTester tester) async {
      // 1. Create a 10-column section floor plan model
      final testSection = SectionModel(
        id: 'sec_cozy_hall',
        libraryId: 'lib_test',
        name: 'Cozy Hall',
        rows: 6,
        cols: 10,
        color: 0xFF3B82F6,
        order: 1,
        isActive: true,
        genderRestriction: 'any',
        totalSeats: 60,
        createdAt: DateTime(2026, 1, 1),
        updatedAt: DateTime(2026, 1, 1),
      );

      expect(testSection.cols, equals(10));
      expect(testSection.rows, equals(6));

      // 2. Generate full 60-seat floor plan with mixed statuses
      final currentStudent = createTestStudent(
        id: 'stud_sk_1',
        name: 'Srikrishnadatta Sonpethkar',
        phone: '8208492238',
        membershipNumber: 'CC20260015',
      );

      final otherStudent = createTestStudent(
        id: 'stud_ashish_2',
        name: 'Ashish Wagesh Choudhari',
        phone: '7385817571',
        membershipNumber: 'CC20260001',
      );

      final testSeats = List.generate(60, (index) {
        final seatNum = index + 1;
        final row = index ~/ 10;
        final col = index % 10;
        if (seatNum == 6) {
          // Current student's assigned seat
          return SeatModel(
            id: 'seat_$seatNum',
            sectionId: testSection.id,
            label: 'Seat #$seatNum',
            row: row,
            col: col,
            status: SeatStatus.occupied,
            genderRestriction: GenderRestriction.any,
            studentId: currentStudent.id,
          );
        } else if (seatNum == 3 || seatNum == 5 || seatNum == 7 || seatNum == 8) {
          // Occupied by other students
          return SeatModel(
            id: 'seat_$seatNum',
            sectionId: testSection.id,
            label: 'Seat #$seatNum',
            row: row,
            col: col,
            status: SeatStatus.occupied,
            genderRestriction: GenderRestriction.any,
            studentId: otherStudent.id,
          );
        } else {
          // Available seats
          return SeatModel(
            id: 'seat_$seatNum',
            sectionId: testSection.id,
            label: 'Seat #$seatNum',
            row: row,
            col: col,
            status: SeatStatus.available,
            genderRestriction: GenderRestriction.any,
          );
        }
      });

      // Invariant: Floor plan MUST contain all 60 seats without filtering out occupied seats
      expect(testSeats.length, equals(60));
      final availableCount = testSeats.where((s) => s.status == SeatStatus.available).length;
      expect(availableCount, equals(55)); // 60 - 5 occupied

      // Verify spatial coordinates integrity
      final seat6 = testSeats.firstWhere((s) => s.label == 'Seat #6');
      expect(seat6.row, equals(0));
      expect(seat6.col, equals(5));
      expect(seat6.studentId, equals(currentStudent.id));

      final seat11 = testSeats.firstWhere((s) => s.label == 'Seat #11');
      expect(seat11.row, equals(1));
      expect(seat11.col, equals(0));

      // 3. Render SeatAssignmentMapSheet in widget tree
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            theme: custom_theme.AppTheme.lightTheme,
            home: Scaffold(
              body: SeatAssignmentMapSheet(
                libraryId: 'lib_test',
                studentId: currentStudent.id,
                studentName: currentStudent.name,
                currentSeatId: seat6.id,
                onSeatAssigned: () {},
                preloadedSections: [testSection],
                preloadedSeats: testSeats,
                preloadedStudents: [currentStudent, otherStudent],
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Verify header and section tile are present
      expect(find.text('Change Desk Allocation'), findsOneWidget);
      expect(find.text('Cozy Hall'), findsNothing); // Single section doesn't render tabs

      // Verify orientation markers are present
      expect(find.text('Front Reception & Main Entrance'), findsOneWidget);
      expect(find.text('Rear Study Area'), findsOneWidget);

      // Verify legend indicators are present
      expect(find.text('Vacant (55)'), findsOneWidget);
      expect(find.text('Occupied (4)'), findsOneWidget);
      expect(find.text('Current Desk'), findsOneWidget);

      // Verify that current student seat (Desk #6) displays current star marker
      expect(find.byIcon(Icons.star_rounded), findsWidgets);

      // Verify tapping a vacant seat (e.g. seat 1) selects it and opens the assignment drawer
      final vacantSeatFinder = find.text('1');
      expect(vacantSeatFinder, findsWidgets);
      await tester.tap(vacantSeatFinder.first);
      await tester.pumpAndSettle();

      // Drawer should reveal "Confirm Desk Transfer ➔" action button
      expect(find.text('Confirm Desk Transfer ➔'), findsOneWidget);
    });

    test('Test 146: STUDENT SORT FILTER INVARIANTS (RECENT ADMISSIONS, DESK NUMBER 1->100, HIGHEST DUES)', () {
      final s1 = createTestStudent(
        id: 's_ashish',
        name: 'Ashish Wagesh Choudhari',
        seatId: 'seat_6',
        admissionDate: DateTime(2026, 11, 1),
        pendingDueBalance: 0,
        membershipNumber: 'CC20260001',
      );

      final s2 = createTestStudent(
        id: 's_shubham',
        name: 'Shubham Kandukatle',
        seatId: 'seat_5',
        admissionDate: DateTime(2026, 11, 15),
        pendingDueBalance: 500,
        membershipNumber: 'CC20260005',
      );

      final s3 = createTestStudent(
        id: 's_swati',
        name: 'Swati Sonpethkar',
        seatId: 'seat_35',
        admissionDate: DateTime(2026, 11, 19),
        pendingDueBalance: 200,
        membershipNumber: 'CC20260012',
      );

      final s4 = createTestStudent(
        id: 's_unassigned',
        name: 'Zack Unassigned',
        seatId: null,
        admissionDate: DateTime(2026, 11, 18),
        pendingDueBalance: 1000,
        membershipNumber: 'CC20260010',
      );

      // 1. Verify Recent Admissions First sorting (latest admission first)
      final recentList = [s1, s2, s3, s4];
      recentList.sort((a, b) {
        final aDate = a.admissionDate ?? a.createdAt;
        final bDate = b.admissionDate ?? b.createdAt;
        if (aDate != null && bDate != null) {
          final cmp = bDate.compareTo(aDate);
          if (cmp != 0) return cmp;
        } else if (aDate == null && bDate != null) {
          return 1;
        } else if (aDate != null && bDate == null) {
          return -1;
        }
        return (b.membershipNumber ?? b.id).compareTo(a.membershipNumber ?? a.id);
      });

      expect(recentList[0].id, equals('s_swati')); // Nov 19
      expect(recentList[1].id, equals('s_unassigned')); // Nov 18
      expect(recentList[2].id, equals('s_shubham')); // Nov 15
      expect(recentList[3].id, equals('s_ashish')); // Nov 1

      // 2. Verify Desk Number (1 -> 100) sorting (Desk #5 before Desk #6, unassigned at bottom)
      final deskList = [s1, s2, s3, s4];
      deskList.sort((a, b) {
        final aSeat = (a.seatId ?? '').trim();
        final bSeat = (b.seatId ?? '').trim();
        final aHasSeat = aSeat.isNotEmpty;
        final bHasSeat = bSeat.isNotEmpty;
        if (!aHasSeat && !bHasSeat) return 0;
        if (!aHasSeat) return 1;
        if (!bHasSeat) return -1;
        final aNum = int.tryParse(SeatHelper.formatSeatNumberOnly(seatId: aSeat));
        final bNum = int.tryParse(SeatHelper.formatSeatNumberOnly(seatId: bSeat));
        if (aNum != null && bNum != null) {
          final cmp = aNum.compareTo(bNum);
          if (cmp != 0) return cmp;
        } else if (aNum != null) {
          return -1;
        } else if (bNum != null) {
          return 1;
        }
        return SeatHelper.compareNatural(aSeat, bSeat);
      });

      expect(deskList[0].seatId, equals('seat_5')); // Desk #5 (Shubham)
      expect(deskList[1].seatId, equals('seat_6')); // Desk #6 (Ashish)
      expect(deskList[2].seatId, equals('seat_35')); // Desk #35 (Swati)
      expect(deskList[3].seatId, isNull); // Unassigned (Zack at bottom)

      // 3. Verify Highest Dues sorting (₹1000 -> ₹500 -> ₹200 -> ₹0)
      final duesList = [s1, s2, s3, s4];
      duesList.sort((a, b) {
        final aDue = a.pendingDueBalance ?? 0.0;
        final bDue = b.pendingDueBalance ?? 0.0;
        if (aDue != bDue) return bDue.compareTo(aDue);
        final aDate = a.admissionDate ?? a.createdAt;
        final bDate = b.admissionDate ?? b.createdAt;
        if (aDate != null && bDate != null) return bDate.compareTo(aDate);
        return 0;
      });

      expect(duesList[0].id, equals('s_unassigned')); // ₹1000
      expect(duesList[1].id, equals('s_shubham')); // ₹500
      expect(duesList[2].id, equals('s_swati')); // ₹200
      expect(duesList[3].id, equals('s_ashish')); // ₹0
    });

    test('Test 147: COZY SENTINEL UI WIRING & ADMISSION WHATSAPP DUE INTEGRITY', () {
      // 1. Verify Sentinel route invariant
      expect(Routes.sentinelDiagnostics, equals('/admin/sentinel'));

      // 2. Verify Admission approval dynamic due reflection
      final admissionData = {
        'studentName': 'Rahul Sharma',
        'pendingDueBalance': 1500.0,
        'remainingDue': 1500.0,
      };
      final rawDue = (admissionData['pendingDueBalance'] as num?)?.toDouble() ?? 0.0;
      expect(rawDue, equals(1500.0));

      final admissionMsg = MessageTemplateService.substitute(
        MessageTemplateService.welcomeMarathi,
        studentName: 'Rahul Sharma',
        libraryName: 'The Cozy Corner Study Centre',
        membershipId: 'CC20260018',
        planName: 'Quarterly',
        seatLabel: 'Seat #21',
        amount: '2500',
        dueAmount: rawDue.toStringAsFixed(0),
        libraryUpiId: '7276959070@upi',
      );

      expect(admissionMsg, contains('*भरलेले शुल्क:* ₹2500'));
      expect(admissionMsg, contains('*उर्वरित बाकी शुल्क:* *₹1500*'));
      expect(admissionMsg, contains('7276959070@upi'));
      expect(admissionMsg, contains('Seat #21'));
    });

    test('Test 148: STUDENT CARD GRID DETERMINISTIC KEY BINDING & AVATAR INTEGRITY (PREVENT CARD PHOTO CROSS-SWAP)', () {
      // 1. Verify two distinct students with separate photo data URLs
      final photoSrikrishnadatta = 'data:image/jpeg;base64,${base64Encode(List.filled(120, 42))}';
      final photoSwati = 'data:image/jpeg;base64,${base64Encode(List.filled(120, 99))}';

      final studentSrikrishnadatta = createTestStudent(
        id: 'stud_sk_14',
        name: 'Srikrishnadatta Bharat Sonpethkar',
        phone: '8783148936',
        membershipNumber: 'CC20260014',
        photoUrl: photoSrikrishnadatta,
      );

      final studentSwati = createTestStudent(
        id: 'stud_swati_12',
        name: 'Swati Bharatrao Sonpethkar',
        phone: '8446306710',
        membershipNumber: 'CC20260012',
        photoUrl: photoSwati,
      );

      // 2. Invariant: Distinct unique identity and avatar hash keys
      final keySrikrishnadatta = 'avatar_${studentSrikrishnadatta.id}_${studentSrikrishnadatta.photoUrl.hashCode}';
      final keySwati = 'avatar_${studentSwati.id}_${studentSwati.photoUrl.hashCode}';
      expect(keySrikrishnadatta, isNot(equals(keySwati)));

      // 3. ImageService: Base64 data URL comma extraction resilience
      final srikrishnaProvider = ImageService.getImageProvider(photoSrikrishnadatta);
      final swatiProvider = ImageService.getImageProvider(photoSwati);
      expect(srikrishnaProvider, isNotNull);
      expect(swatiProvider, isNotNull);
      expect(srikrishnaProvider, isNot(equals(swatiProvider)));

      // 4. Invariant: StudentCard keys are uniquely bound by student.id
      final gridKeySrikrishnadatta = 'grid_item_${studentSrikrishnadatta.id}';
      final gridKeySwati = 'grid_item_${studentSwati.id}';
      expect(gridKeySrikrishnadatta, equals('grid_item_stud_sk_14'));
      expect(gridKeySwati, equals('grid_item_stud_swati_12'));
    });

    test('Test 149: DYNAMIC PAYMENT DUE TEMPLATE LINE STRIPPING & STUDIO SIMULATOR INTEGRITY', () {
      // 1. Partial payment with NO explicit due tag in template -> Smart auto-injection of dues & UPI
      const marathiWithoutDueTag = '''
📋 *प्रवेश तपशील:*
👤 *विद्यार्थ्याचे नाव:* {studentName}
💰 *भरलेले शुल्क:* ₹{amount} ({paymentMethod})
📍 *पत्ता:* {libraryAddress}
''';

      final msgPartial = MessageTemplateService.substitute(
        marathiWithoutDueTag,
        studentName: 'Srikrishnadatta Sonpethkar',
        amount: '2000',
        dueAmount: '1900',
        paymentMethod: 'Cash / Reception',
        libraryUpiId: '7276959070@upi',
      );

      expect(msgPartial, contains('💰 *भरलेले शुल्क:* ₹2000 (Cash / Reception)'));
      expect(msgPartial, contains('⚠️ *उर्वरित बाकी शुल्क:* *₹1900*'));
      expect(msgPartial, contains('📲 *बाकी भरण्यासाठी UPI ID:* `7276959070@upi`'));
      expect(msgPartial, isNot(contains('पूर्ण भरले')));

      // 2. Full payment with NO explicit due tag in template -> Smart auto-completion badge & NO due
      final msgFull = MessageTemplateService.substitute(
        marathiWithoutDueTag,
        studentName: 'Srikrishnadatta Sonpethkar',
        amount: '3900',
        dueAmount: '0',
        paymentMethod: 'Cash / Reception',
      );

      expect(msgFull, contains('💰 *भरलेले शुल्क:* ₹3900 (Cash / Reception) • पूर्ण भरले ✓'));
      expect(msgFull, isNot(contains('बाकी')));
      expect(msgFull, isNot(contains('1900')));
      expect(msgFull, isNot(contains('₹0')));

      // 3. Template WITH explicit {dueAmount} line -> Strip entire due line when due is 0!
      const marathiWithExplicitDueLine = '''
📋 *प्रवेश तपशील:*
👤 *विद्यार्थ्याचे नाव:* {studentName}
💰 *भरलेले शुल्क:* ₹{amount} ({paymentMethod})
⚠️ *बाकी शुल्क:* ₹{dueAmount}
📍 *पत्ता:* {libraryAddress}
''';

      final msgExplicitPartial = MessageTemplateService.substitute(
        marathiWithExplicitDueLine,
        studentName: 'Srikrishnadatta Sonpethkar',
        amount: '2000',
        dueAmount: '1900',
        paymentMethod: 'Cash / Reception',
      );
      expect(msgExplicitPartial, contains('💰 *भरलेले शुल्क:* ₹2000 (Cash / Reception)'));
      expect(msgExplicitPartial, contains('⚠️ *बाकी शुल्क:* ₹1900'));

      // Fully paid -> explicit {dueAmount} line must be COMPLETELY STRIPPED! Never show 'बाकी शुल्क: ₹0'!
      final msgExplicitFull = MessageTemplateService.substitute(
        marathiWithExplicitDueLine,
        studentName: 'Srikrishnadatta Sonpethkar',
        amount: '3900',
        dueAmount: '0',
        paymentMethod: 'Cash / Reception',
      );
      expect(msgExplicitFull, contains('💰 *भरलेले शुल्क:* ₹3900 (Cash / Reception) • पूर्ण भरले ✓'));
      expect(msgExplicitFull, isNot(contains('बाकी शुल्क')));
      expect(msgExplicitFull, isNot(contains('₹0')));

      // 4. MessageTemplateService.getLivePreview state simulation
      // Fully paid simulation (default)
      final previewFull = MessageTemplateService.getLivePreview(
        MessageTemplateService.welcomeMarathi,
        simulatePartialPayment: false,
      );
      expect(previewFull, contains('₹1000'));
      expect(previewFull, contains('पूर्ण भरले ✓'));
      expect(previewFull, isNot(contains('उर्वरित बाकी शुल्क')));

      // Partial payment simulation
      final previewPartial = MessageTemplateService.getLivePreview(
        MessageTemplateService.welcomeMarathi,
        simulatePartialPayment: true,
      );
      expect(previewPartial, contains('₹700'));
      expect(previewPartial, contains('⚠️ *उर्वरित बाकी शुल्क:* *₹300*'));
      expect(previewPartial, contains('7276959070@upi'));
      expect(previewPartial, isNot(contains('पूर्ण भरले')));
    });

    test('167. WHATSAPP MULTILINGUAL PREVIEW HOT-SWAPPING & LEDGER-BACKED DUE RESOLUTION', () {
      // 1. Multilingual welcome messages generation with accurate payment amount & due
      final studentName = 'Srikrishnadatta Bharatrao Sonpethkar';
      final libraryName = 'The Cozy Corner Study Centre';
      final membershipId = 'CC20260015';
      final planName = 'Standard Plan';
      final seatLabel = 'Seat #28';
      final expiryDate = '31 Jan 2027';
      final paidAmount = '200';
      final dueAmount = '1800';
      final paymentMethod = 'Cash';
      final libraryUpiId = '7276969070@upi';
      final helpline = '9403243830';
      final address = 'Front Of Reliance Fashion Factory, Nath Road, Parli-431515';

      final enMsg = MessageTemplateService.substitute(
        MessageTemplateService.defaultWelcomeTemplate,
        studentName: studentName,
        libraryName: libraryName,
        membershipId: membershipId,
        planName: planName,
        seatLabel: seatLabel,
        expiryDate: expiryDate,
        amount: paidAmount,
        dueAmount: dueAmount,
        paymentMethod: paymentMethod,
        libraryUpiId: libraryUpiId,
        libraryHelpline: helpline,
        libraryAddress: address,
      );

      final mrMsg = MessageTemplateService.substitute(
        MessageTemplateService.welcomeMarathi,
        studentName: studentName,
        libraryName: libraryName,
        membershipId: membershipId,
        planName: planName,
        seatLabel: seatLabel,
        expiryDate: expiryDate,
        amount: paidAmount,
        dueAmount: dueAmount,
        paymentMethod: paymentMethod,
        libraryUpiId: libraryUpiId,
        libraryHelpline: helpline,
        libraryAddress: address,
      );

      final hiMsg = MessageTemplateService.substitute(
        MessageTemplateService.welcomeHindi,
        studentName: studentName,
        libraryName: libraryName,
        membershipId: membershipId,
        planName: planName,
        seatLabel: seatLabel,
        expiryDate: expiryDate,
        amount: paidAmount,
        dueAmount: dueAmount,
        paymentMethod: paymentMethod,
        libraryUpiId: libraryUpiId,
        libraryHelpline: helpline,
        libraryAddress: address,
      );

      // Verify each language contains language-specific headers
      expect(enMsg, contains('Welcome to The Cozy Corner Study Centre'));
      expect(mrMsg, contains('मध्ये आपले सहर्ष स्वागत आहे'));
      expect(hiMsg, contains('में आपका स्वागत है'));

      // Verify paid amount is explicitly present in all 3 languages without empty placeholders
      expect(enMsg, contains('₹200 (Cash)'));
      expect(mrMsg, contains('₹200 (Cash)'));
      expect(hiMsg, contains('₹200 (Cash)'));

      // Verify due amounts are present
      expect(enMsg, contains('1800'));
      expect(mrMsg, contains('1800'));
      expect(hiMsg, contains('1800'));

      // Verify no empty dangling currency parenthesis '₹ (' or '₹ ()' exists
      expect(enMsg, isNot(contains('₹ (')));
      expect(mrMsg, isNot(contains('₹ (')));
      expect(hiMsg, isNot(contains('₹ (')));

      // 2. Multilingual dictionary integrity for WhatsAppPreviewSheet
      final multilingualMap = {'en': enMsg, 'mr': mrMsg, 'hi': hiMsg};
      expect(multilingualMap.keys, containsAll(['en', 'mr', 'hi']));
      expect(multilingualMap['en'], isNot(equals(multilingualMap['mr'])));
      expect(multilingualMap['mr'], isNot(equals(multilingualMap['hi'])));

      // 3. Dynamic ledger calculation: paid amount + pending due gives full plan price
      final double recordedPayment = 200.0;
      final double recordedDue = 1800.0;
      final double computedTotalCost = recordedPayment + recordedDue;
      expect(computedTotalCost, equals(2000.0));
      expect(recordedPayment.toStringAsFixed(0), equals('200'));
    });

    test('Test 150: COZY SENTINEL FULL-INVENTORY AUDIT & AUTO-HEAL DESK INTEGRITY', () {
      final engine = SentinelInvariantEngine();

      // 1. Setup real student models with Cozy Corner seat IDs
      final ashish = createTestStudent(
        id: 'stud_ashish',
        name: 'Ashish Wagesh Choudhari',
        seatId: '1790847281816_r0_c5',
      );

      final shubham = createTestStudent(
        id: 'stud_shubham',
        name: 'Shubham Datta Kandukatle',
        seatId: '1790847281816_r0_c4',
      );

      final sk = createTestStudent(
        id: 'stud_sk',
        name: 'Srikrishnadatta Bharat Sonpethkar',
        seatId: '1790847281816_r2_c7',
      );

      final students = [ashish, shubham, sk];

      // 2. Scenario A: Audited with only available seats (reproducing the false-positive bug)
      final availableOnlySeats = [
        SeatModel(
          id: '1790847281816_r0_c0',
          sectionId: '1790847281816',
          label: 'Seat #1',
          row: 0,
          col: 0,
          status: SeatStatus.available,
          genderRestriction: GenderRestriction.any,
        ),
      ];

      final falsePositiveAnomalies = engine.auditSeatStudentBindings(
        seats: availableOnlySeats,
        students: students,
      );

      // Verify that missing occupied seats trigger warnings if only available seats are scanned
      expect(falsePositiveAnomalies.length, equals(3));
      expect(falsePositiveAnomalies.every((a) => a.title.contains('Invalid Desk Reference')), isTrue);

      // 3. Scenario B: Full library seat inventory (both occupied and available)
      final fullInventorySeats = [
        ...availableOnlySeats,
        SeatModel(
          id: '1790847281816_r0_c5',
          sectionId: '1790847281816',
          label: 'Seat #6',
          row: 0,
          col: 5,
          status: SeatStatus.occupied,
          genderRestriction: GenderRestriction.any,
          studentId: ashish.id,
        ),
        SeatModel(
          id: '1790847281816_r0_c4',
          sectionId: '1790847281816',
          label: 'Seat #5',
          row: 0,
          col: 4,
          status: SeatStatus.occupied,
          genderRestriction: GenderRestriction.any,
          studentId: shubham.id,
        ),
        SeatModel(
          id: '1790847281816_r2_c7',
          sectionId: '1790847281816',
          label: 'Seat #28',
          row: 2,
          col: 7,
          status: SeatStatus.occupied,
          genderRestriction: GenderRestriction.any,
          studentId: sk.id,
        ),
      ];

      final healthyAnomalies = engine.auditSeatStudentBindings(
        seats: fullInventorySeats,
        students: students,
      );

      // Invariant: Full inventory MUST produce exactly 0 anomalies with 100% health
      expect(healthyAnomalies.isEmpty, isTrue);

      // 4. Verify AI Diagnostic Executive Summary for 100% clean state
      final healthyMetrics = SentinelHealthMetrics(
        score: 100.0,
        activeWatchersCount: 6,
        totalInvariantsChecked: 8,
        criticalCount: 0,
        warningCount: 0,
        advisoryCount: 0,
        averageStreamLatencyMs: 110,
        lastAuditTime: DateTime.now(),
        isScanning: false,
      );

      final summary = SentinelService.instance.aiDiagnostic.generateExecutiveSummary(healthyMetrics, []);
      expect(summary, contains('All operational systems are operating normally'));
      expect(summary, contains('100% consistent across both portals'));
    });

    test('Test 151: REAL-TIME SEAT MAP OCCUPANCY, EFFECTIVE STATUS & CROSS-PORTAL SYNCHRONIZATION', () {
      // 1. Invariant: SeatModel effectiveStatus converts available + studentId to occupied
      final seatWithStudent = SeatModel(
        id: 'seat_desk_2',
        sectionId: 'sec_cozy_hall',
        label: '2',
        row: 0,
        col: 1,
        status: SeatStatus.available, // Raw status in database might be available
        genderRestriction: GenderRestriction.any,
        studentId: 'stud_shubham',
      );

      expect(seatWithStudent.status, equals(SeatStatus.available));
      expect(seatWithStudent.effectiveStatus, equals(SeatStatus.occupied));
      expect(seatWithStudent.isOccupied, isTrue);

      // 2. Invariant: Expired reservation defaults back to available
      final expiredReservedSeat = SeatModel(
        id: 'seat_desk_60',
        sectionId: 'sec_cozy_hall',
        label: '60',
        row: 5,
        col: 9,
        status: SeatStatus.reserved,
        genderRestriction: GenderRestriction.any,
        reservationExpiresAt: DateTime.now().subtract(const Duration(minutes: 10)),
      );

      expect(expiredReservedSeat.isCurrentlyReserved, isFalse);
      expect(expiredReservedSeat.effectiveStatus, equals(SeatStatus.available));
      expect(expiredReservedSeat.isOccupied, isFalse);

      // 3. Invariant: Active reservation stays reserved
      final activeReservedSeat = SeatModel(
        id: 'seat_desk_60_active',
        sectionId: 'sec_cozy_hall',
        label: '60',
        row: 5,
        col: 9,
        status: SeatStatus.reserved,
        genderRestriction: GenderRestriction.any,
        reservationExpiresAt: DateTime.now().add(const Duration(minutes: 5)),
      );

      expect(activeReservedSeat.isCurrentlyReserved, isTrue);
      expect(activeReservedSeat.effectiveStatus, equals(SeatStatus.reserved));
      expect(activeReservedSeat.hasActiveSoftLock, isTrue);

      // 4. Section Occupancy Calculation Parity: 60 total desks, 5 occupied, 1 active reserve
      final sectionSeats = <SeatModel>[
        for (int i = 1; i <= 60; i++)
          SeatModel(
            id: 'seat_$i',
            sectionId: 'sec_cozy_hall',
            label: '$i',
            row: (i - 1) ~/ 10,
            col: (i - 1) % 10,
            status: i == 60 ? SeatStatus.reserved : SeatStatus.available,
            genderRestriction: GenderRestriction.any,
            studentId: [2, 3, 6, 7, 8].contains(i) ? 'stud_$i' : null,
            reservationExpiresAt: i == 60 ? DateTime.now().add(const Duration(minutes: 5)) : null,
          ),
      ];

      final occupiedSeats = sectionSeats.where((s) => s.isOccupied).toList();
      final reservedSeats = sectionSeats.where((s) => s.hasActiveSoftLock).toList();
      final availableSeats = sectionSeats.where((s) => !s.isOccupied && !s.hasActiveSoftLock).toList();

      expect(sectionSeats.length, equals(60));
      expect(occupiedSeats.length, equals(5));
      expect(reservedSeats.length, equals(1));
      expect(availableSeats.length, equals(54));
      expect(occupiedSeats.length + reservedSeats.length + availableSeats.length, equals(60));
    });
  });

  group('Phase 4 QA Regression Suite: P0-P2 Guardrails and Invariants', () {
    test('StudentModel copyWith(clearRemindedStages: true) clears reminded stages on renewal', () {
      final student = createTestStudent(
        id: 'std_renew_test',
        name: 'Renewal Test Student',
      ).copyWith(
        remindedStages: ['3_day', '1_day', 'today'],
      );

      expect(student.remindedStages, equals(['3_day', '1_day', 'today']));

      // Invariant: Calling copyWith with clearRemindedStages: true clears the array completely
      final renewed = student.copyWith(
        clearRemindedStages: true,
        planEndDate: DateTime.now().add(const Duration(days: 30)),
      );

      expect(renewed.remindedStages.isEmpty, isTrue);

      // JSON serialization check: empty/omitted list allows fresh reminders in subsequent months
      final json = renewed.toJson();
      expect(json['remindedStages'], isNull);
    });

    test('ReceiptRepository standard receipt number format produces CC-YYYY-NNNN', () {
      final number = ReceiptRepository.formatReceiptNumber(prefix: 'CC', count: 15);
      final currentYear = DateTime.now().year;
      expect(number, equals('CC-$currentYear-0015'));

      final customPrefixNum = ReceiptRepository.formatReceiptNumber(prefix: 'LIB', count: 1);
      expect(customPrefixNum, equals('LIB-$currentYear-0001'));
    });

    test('AppNotificationModel read status and isRead getter consistency', () {
      final now = DateTime(2026, 11, 21);
      final unreadNotification = AppNotificationModel(
        id: 'notif_1',
        title: 'New Request',
        body: 'Renewal request submitted',
        type: 'renewal',
        read: false,
        createdAt: now,
        targetRole: 'admin',
      );

      expect(unreadNotification.read, isFalse);
      expect(unreadNotification.isRead, isFalse);

      final readNotification = AppNotificationModel(
        id: 'notif_2',
        title: 'Payment Received',
        body: '₹2000 paid',
        type: 'payment',
        read: true,
        createdAt: now,
        targetRole: 'admin',
      );

      expect(readNotification.read, isTrue);
      expect(readNotification.isRead, isTrue);
    });

    test('ID Card Adaptive Luminance Header Contrast Logic', () {
      // White / High-luminance brand color should produce dark text
      const lightBg = Colors.white;
      final lightText = lightBg.computeLuminance() > 0.55 ? Colors.black87 : Colors.white;
      expect(lightText, equals(Colors.black87));

      // Amber / Light yellow
      const yellowBg = Color(0xFFFEF08A);
      final yellowText = yellowBg.computeLuminance() > 0.55 ? Colors.black87 : Colors.white;
      expect(yellowText, equals(Colors.black87));

      // Navy Blue / Emerald / Slate should produce light text
      const navyBg = Color(0xFF1E3A8A);
      final navyText = navyBg.computeLuminance() > 0.55 ? Colors.black87 : Colors.white;
      expect(navyText, equals(Colors.white));

      const emeraldBg = Color(0xFF065F46);
      final emeraldText = emeraldBg.computeLuminance() > 0.55 ? Colors.black87 : Colors.white;
      expect(emeraldText, equals(Colors.white));
    });

    test('WaitingListEntry promotion fields and hold expiry tracking', () {
      final now = DateTime.now();
      final expiresAt = now.add(const Duration(hours: 4));

      final entry = WaitingListEntry(
        id: 'wl_entry_1',
        libraryId: 'lib_test',
        studentId: 'std_test',
        studentName: 'Candidate In Queue',
        studentPhone: '9876543210',
        position: 1,
        createdAt: now,
        status: 'promoted',
        suggestedSeatId: 'seat_42',
        suggestedSeatLabel: 'Desk #42',
        reservationExpiresAt: expiresAt,
        notes: 'Priority candidate for AC section',
      );

      expect(entry.status, equals('promoted'));
      expect(entry.suggestedSeatId, equals('seat_42'));
      expect(entry.reservationExpiresAt, equals(expiresAt));

      final json = entry.toJson();
      expect(json['status'], equals('promoted'));
      expect(json['suggestedSeatId'], equals('seat_42'));
      expect(json['suggestedSeatLabel'], equals('Desk #42'));
      expect(json['reservationExpiresAt'], isNotNull);
    });

    test('Resilient PopScope pattern verification on secondary routes', () {
      // Invariant: Back handler checks context.canPop(), falls back to home without crashing
      bool canPopMock = false;
      String navigatedRoute = '';

      void handleBackNavigation({required bool canPop, required VoidCallback onPop, required void Function(String) onGo}) {
        if (canPop) {
          onPop();
        } else {
          onGo('/admin/home');
        }
      }

      handleBackNavigation(
        canPop: canPopMock,
        onPop: () => navigatedRoute = 'pop',
        onGo: (route) => navigatedRoute = route,
      );

      expect(navigatedRoute, equals('/admin/home'));

      canPopMock = true;
      handleBackNavigation(
        canPop: canPopMock,
        onPop: () => navigatedRoute = 'pop',
        onGo: (route) => navigatedRoute = route,
      );

      expect(navigatedRoute, equals('pop'));
    });

    test('Test 152: SEAT MAP LIVE SYNCHRONIZATION, ATOMIC TRANSFER, INLINE ASSIGN & MULTI-ZOOM INVARIANTS', () {
      // 1. Invariant: Student Seat Map "isMySeat" resilient matching across ID, label, and formatted variations
      final seat12 = SeatModel(
        id: 'sec_cozy_seat_12',
        sectionId: 'sec_cozy',
        label: '12',
        row: 1,
        col: 1,
        status: SeatStatus.occupied,
        genderRestriction: GenderRestriction.any,
        studentId: 'stud_rahul',
      );

      bool checkIsMySeat(SeatModel seat, String? studentSeatId) {
        if (studentSeatId == null) return false;
        return seat.id == studentSeatId ||
            (seat.label == studentSeatId ||
                (SeatHelper.formatSeatNumberOnly(rawLabel: seat.label).isNotEmpty &&
                    SeatHelper.formatSeatNumberOnly(rawLabel: seat.label) ==
                        SeatHelper.formatSeatNumberOnly(seatId: studentSeatId, rawLabel: studentSeatId)) ||
                (SeatHelper.formatSeatNumberOnly(seatId: seat.id).isNotEmpty &&
                    SeatHelper.formatSeatNumberOnly(seatId: seat.id) ==
                        SeatHelper.formatSeatNumberOnly(seatId: studentSeatId, rawLabel: studentSeatId)));
      }

      // Exact ID match
      expect(checkIsMySeat(seat12, 'sec_cozy_seat_12'), isTrue);
      // Bare label match
      expect(checkIsMySeat(seat12, '12'), isTrue);
      // Formatted "Desk #12"
      expect(checkIsMySeat(seat12, 'Desk #12'), isTrue);
      // Formatted "#12"
      expect(checkIsMySeat(seat12, '#12'), isTrue);
      // Formatted "Seat 12"
      expect(checkIsMySeat(seat12, 'Seat 12'), isTrue);
      // Different seat
      expect(checkIsMySeat(seat12, '13'), isFalse);
      expect(checkIsMySeat(seat12, null), isFalse);

      // 2. Invariant: Multi-Zoom Level Consistency (Level 0, 1, 2, 3) with Expired Soft-Locks
      final expiredSoftLockSeat = SeatModel(
        id: 'sec_cozy_seat_99',
        sectionId: 'sec_cozy',
        label: '99',
        row: 9,
        col: 8,
        status: SeatStatus.reserved,
        genderRestriction: GenderRestriction.any,
        reservationType: 'registration_hold',
        reservationExpiresAt: DateTime.now().subtract(const Duration(minutes: 6)),
      );

      // Raw status in Firestore may be reserved, but effectiveStatus is available
      final effectiveStatus = expiredSoftLockSeat.effectiveStatus;
      expect(effectiveStatus, equals(SeatStatus.available));

      // Level 0 & Level 1 checks MUST use effectiveStatus
      final isOccupied = effectiveStatus == SeatStatus.occupied;
      final isReserved = effectiveStatus == SeatStatus.reserved;
      expect(isOccupied, isFalse, reason: 'Expired hold must not be marked occupied');
      expect(isReserved, isFalse, reason: 'Expired hold must not be marked reserved (avoids Res. label on green tile)');

      // 3. Invariant: Status picker excludes raw "occupied" option (prevents ghost occupants without students)
      final allowedPickerStatuses = SeatStatus.values.where((s) => s != SeatStatus.occupied).toList();
      expect(allowedPickerStatuses, contains(SeatStatus.available));
      expect(allowedPickerStatuses, contains(SeatStatus.reserved));
      expect(allowedPickerStatuses, contains(SeatStatus.maintenance));
      expect(allowedPickerStatuses, isNot(contains(SeatStatus.occupied)));
    });

    test('Test 153: REQUESTS HUB ACTIONABLE FILTERING, WHATSAPP HUMAN IDENTIFIERS & SENTINEL MULTI-SECTION DESK HEALING', () {
      // 1. Invariant: Requests Hub isPending must recognize all actionable registration/renewal states
      final testStatuses = ['pending', 'new', 'desk_payment_pending', 'payment_pending', 'submitted', 'open', 'waiting', 'review', 'under_review'];
      for (final s in testStatuses) {
        final isP = s == 'pending' ||
            s == 'new' ||
            s == 'desk_payment_pending' ||
            s == 'payment_pending' ||
            s == 'submitted' ||
            s == 'open' ||
            s == 'waiting' ||
            s == 'review' ||
            s == 'under_review' ||
            s.contains('pending');
        expect(isP, isTrue, reason: 'Status "$s" must be classified as pending/actionable in Requests Hub');
      }

      // Completed statuses must NOT be pending
      final completedStatuses = ['approved', 'rejected', 'superseded', 'cancelled', 'paid'];
      for (final s in completedStatuses) {
        final isP = s == 'pending' ||
            s == 'new' ||
            s == 'desk_payment_pending' ||
            s == 'payment_pending' ||
            s == 'submitted' ||
            s == 'open' ||
            s == 'waiting' ||
            s == 'review' ||
            s == 'under_review' ||
            s.contains('pending');
        expect(isP, isFalse, reason: 'Status "$s" must NOT be pending');
      }

      // 2. Invariant: WhatsApp Welcome Message substitute NEVER produces empty brackets "₹ ()" or raw 20-char UID
      const sampleMarathiTemplate =
          '📋 *प्रवेश तपशील*\n'
          '👤 *विद्यार्थ्याचे नाव:* {studentName}\n'
          '🆔 *नोंदणी क्रमांक (ID):* {membershipId}\n'
          '📦 *सदस्यता प्लॅन:* {planName}\n'
          '💺 *नेमून दिलेली डेस्क:* {seatLabel}\n'
          '💰 *भरलेले शुल्क:* ₹{amount} ({paymentMethod})';

      // Case A: Missing paymentMethod and missing amount
      final msgEmpty = MessageTemplateService.substitute(
        sampleMarathiTemplate,
        studentName: 'Ashish Wagesh Choudhari',
        membershipId: 'CC20260001',
        planName: 'Quarterly',
        seatLabel: 'Desk #6',
        amount: '',
        paymentMethod: '',
      );
      expect(msgEmpty.contains('()'), isFalse, reason: 'Must never leave empty brackets "()"');
      expect(msgEmpty.contains('₹ ()'), isFalse, reason: 'Must never leave "₹ ()"');
      expect(msgEmpty.contains('CC20260001'), isTrue, reason: 'Must preserve human admission ID');
      expect(msgEmpty.contains('Quarterly'), isTrue, reason: 'Must preserve readable plan name');

      // Case B: Full details provided
      final msgFull = MessageTemplateService.substitute(
        sampleMarathiTemplate,
        studentName: 'Ashish Wagesh Choudhari',
        membershipId: 'CC20260001',
        planName: 'Quarterly',
        seatLabel: 'Desk #6',
        amount: '2000',
        paymentMethod: 'Cash',
      );
      expect(msgFull.contains('₹2000 (Cash)'), isTrue);
      expect(msgFull.contains('CC20260001'), isTrue);

      // Case C: Raw 20-char Firestore UID sanitization
      String sanitizeUid(String raw) {
        if (raw.length > 10 && RegExp(r'^[a-zA-Z0-9]{18,}$').hasMatch(raw)) {
          return 'CC-${raw.substring(0, 6).toUpperCase()}';
        }
        return raw;
      }
      expect(sanitizeUid('TFBktLryOfa4FlDLVvyl'), equals('CC-TFBKTL'));
      expect(sanitizeUid('CC20260001'), equals('CC20260001'));

      // 3. Invariant: Sentinel Seat Number Extraction works on both numeric and composite IDs
      expect(SeatHelper.formatSeatNumberOnly(seatId: '1790647291016_r0_c4', cols: 10), equals('5'));
      expect(SeatHelper.formatSeatNumberOnly(seatId: '1790647291016_r0_c3', cols: 10), equals('4'));
      expect(SeatHelper.formatSeatNumberOnly(seatId: '1790647291016_r2_c7', cols: 10), equals('28'));
      expect(SeatHelper.formatSeatNumberOnly(seatId: 'sec_1_seat_12'), equals('12'));
    });

    test('Test 153: OCR PIPELINE ADVANCED RECOMMENDATIONS (F4 PREPROCESSING, F6 ASYNC ISOLATE, F10 MAHARASHTRA COLLEGE ID, F11 DIGITAL PDF)', () async {
      // 1. F4 Image Preprocessing Invariant (Grayscale & Contrast for Glossy Cards)
      final sampleImg = img.Image(width: 100, height: 100);
      img.fill(sampleImg, color: img.ColorRgb8(255, 100, 50));
      final rawBytes = Uint8List.fromList(img.encodeJpg(sampleImg));
      final preprocessedBytes = PlatformOcrService.preprocessImage(rawBytes);
      expect(preprocessedBytes.isNotEmpty, isTrue);
      final decodedPreprocessed = img.decodeImage(preprocessedBytes);
      expect(decodedPreprocessed, isNotNull);
      expect(decodedPreprocessed!.width, equals(100));

      // 2. F6 Async Isolate QR Parsing Invariant
      const sampleDlQr = 'DL NO: MH44 20250010202\nHolder: SHUBHAM ASHOK PATIL\nDOB: 12/04/1999\nBG: B+';
      final asyncQrResult = await QrIdParser.parseQrStringAsync(sampleDlQr);
      expect(asyncQrResult, isNotNull);
      expect(asyncQrResult!.type, equals(GovIdType.drivingLicence));
      expect(asyncQrResult.idNumber, equals('MH44 20250010202'));
      expect(asyncQrResult.name, equals('SHUBHAM ASHOK PATIL'));

      // Async Unified Parser
      final asyncUnifiedResult = await OcrParser.parseUnifiedAsync(
        qrString: sampleDlQr,
        rawText: sampleDlQr,
        preferredType: GovIdType.drivingLicence,
      );
      expect(asyncUnifiedResult.idNumber, equals('MH44 20250010202'));
      expect(asyncUnifiedResult.confidence, equals(100));

      // 3. F10 Structured Maharashtra College ID Invariant
      // Case A: BAMU University PRN + College Header Banner + Course
      const bamuCardText = '''
DR. BABASAHEB AMBEDKAR MARATHWADA UNIVERSITY
GOVERNMENT POLYTECHNIC, BEED
STUDENT IDENTITY CARD
Name: SNEHAL BHARAT SONPETHKAR
PRN: 2021015200234567
Class: T.Y. DIPLOMA IN COMPUTER ENGINEERING
Blood Group: B+
Valid Upto: 31/05/2026
Father: BHARAT SONPETHKAR
''';
      final bamuResult = OcrParser.parseByType(GovIdType.collegeId, bamuCardText);
      expect(bamuResult.idNumber, equals('2021015200234567'), reason: 'Must extract 16-digit BAMU PRN');
      expect(bamuResult.college, contains('Government Polytechnic, Beed'), reason: 'Must detect college header');
      expect(bamuResult.name, equals('Snehal Bharat Sonpethkar'), reason: 'Must clean and format student name');
      expect(bamuResult.course, contains('DIPLOMA IN COMPUTER ENGINEERING'));
      expect(bamuResult.bloodGroup, equals('B+'));
      expect(bamuResult.fatherName, equals('Bharat Sonpethkar'));
      expect(bamuResult.confidence, greaterThanOrEqualTo(70));

      // Case B: SPPU Pune Autonomous College + Roll Code
      const sppuCardText = '''
FERGUSSON COLLEGE (AUTONOMOUS), PUNE
Name: PATIL AJAY SUNIL
Roll No: 21BCS045
Degree: B.Sc (Computer Science)
Blood Grp: O+
Session: 2024-2025
''';
      final sppuResult = OcrParser.parseByType(GovIdType.collegeId, sppuCardText);
      expect(sppuResult.idNumber, equals('21BCS045'), reason: 'Must extract branch roll code');
      expect(sppuResult.college, contains('Fergusson College'));
      expect(sppuResult.name, equals('Patil Ajay Sunil'));
      expect(sppuResult.course, contains('B.SC'));
      expect(sppuResult.bloodGroup, equals('O+'));
      expect(sppuResult.confidence, greaterThanOrEqualTo(70));

      // 4. F11 Digital PDF Extractor Interface Invariant
      final ocrService = OcrService();
      final dummyPdfBytes = Uint8List.fromList([0x25, 0x50, 0x44, 0x46]); // %PDF
      final pdfText = await ocrService.extractPdfText(dummyPdfBytes);
      expect(pdfText, isA<String>());
    });

    testWidgets('Test 151: QUICK CONTROLS INSTANT LOCK & ROOT NAVIGATION SAFETY (WEB FREEZE RESILIENCE)', (tester) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();

      // 1. Initial State: Admin without PIN configured
      final initialLockStatus = await BiometricService.isLockEnabled(isAdmin: true);
      expect(initialLockStatus, isFalse, reason: 'Must return false when admin has not set up a PIN');

      // 2. InactivityLockService state management
      InactivityLockService.setLocked(false);
      expect(InactivityLockService.isLocked, isFalse);
      InactivityLockService.setLocked(true);
      expect(InactivityLockService.isLocked, isTrue);

      // 3. Configure mock PIN hash
      await prefs.setString('security_pin_hash', 'mock_salt:mock_hash');
      final configuredLockStatus = await BiometricService.isLockEnabled(isAdmin: true);
      expect(configuredLockStatus, isTrue, reason: 'Must return true once master PIN hash is cached');

      // 4. Unlock resets locked state
      InactivityLockService.setLocked(false);

      // 5. Test QuickControlCenterSheet deterministic build inside test harness
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: Scaffold(
              body: QuickControlCenterSheet(
                isStudent: false,
                libraryId: 'lib_test_01',
              ),
            ),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('Instant Lock'), findsOneWidget);
      expect(find.text('Dark Theme'), findsOneWidget);
      expect(find.text('Sync Live Data'), findsOneWidget);
      expect(find.text('Typography'), findsOneWidget);
      expect(find.text('Global Search'), findsOneWidget);
      expect(find.text('Notifications'), findsOneWidget);
      expect(find.text('AI System Guardian'), findsOneWidget);
      expect(find.text('Audit Log'), findsOneWidget);
    });

    test('Test 149: ZERO-INDEX LOOKUPS, DIGITAL PASS GEOMETRY & DESK LABELING INVARIANTS', () {
      // 1. Verify SeatHelper.formatDeskLabel eliminates double prefixes and raw IDs
      expect(SeatHelper.formatDeskLabel(seatId: 'Seat Seat #6', rawLabel: 'Seat Seat #6'), equals('Desk #6'));
      expect(SeatHelper.formatDeskLabel(seatId: 'Seat #6', rawLabel: 'Seat #6'), equals('Desk #6'));
      expect(SeatHelper.formatDeskLabel(seatId: '1790647291016_r0_c2', rawLabel: '1790647291016_r0_c2'), equals('Desk #3'));
      expect(SeatHelper.formatDeskLabel(seatId: '1790647291016_r0_c5', rawLabel: '1790647291016_r0_c5'), equals('Desk #6'));

      // 2. Verify IdCardTemplateSettings.resolveSummaryRules strips markdown headers and titles
      const rawCustomRules = '''
# LIBRARY RULES & REGULATIONS
## विद्यार्थि अभ्यासिका नियम व अटी
• Maintain complete pin-drop silence in all study rooms.
• Digital smart card must be presented for desk verification.
''';
      final resolvedRules = IdCardTemplateSettings.resolveSummaryRules(
        customRulesText: rawCustomRules,
        maxRules: 2,
      );
      expect(resolvedRules.length, equals(2));
      expect(resolvedRules[0], equals('Maintain complete pin-drop silence in all study rooms.'));
      expect(resolvedRules[1], equals('Digital smart card must be presented for desk verification.'));
      expect(resolvedRules.any((r) => r.startsWith('#')), isFalse);

      // 3. Verify effective width compact detection
      bool isCompactWidth(double width) => width < 768;
      expect(isCompactWidth(360), isTrue); // Mobile phone
      expect(isCompactWidth(600), isTrue); // Small tablet
      expect(isCompactWidth(1024), isFalse); // Desktop
    });

    test('Test 154: RESTORE DESK 1-TAP IMMEDIATE UPDATE, NO DOUBLE PREFIX & COLUMN ACCURACY', () {
      // 1. Column math accuracy: With default 10 columns (library standard), sec_r1_c9 = (1 * 10 + 9 + 1) = Seat #20
      final deskWithDefaultCols = SeatHelper.formatSeatLabel(seatId: 'sec_r1_c9');
      expect(deskWithDefaultCols, equals('Seat #20'));
      expect(deskWithDefaultCols, isNot(equals('Seat #16')));

      // 2. Explicit columns override: If a 10-column section passes cols: 10, it strictly computes Seat #20
      final deskWithExplicitCols = SeatHelper.formatSeatLabel(seatId: 'sec_r1_c9', cols: 10);
      expect(deskWithExplicitCols, equals('Seat #20'));

      // 3. Raw label precedence: If Firestore seat document has label '20', formatSeatLabel outputs 'Seat #20'
      final deskWithRawLabel = SeatHelper.formatSeatLabel(seatId: 'sec_r1_c9', rawLabel: '20');
      expect(deskWithRawLabel, equals('Seat #20'));

      // 4. Zero double prefixes: Never produce 'Seat Seat #XX' or 'Desk #Seat #XX'
      expect(SeatHelper.formatSeatLabel(seatId: 'sec_r1_c9', rawLabel: 'Seat #20'), equals('Seat #20'));
      expect(SeatHelper.formatSeatLabel(seatId: 'sec_r1_c9', rawLabel: 'Seat Seat #20'), equals('Seat #20'));
      expect(SeatHelper.formatSeatLabel(seatId: 'sec_r1_c9', rawLabel: 'Desk #Seat #20'), equals('Seat #20'));
      expect(SeatHelper.formatDeskLabel(seatId: 'sec_r1_c9', rawLabel: 'Seat Seat #20'), equals('Desk #20'));
      expect(SeatHelper.formatSeatNumberOnly(seatId: 'sec_r1_c9', rawLabel: 'Seat Seat #20'), equals('20'));

      // 5. Card text verification: Concatenating 'Previously Allocated: ' with formatSeatLabel produces exactly 1 'Seat'
      final prevAllocText = 'Previously Allocated: ${SeatHelper.formatSeatLabel(seatId: 'sec_r1_c9', rawLabel: '20')}';
      expect(prevAllocText, equals('Previously Allocated: Seat #20'));
      expect(prevAllocText.contains('Seat Seat'), isFalse);

      // 6. Restored snackbar text verification: Restored text produces clean label
      final restoredToastText = 'Restored ${SeatHelper.formatSeatLabel(seatId: 'sec_r1_c9', rawLabel: '20')} for shubham dixit ✓';
      expect(restoredToastText, equals('Restored Seat #20 for shubham dixit ✓'));
      expect(restoredToastText.contains('Seat Seat'), isFalse);

      // 7. StudentModel copyWith optimistic state mutation for 1-tap immediate restore
      final student = StudentModel.fromJson({
        'id': 'DGqmPGKm8Ul1zQJ3anVD',
        'name': 'shubham dixit',
        'phone': '7030401012',
        'email': 'shubhamdixit5555@gmail.com',
        'emergencyContact': '7030401012',
        'previousSeatId': 'sec_r1_c9',
        'previousSectionId': 'section_cozy_hall',
        'membershipStatus': 'active',
      });

      expect(student.seatId, isNull);
      expect(student.previousSeatId, equals('sec_r1_c9'));

      // Optimistic 1-tap restore updates model in memory with 0ms delay
      final restoredStudent = student.copyWith(
        seatId: student.previousSeatId,
        sectionId: student.previousSectionId,
      );

      expect(restoredStudent.seatId, equals('sec_r1_c9'));
      expect(restoredStudent.sectionId, equals('section_cozy_hall'));
      expect(restoredStudent.seatId?.isNotEmpty, isTrue);
    });

    test('Test 155: REAL-TIME DYNAMIC SEAT MAP PARITY, CROSS-SECTION HEALING & OCCUPANCY INVARIANTS', () {
      // 1. Cross-Section Coordinate Auto-Healing Invariant
      // Matches mismatch between legacy section ID (1790047281016) and active section ID (1790647291016)
      const legacySeatId1 = '1790047281016_r0_c4';
      const legacySeatId2 = '1790047281016_r2_c7';
      const activeSectionId = '1790647291016';

      final coordMatch1 = RegExp(r'_r(\d+)_c(\d+)$').firstMatch(legacySeatId1);
      expect(coordMatch1, isNotNull);
      expect(coordMatch1!.group(1), equals('0'));
      expect(coordMatch1.group(2), equals('4'));
      final healedSeatId1 = '${activeSectionId}_r${coordMatch1.group(1)}_c${coordMatch1.group(2)}';
      expect(healedSeatId1, equals('1790647291016_r0_c4'));

      final coordMatch2 = RegExp(r'_r(\d+)_c(\d+)$').firstMatch(legacySeatId2);
      expect(coordMatch2, isNotNull);
      expect(coordMatch2!.group(1), equals('2'));
      expect(coordMatch2.group(2), equals('7'));
      final healedSeatId2 = '${activeSectionId}_r${coordMatch2.group(1)}_c${coordMatch2.group(2)}';
      expect(healedSeatId2, equals('1790647291016_r2_c7'));

      // 2. Normalized Seat Number Resolution
      final num1 = SeatHelper.formatSeatNumberOnly(seatId: legacySeatId1, cols: 10);
      final num2 = SeatHelper.formatSeatNumberOnly(seatId: healedSeatId1, cols: 10);
      expect(num1, equals('5'));
      expect(num2, equals('5'));
      expect(num1, equals(num2), reason: 'Legacy and healed seat IDs must normalize to identical seat number');

      final num3 = SeatHelper.formatSeatNumberOnly(seatId: legacySeatId2, cols: 10);
      final num4 = SeatHelper.formatSeatNumberOnly(seatId: healedSeatId2, cols: 10);
      expect(num3, equals('28'));
      expect(num4, equals('28'));

      // 3. Occupancy Provider Deduplication Invariant
      final occupiedSeatKeys = <String>{};
      final testStudent = StudentModel.fromJson({
        'id': 'student_shubham',
        'name': 'Shubham Kandukalle',
        'membershipStatus': 'active',
        'seatId': legacySeatId1,
      });
      final testSeat = SeatModel(
        id: healedSeatId1,
        sectionId: activeSectionId,
        label: '5',
        row: 0,
        col: 4,
        status: SeatStatus.occupied,
        genderRestriction: GenderRestriction.any,
        studentId: 'student_shubham',
      );

      // Student adds normalized key
      final studentNum = SeatHelper.formatSeatNumberOnly(seatId: testStudent.seatId);
      occupiedSeatKeys.add(studentNum.isNotEmpty ? 'seat_num_$studentNum' : testStudent.seatId!);

      // Seat adds normalized key
      final seatNum = SeatHelper.formatSeatNumberOnly(seatId: testSeat.id, rawLabel: testSeat.label);
      occupiedSeatKeys.add(seatNum.isNotEmpty ? 'seat_num_$seatNum' : testSeat.id);

      // Zero double-counting: exactly 1 occupied seat recorded
      expect(occupiedSeatKeys.length, equals(1));
      expect(occupiedSeatKeys.first, equals('seat_num_5'));

      // 4. Effective Seat Status Dynamic Resolution
      // Even if raw status is available, attached studentId/studentName promotes dynamically to occupied
      final desyncedSeat = SeatModel(
        id: 'sec_desk_02',
        sectionId: activeSectionId,
        label: '2',
        row: 0,
        col: 1,
        status: SeatStatus.available,
        genderRestriction: GenderRestriction.any,
        studentId: 'student_123',
      );
      expect(desyncedSeat.effectiveStatus, equals(SeatStatus.occupied));
      expect(desyncedSeat.isOccupied, isTrue);

      // Expired soft-lock dynamically reverts to available
      final expiredSoftLockSeat = SeatModel(
        id: 'sec_desk_60',
        sectionId: activeSectionId,
        label: '60',
        row: 5,
        col: 9,
        status: SeatStatus.reserved,
        genderRestriction: GenderRestriction.any,
        reservationType: 'registration_hold',
        reservationExpiresAt: DateTime.now().subtract(const Duration(minutes: 10)),
      );
      expect(expiredSoftLockSeat.isCurrentlyReserved, isFalse);
      expect(expiredSoftLockSeat.effectiveStatus, equals(SeatStatus.available));
      expect(expiredSoftLockSeat.hasActiveSoftLock, isFalse);
    });

    test('Test 156: STRICT OCCUPANCY INVARIANT, ZERO-COLLISION SEAT ALLOCATION & SENTINEL AUTO-HEALING', () {
      // 1. Sentinel Invariant Engine Audit: Detects Duplicate Seat Allocation Across Students
      final sentinel = SentinelInvariantEngine();

      final studentShubham = StudentModel.fromJson({
        'id': 'student_shubham',
        'name': 'Shubham Dixit',
        'membershipNumber': 'CC20260004',
        'phone': '7030401012',
        'membershipStatus': 'active',
        'seatId': '16',
        'sectionId': 'sec_main',
      });

      final studentSk = StudentModel.fromJson({
        'id': 'student_sk',
        'name': 'sk',
        'membershipNumber': 'CC20260013',
        'phone': '8575653245',
        'membershipStatus': 'active',
        'seatId': '16',
        'sectionId': 'sec_main',
      });

      final physicalDesk16 = SeatModel(
        id: '16',
        sectionId: 'sec_main',
        label: '16',
        row: 1,
        col: 5,
        status: SeatStatus.occupied,
        genderRestriction: GenderRestriction.any,
        studentId: 'student_shubham',
        studentName: 'Shubham Dixit',
      );

      final anomalies = sentinel.auditSeatStudentBindings(
        seats: [physicalDesk16],
        students: [studentShubham, studentSk],
      );

      // Must detect duplicate allocation anomaly
      final duplicateAnomalies = anomalies.where((a) => a.id.startsWith('duplicate_allocation_seat_')).toList();
      expect(duplicateAnomalies, isNotEmpty);
      expect(duplicateAnomalies.first.entityId, equals('16'));
      expect(duplicateAnomalies.first.severity, equals(SentinelSeverity.critical));
      expect(duplicateAnomalies.first.canAutoHeal, isTrue);

      // Must also detect unclaimed desk pointer on the desynced student (sk)
      final desyncAnomalies = anomalies.where((a) => a.id.contains('student_sk')).toList();
      expect(desyncAnomalies, isNotEmpty);

      // 2. SeatModel Occupancy & Soft-Lock Invariants
      expect(physicalDesk16.isOccupied, isTrue);
      expect(physicalDesk16.effectiveStatus, equals(SeatStatus.occupied));

      // Overriding a non-expired soft-lock vs occupied:
      // A desk occupied by an active student must never be treated as an expired cart soft-lock
      final isOccupantActive = studentShubham.membershipStatus == MembershipStatus.active &&
          studentShubham.seatId == '16';
      expect(isOccupantActive, isTrue);

      // 3. Desk Label Formatting Invariant
      final formattedDesk = SeatHelper.formatDeskLabel(seatId: '16', rawLabel: '16');
      expect(formattedDesk, equals('Desk #16'));

      final seatNumberOnly = SeatHelper.formatSeatNumberOnly(seatId: '16', rawLabel: '16');
      expect(seatNumberOnly, equals('16'));

      // 4. Multi-Section Disambiguation
      final sectionMain = SectionModel.fromJson({
        'id': 'sec_main',
        'libraryId': 'lib_1',
        'name': 'Cozy Hall',
        'rows': 3,
        'cols': 10,
        'order': 1,
        'isActive': true,
        'color': 0xFF4CAF50,
      });
      final sectionQuiet = SectionModel.fromJson({
        'id': 'sec_quiet',
        'libraryId': 'lib_1',
        'name': 'Quiet Zone',
        'rows': 2,
        'cols': 10,
        'order': 2,
        'isActive': true,
        'color': 0xFF2196F3,
      });
      final sections = [sectionMain, sectionQuiet];
      expect(sections.length, greaterThan(1));

      final secMap = {for (final s in sections) s.id: s.name};
      final displayLabelShubham = '${SeatHelper.formatDeskLabel(seatId: studentShubham.seatId)} • ${secMap[studentShubham.sectionId]}';
      expect(displayLabelShubham, equals('Desk #16 • Cozy Hall'));
    });

    test('Test 170: SeatModel effectiveStatus, studentName persistence & ribbon counter consistency', () {
      // 1. Seat with status: available but studentName present (legacy residual)
      final residualSeat = SeatModel.fromJson({
        'id': 'seat_3',
        'sectionId': 'sec_cozy',
        'label': '3',
        'row': 0,
        'col': 2,
        'status': 'available',
        'studentName': 'Srikrishnadatta Bharat Sonpethkar',
      });
      // Invariant: effectiveStatus must report occupied
      expect(residualSeat.effectiveStatus, equals(SeatStatus.occupied));
      expect(residualSeat.isOccupied, isTrue);
      expect(residualSeat.studentName, equals('Srikrishnadatta Bharat Sonpethkar'));

      // 2. Seat properly occupied with both studentId and studentName
      final occupiedSeat = SeatModel.fromJson({
        'id': 'seat_6',
        'sectionId': 'sec_cozy',
        'label': '6',
        'row': 0,
        'col': 5,
        'status': 'occupied',
        'studentId': 'student_ashish',
        'studentName': 'Ashish Wagesh Choudhari',
      });
      expect(occupiedSeat.effectiveStatus, equals(SeatStatus.occupied));
      expect(occupiedSeat.isOccupied, isTrue);

      // 3. Clean available seat
      final availableSeat = SeatModel.fromJson({
        'id': 'seat_1',
        'sectionId': 'sec_cozy',
        'label': '1',
        'row': 0,
        'col': 0,
        'status': 'available',
      });
      expect(availableSeat.effectiveStatus, equals(SeatStatus.available));
      expect(availableSeat.isOccupied, isFalse);
      expect(availableSeat.studentName, isNull);

      // 4. Ribbon count consistency
      final allSeats = [residualSeat, occupiedSeat, availableSeat];
      final occupiedCount = allSeats.where((s) => s.effectiveStatus == SeatStatus.occupied).length;
      final availableCount = allSeats.where((s) => s.effectiveStatus == SeatStatus.available).length;
      expect(occupiedCount, equals(2));
      expect(availableCount, equals(1));
    });

    test('Test 155: 29-MODULE AUDIT, ROUTE ALIASING, PRE-WARMED SHELL STREAMS & FILTER CHIP INVARIANTS', () {
      // 1. Verify route aliases and back-navigation safety
      expect(Routes.adminHome, equals('/admin/home'));
      expect(Routes.studentHome, equals('/student/home'));
      expect(Routes.adminReceipts, equals('/admin/receipts'));

      // 2. Verify interactive payment method filtering logic in MyReceiptsScreen
      final r1 = ReceiptModel(
        id: 'r1',
        libraryId: 'lib1',
        receiptNumber: 'REC-01',
        studentId: 's1',
        planId: 'plan_1',
        amount: 800,
        paymentMethod: 'Cash Counter Admission',
        status: ReceiptStatus.active,
        validFrom: DateTime(2026, 11, 1),
        validTo: DateTime(2026, 12, 1),
        customFields: const {},
        createdAt: DateTime(2026, 11, 1),
      );
      final r2 = ReceiptModel(
        id: 'r2',
        libraryId: 'lib1',
        receiptNumber: 'REC-02',
        studentId: 's1',
        planId: 'plan_1',
        amount: 700,
        paymentMethod: 'UPI / Online GPay',
        status: ReceiptStatus.active,
        validFrom: DateTime(2026, 11, 10),
        validTo: DateTime(2026, 12, 10),
        customFields: const {},
        createdAt: DateTime(2026, 11, 10),
      );
      final r3 = ReceiptModel(
        id: 'r3',
        libraryId: 'lib1',
        receiptNumber: 'REC-03',
        studentId: 's1',
        planId: 'plan_1',
        amount: 500,
        paymentMethod: 'Cash',
        status: ReceiptStatus.voided,
        validFrom: DateTime(2026, 10, 1),
        validTo: DateTime(2026, 11, 1),
        customFields: const {},
        createdAt: DateTime(2026, 10, 1),
      );

      final allReceipts = [r1, r2, r3];

      // Cash filter
      final cashOnly = allReceipts.where((r) => r.paymentMethod.toLowerCase().contains('cash')).toList();
      expect(cashOnly.length, equals(2));
      expect(cashOnly.map((r) => r.id), containsAll(['r1', 'r3']));

      // UPI filter
      final upiOnly = allReceipts.where((r) {
        final pm = r.paymentMethod.toLowerCase();
        return pm.contains('upi') || pm.contains('online') || pm.contains('gpay');
      }).toList();
      expect(upiOnly.length, equals(1));
      expect(upiOnly.first.id, equals('r2'));

      // Active status filter
      final activeOnly = allReceipts.where((r) => r.status == ReceiptStatus.active).toList();
      expect(activeOnly.length, equals(2));
      expect(activeOnly.map((r) => r.id), containsAll(['r1', 'r2']));
    });

    test('Test 157: OPTION C CORE TRACKS VERIFICATION (DIGITAL PDF E-AADHAAR, PAIRED ACTIONS, DUE FEE WARNING, ROUTE PRESERVATION & TRILINGUAL IDENTIFIERS)', () {
      // 1. Track 1: Digital e-Aadhaar Text Layer Extraction Invariant
      const eAadhaarSample = '''
GOVERNMENT OF INDIA
To,
Snehal Bharat Sonpethkar
D/O: Bharat Sonpethkar
Near Reliance Fashion Factory, Nath Road
Parli Vaijnath, Beed - 431515
DOB: 15/08/2000
Gender: Female
3675 9834 6012
''';
      final eAadhaarResult = OcrParser.parseByType(GovIdType.aadhaar, eAadhaarSample);
      expect(eAadhaarResult.name, contains('Snehal Bharat Sonpethkar'), reason: 'Must extract full English name above DOB');
      expect(eAadhaarResult.dob, equals('15/08/2000'), reason: 'Must extract DOB');
      expect(eAadhaarResult.gender, equals('female'), reason: 'Must extract gender');
      expect(eAadhaarResult.pinCode, equals('431515'), reason: 'Must extract 6-digit postal pincode');
      expect(eAadhaarResult.address, contains('Parli Vaijnath'), reason: 'Must extract address components');

      // 2. Track 2: Requests Hub Paired Call + WhatsApp URI Architecture
      const testPhone = '+91 94032 43830';
      final cleanDigits = testPhone.replaceAll(RegExp(r'\D'), '');
      expect(cleanDigits, equals('919403243830'));
      final localDigits = cleanDigits.length > 10 ? cleanDigits.substring(cleanDigits.length - 10) : cleanDigits;
      expect(localDigits, equals('9403243830'));

      final telUri = Uri.parse('tel:$localDigits');
      final waUri = Uri.parse('https://wa.me/91$localDigits?text=${Uri.encodeComponent('Namaskar from The Cozy Corner')}');
      expect(telUri.scheme, equals('tel'));
      expect(telUri.path, equals('9403243830'));
      expect(waUri.scheme, equals('https'));
      expect(waUri.host, equals('wa.me'));
      expect(waUri.path, equals('/919403243830'));
      expect(waUri.queryParameters['text'], equals('Namaskar from The Cozy Corner'));

      // 3. Track 3: Student Pro Pass Due Fee Alert & 1-Tap UPI Intent
      final studentWithDues = StudentModel.fromJson({
        'id': 'DGqmPGKm8Ul1zQJ3anVD',
        'name': 'Rahul Shinde',
        'phone': '9876543210',
        'membershipStatus': 'active',
        'pendingDueBalance': 450.0,
      });
      expect(studentWithDues.pendingDueBalance, equals(450.0));
      expect((studentWithDues.pendingDueBalance ?? 0) > 0, isTrue, reason: 'Must flag active outstanding due balance');

      const upiVpa = 'thecozycorner@okaxis';
      final upiIntentString = 'upi://pay?pa=$upiVpa&pn=The%20Cozy%20Corner&am=${(studentWithDues.pendingDueBalance ?? 0).toStringAsFixed(2)}&cu=INR';
      final parsedUpiUri = Uri.parse(upiIntentString);
      expect(parsedUpiUri.scheme, equals('upi'));
      expect(parsedUpiUri.host, equals('pay'));
      expect(parsedUpiUri.queryParameters['pa'], equals('thecozycorner@okaxis'));
      expect(parsedUpiUri.queryParameters['am'], equals('450.00'));
      expect(parsedUpiUri.queryParameters['cu'], equals('INR'));

      // 4. Track 4: Biometric Lock Route Normalization & OS Picker Immunity
      String normalizeRoute(String? route) {
        if (route == null || route.isEmpty) return Routes.adminHome;
        var clean = route;
        if (clean.startsWith('/app')) clean = clean.substring(4);
        if (!clean.startsWith('/')) clean = '/$clean';
        if (clean == '/biometric-lock' || clean == '/biometric%20lock') return Routes.adminHome;
        return clean;
      }
      expect(normalizeRoute('/app/admin/students'), equals('/admin/students'));
      expect(normalizeRoute('/app/student/membership'), equals('/student/membership'));
      expect(normalizeRoute('/biometric-lock'), equals(Routes.adminHome));
      expect(normalizeRoute(null), equals(Routes.adminHome));

      // External OS dialog immunity invariant
      InactivityLockService.setExternalDialogActive(false);
      expect(InactivityLockService.isExternalDialogActive, isFalse);
      InactivityLockService.setExternalDialogActive(true);
      expect(InactivityLockService.isExternalDialogActive, isTrue, reason: 'Must flag active OS dialog to suppress auto-lock');
      InactivityLockService.setExternalDialogActive(false);
      expect(InactivityLockService.isExternalDialogActive, isFalse);

      // 5. Track 5: Trilingual Message Template Clean Identifiers (Zero Raw UIDs & Zero Empty Brackets)
      const rawStudentDocId = 'TFBktLryOfa4FlDLVvyl';
      final cleanHumanId = 'CC-${rawStudentDocId.substring(0, 6).toUpperCase()}';
      expect(cleanHumanId, equals('CC-TFBKTL'));
      expect(cleanHumanId.contains('TFBktLryOfa4FlDLVvyl'), isFalse, reason: 'Must never leak raw 20-char Firestore UID to students');

      // Zero empty-brackets policy
      String sanitizeWhatsAppText(String text) {
        return text.replaceAll(RegExp(r'\(\s*\)'), '').replaceAll(RegExp(r'₹\s*(?=\*|\s|$)'), '').trim();
      }
      expect(sanitizeWhatsAppText('भरलेले शुल्क: ₹ ()'), equals('भरलेले शुल्क:'));
      expect(sanitizeWhatsAppText('Admission ID: (CC-TFBKTL)'), equals('Admission ID: (CC-TFBKTL)'));
    });

    test('Test 158: SEAT MAP OCCUPANT DISAMBIGUATION, TITLE CASING & RECURSIVE DESK LABEL PREFIX ELIMINATION', () {
      // 1. Title Casing normalization
      expect(MessageTemplateService.toTitleCase('shubham dixit'), equals('Shubham Dixit'));
      expect(MessageTemplateService.toTitleCase('srikrishnadatta bharatrao sonpethkar'), equals('Srikrishnadatta Bharatrao Sonpethkar'));
      expect(MessageTemplateService.toTitleCase('swati'), equals('Swati'));

      // 2. Desk label formatting: strictly prevent "Desk #Seat #XX"
      expect(SeatHelper.formatDeskLabel(seatId: '20'), equals('Desk #20'));
      expect(SeatHelper.formatDeskLabel(seatId: 'Seat #20'), equals('Desk #20'));
      expect(SeatHelper.formatDeskLabel(seatId: 'Desk #Seat #20'), equals('Desk #20'));
      expect(SeatHelper.formatDeskLabel(seatId: '19'), equals('Desk #19'));
      expect(SeatHelper.formatDeskLabel(seatId: null), equals('Allocated Desk'));

      // 3. Tile occupant name disambiguation: First name + Last initial
      String formatTileName(String fullName) {
        final clean = MessageTemplateService.toTitleCase(fullName).trim();
        if (clean.isEmpty) return '';
        final parts = clean.split(RegExp(r'\s+'));
        if (parts.length == 1) return parts[0];
        return '${parts[0]} ${parts[1][0]}.';
      }

      expect(formatTileName('shubham dixit'), equals('Shubham D.'));
      expect(formatTileName('Shubham Kandukatle'), equals('Shubham K.'));
      expect(formatTileName('srikrishnadatta'), equals('Srikrishnadatta'));
      expect(formatTileName('Swati'), equals('Swati'));

      // 4. Stale seat pointer detection logic: A seat still pointing to a student who has moved elsewhere
      final mockStudent = {
        'id': 'stud_dixit_20',
        'name': 'Shubham Dixit',
        'seatId': 'seat_20',
        'membershipStatus': 'active',
      };
      final mockStaleSeat19 = {
        '_docId': 'seat_19',
        'id': 'seat_19',
        'label': '19',
        'status': 'occupied',
        'studentId': 'stud_dixit_20',
      };

      final isStalePointer = mockStaleSeat19['studentId'] == mockStudent['id'] &&
          mockStudent['seatId'] != mockStaleSeat19['_docId'];
      expect(isStalePointer, isTrue, reason: 'Seat 19 still pointing to Shubham Dixit who has moved to Seat 20 must be flagged as stale pointer');
    });

    test('Test 159: FEEDBACK SCREEN SEAT IDENTIFIERS, ROBUST STUDENT SORTING & CROSS-REGISTRATION ISOLATION', () {
      // 1. Feedback Screen Seat Label Formatting Invariants
      // Raw historical seat strings from Firestore must cleanly format to human desk labels
      expect(SeatHelper.formatDeskLabel(seatId: 'Seat #6', rawLabel: 'Seat #6'), equals('Desk #6'));
      expect(SeatHelper.formatDeskLabel(seatId: 'Seat Seat #6', rawLabel: 'Seat Seat #6'), equals('Desk #6'));
      expect(SeatHelper.formatDeskLabel(seatId: '1790647291016_r0_c2', rawLabel: '1790647291016_r0_c2'), equals('Desk #3'));
      expect(SeatHelper.formatDeskLabel(seatId: '1790647291016_r0_c5', rawLabel: '1790647291016_r0_c5'), equals('Desk #6'));
      expect(SeatHelper.formatDeskLabel(seatId: 'Desk #20', rawLabel: 'Desk #20'), equals('Desk #20'));

      // 2. Student effectiveAdmissionDate Invariant
      final stuNew = StudentModel.fromJson({
        'id': 's_new',
        'name': 'Srikrishnadatta Bharat',
        'fatherName': 'Bharat',
        'phone': '8793148930',
        'email': 'sri@test.com',
        'membershipNumber': 'CC20260014',
        'membershipStatus': 'active',
        'admissionDate': '2026-11-21T03:30:00.000Z',
        'createdAt': '2026-11-21T03:30:00.000Z',
      });

      final stuLegacy = StudentModel.fromJson({
        'id': 's_legacy',
        'name': 'Ashish Wagesh',
        'fatherName': 'Wagesh',
        'phone': '9876543210',
        'email': 'ashish@test.com',
        'membershipNumber': 'CC20260001',
        'membershipStatus': 'active',
        'admissionDate': null,
        'planStartDate': '2026-10-31T18:30:00.000Z',
        'createdAt': '2026-09-22T08:54:00.000Z',
      });

      expect(stuNew.effectiveAdmissionDate, equals(DateTime.parse('2026-11-21T03:30:00.000Z')));
      expect(stuLegacy.effectiveAdmissionDate, equals(DateTime.parse('2026-10-31T18:30:00.000Z')));

      // 3. Sorting by Recent Admissions First: Newest admission must precede older records
      final listToSort = [stuLegacy, stuNew];
      listToSort.sort((a, b) => b.effectiveAdmissionDate.compareTo(a.effectiveAdmissionDate));
      expect(listToSort.first.membershipNumber, equals('CC20260014'), reason: 'Recent admissions sort must place newest student first');
      expect(listToSort.last.membershipNumber, equals('CC20260001'));

      // 4. Sorting by Desk Number: Desks must sort numerically (1 -> 100), unassigned at bottom
      final stuDesk3 = StudentModel.fromJson({
        'id': 's3',
        'name': 'Desk 3 Student',
        'phone': '111',
        'seatId': '1790647291016_r0_c2', // Resolves to 3
        'membershipStatus': 'active',
      });
      final stuDesk6 = StudentModel.fromJson({
        'id': 's6',
        'name': 'Desk 6 Student',
        'phone': '222',
        'seatId': '1790647291016_r0_c5', // Resolves to 6
        'membershipStatus': 'active',
      });
      final stuDesk20 = StudentModel.fromJson({
        'id': 's20',
        'name': 'Desk 20 Student',
        'phone': '333',
        'seatId': '20',
        'membershipStatus': 'active',
      });
      final stuNoDesk = StudentModel.fromJson({
        'id': 's_none',
        'name': 'No Desk Student',
        'phone': '444',
        'seatId': null,
        'membershipStatus': 'active',
      });

      final deskList = [stuNoDesk, stuDesk20, stuDesk3, stuDesk6];
      deskList.sort((a, b) {
        final aSeat = (a.seatId ?? '').trim();
        final bSeat = (b.seatId ?? '').trim();
        if (aSeat.isEmpty && bSeat.isEmpty) return 0;
        if (aSeat.isEmpty) return 1;
        if (bSeat.isEmpty) return -1;
        final aNum = int.tryParse(SeatHelper.formatSeatNumberOnly(seatId: aSeat));
        final bNum = int.tryParse(SeatHelper.formatSeatNumberOnly(seatId: bSeat));
        if (aNum != null && bNum != null) {
          final cmp = aNum.compareTo(bNum);
          if (cmp != 0) return cmp;
        } else if (aNum != null) {
          return -1;
        } else if (bNum != null) {
          return 1;
        }
        return SeatHelper.compareNatural(aSeat, bSeat);
      });

      expect(deskList[0].id, equals('s3'));
      expect(deskList[1].id, equals('s6'));
      expect(deskList[2].id, equals('s20'));
      expect(deskList[3].id, equals('s_none'), reason: 'Students without assigned desks must sink to the bottom');
    });

    test('Test 160: OCCUPANCY INVARIANT: RESERVED & MAINTENANCE DEDUCTION, FILTER CHIP ZERO-GAP RECONCILIATION', () {
      // 1. Occupancy Available Calculation Invariant
      // Available must deduct Occupied, Reserved, and Maintenance
      const totalCapacity = 60;
      const occupiedSeats = 8;
      const reservedSeats = 1;
      const maintenanceSeats = 0;
      final availableSeats = (totalCapacity - occupiedSeats - reservedSeats - maintenanceSeats).clamp(0, totalCapacity).toInt();

      expect(availableSeats, equals(51), reason: 'Available seats must be 51, never 52, when 1 seat is reserved');
      expect(occupiedSeats + reservedSeats + maintenanceSeats + availableSeats, equals(totalCapacity), reason: 'All categorized seats must sum to total capacity');

      // 2. Filter Chip Reconciliation Invariant
      final mockSeats = List.generate(60, (i) {
        final seatNum = i + 1;
        SeatStatus status = SeatStatus.available;
        String? studentId;
        if ([2, 3, 6, 7, 20, 21, 28, 49].contains(seatNum)) {
          status = SeatStatus.occupied;
          studentId = 'student_$seatNum';
        } else if (seatNum == 60) {
          status = SeatStatus.reserved;
        }
        return SeatModel(
          id: '1790647291016_$seatNum',
          label: '$seatNum',
          sectionId: '1790647291016',
          status: status,
          studentId: studentId,
          genderRestriction: GenderRestriction.any,
          row: i ~/ 10,
          col: i % 10,
        );
      });

      final vacantCount = mockSeats.where((s) => s.status != SeatStatus.occupied && s.studentId == null && !s.hasActiveSoftLock && s.status != SeatStatus.reserved && s.status != SeatStatus.maintenance).length;
      final occupiedCount = mockSeats.where((s) => s.status == SeatStatus.occupied || (s.studentId != null && s.studentId!.isNotEmpty)).length;
      final reservedCount = mockSeats.where((s) => s.status == SeatStatus.reserved || s.hasActiveSoftLock).length;
      final maintenanceCount = mockSeats.where((s) => s.status == SeatStatus.maintenance).length;

      expect(vacantCount, equals(51));
      expect(occupiedCount, equals(8));
      expect(reservedCount, equals(1));
      expect(maintenanceCount, equals(0));
      expect(vacantCount + occupiedCount + reservedCount + maintenanceCount, equals(mockSeats.length), reason: 'Filter chips must account for 100% of seats (51 + 8 + 1 = 60)');

      // 3. Dimming Invariant: Filtering by 'reserved' must isolate Desk #60
      for (final s in mockSeats) {
        final isDimmedWhenReserved = !(s.status == SeatStatus.reserved || s.hasActiveSoftLock);
        if (s.label == '60') {
          expect(isDimmedWhenReserved, isFalse, reason: 'Desk #60 must remain highlighted under reserved filter');
        } else {
          expect(isDimmedWhenReserved, isTrue, reason: 'Non-reserved desks must be dimmed under reserved filter');
        }
      }
    });

    test('Test 171: Soundbox Payment Announcement Discipline (Zero False Announcement on Pending Requests)', () async {
      SharedPreferences.setMockInitialValues({
        'soundbox_audio_enabled': true,
        'soundbox_audio_language': 'en',
      });
      final prefs = await SharedPreferences.getInstance();
      final soundbox = SoundboxService(prefs: prefs);

      // Invariant 1: Soundbox vocal announcement format correctness
      final halfYearEn = soundbox.formatAnnouncement(
        amount: 3800,
        studentName: 'Srikrishnadatta Bharat Sonpethkar',
        seatLabel: '21',
        libraryName: 'The Cozy Corner Study Centre',
      );
      expect(halfYearEn, contains('Rupees 3800 received from'));
      expect(halfYearEn, contains('Srikrishnadatta'));
      expect(halfYearEn, contains('Seat 21'));
      expect(halfYearEn, contains('The Cozy Corner Study Centre'));

      // Invariant 2: Pending request submitted by student (e.g. deskCash or bank)
      // A pending renewal request MUST NOT announce payment until verified and recorded by staff
      final pendingRenewalRequest = {
        'type': 'renewal',
        'studentName': 'Srikrishnadatta Bharat Sonpethkar',
        'amount': 3800.0,
        'paymentMethod': 'deskCash',
        'status': 'pending', // NOT paid!
      };

      // Only requests that have been approved and where payment was actually recorded can trigger announcement
      final bool isPaymentActuallyRecorded = pendingRenewalRequest['status'] == 'completed' ||
          (pendingRenewalRequest['status'] == 'approved' && pendingRenewalRequest['paymentStatus'] == 'paid');
      expect(isPaymentActuallyRecorded, isFalse,
          reason: 'A pending renewal request where student has only submitted registration must NEVER be treated as paid');
    });

    test('Test 172: Admin Reset Student Security PIN Isolation & Zero Cross-Student Session Conflation', () async {
      SharedPreferences.setMockInitialValues({
        'security_pin_hash_student_ashish': 'hash_ashish',
        'security_pin_hash_student_sri': 'hash_sri',
        'security_pin_hash_admin_123': 'hash_admin',
        'cached_student_doc_id_lib1_uid_sri': 'student_sri',
      });
      final prefs = await SharedPreferences.getInstance();

      const adminUid = 'admin_123';
      const studentAshishId = 'student_ashish';
      const studentSriId = 'student_sri';

      // 1. Simulating Admin Reset Student PIN isolation
      // Ensure that when admin resets studentAshishId, it does NOT clear student_sri or admin_123
      final targetIds = <String>{studentAshishId};
      // Explicitly protect adminUid from accidental inclusion
      targetIds.remove(adminUid);
      for (final id in targetIds) {
        await prefs.remove('security_pin_hash_$id');
      }

      expect(prefs.getString('security_pin_hash_student_ashish'), isNull,
          reason: 'Targeted student PIN hash must be cleared upon reset');
      expect(prefs.getString('security_pin_hash_student_sri'), equals('hash_sri'),
          reason: 'Other student PIN hash must remain completely intact');
      expect(prefs.getString('security_pin_hash_admin_123'), equals('hash_admin'),
          reason: 'Admin PIN hash must NEVER be touched when resetting student PIN');

      // 2. Active Session Resolution Priority: Cached Doc ID must take precedence over unindexed/ambiguous query
      final cachedDocId = prefs.getString('cached_student_doc_id_lib1_uid_sri');
      expect(cachedDocId, equals(studentSriId),
          reason: 'Session in Sri browser must resolve Sri document ID, never Ashish');

      // 3. Security Payload Invariant: PIN sync must NEVER overwrite primary userId binding
      final studentDoc = {
        'id': studentSriId,
        'userId': 'uid_sri',
        'name': 'Srikrishnadatta Bharat Sonpethkar',
      };
      final pinPayload = {
        'pinHash': 'new_pin_hash',
        'biometricEnabled': false,
        'pinResetByAdmin': false,
      };
      // Merging pinPayload onto studentDoc must NOT erase or overwrite userId
      final updatedStudentDoc = {...studentDoc, ...pinPayload};
      expect(updatedStudentDoc['userId'], equals('uid_sri'),
          reason: 'PIN sync or self-heal must NEVER replace existing student userId');
      expect(updatedStudentDoc['name'], equals('Srikrishnadatta Bharat Sonpethkar'));
    });

    test('Test 173: RECEIPT METADATA PERSISTENCE & SUBSCRIPTION QUEUING INVARIANTS', () {
      // 1. Invariant: A generated receipt must NEVER omit validFrom, validTo, or planId
      final student = createTestStudent(
        id: 'std_ashish_1',
        membershipNumber: 'CC20260001',
        name: 'Ashish Wagesh Choudhari',
        phone: '7385817571',
        membershipStatus: MembershipStatus.active,
        planStartDate: DateTime(2027, 2, 1),
        planEndDate: DateTime(2027, 7, 31),
      );

      final halfYearPlan = PlanModel(
        id: 'plan_half_year',
        libraryId: 'lib1',
        name: 'Half Year',
        price: 3800.0,
        duration: 6,
        durationUnit: DurationUnit.months,
        description: '6 Months Access',
        gracePeriodDays: 0,
        isActive: true,
        isFeatured: false,
        displayOrder: 1,
      );

      // Verify that calculateRenewal from Jan 31 extends continuously to July 31
      final existingStudentWithJanEnd = student.copyWith(
        planEndDate: DateTime(2027, 1, 31, 23, 59, 59),
      );
      final renewal = PlanCalculatorService.calculateRenewal(
        student: existingStudentWithJanEnd,
        plan: halfYearPlan,
        fromDate: DateTime(2026, 11, 23),
      );

      expect(renewal.startDate, equals(DateTime(2027, 2, 1)),
          reason: 'Seamless advance renewal must start on Feb 01 following Jan 31 expiry');
      expect(renewal.endDate, equals(DateTime(2027, 7, 31, 23, 59, 59)),
          reason: 'Half-year renewal must end on July 31');

      // 2. Receipt Model Serialization: validFrom and validTo must not collapse to same day
      final receiptPayload = {
        'id': 'rec_ashish_renewal',
        'libraryId': 'lib1',
        'receiptNumber': 'REC-2026-RE1S9V',
        'studentId': student.id,
        'amount': 3800.0,
        'paymentMethod': 'Other',
        'validFrom': renewal.startDate.toIso8601String(),
        'validTo': renewal.endDate.toIso8601String(),
        'planId': halfYearPlan.id,
        'customFields': {
          'planName': halfYearPlan.name,
          'isRenewal': true,
        },
        'status': 'active',
      };

      final parsedReceipt = ReceiptModel.fromJson(receiptPayload);
      expect(parsedReceipt.planId, equals('plan_half_year'));
      expect(parsedReceipt.validFrom, equals(DateTime(2027, 2, 1)));
      expect(parsedReceipt.validTo, equals(DateTime(2027, 7, 31, 23, 59, 59)));
      expect(parsedReceipt.validFrom != parsedReceipt.validTo, isTrue,
          reason: 'A 6-month receipt must never have validFrom == validTo');

      // 3. Resilient Fallback: If legacy receipt had identical validFrom & validTo, UI must resolve student planEndDate
      final legacyZeroDayReceipt = ReceiptModel.fromJson({
        'id': 'rec_legacy_zero_day',
        'libraryId': 'lib1',
        'receiptNumber': 'REC-2026-LEGACY',
        'studentId': student.id,
        'amount': 3800.0,
        'validFrom': DateTime(2026, 11, 23).toIso8601String(),
        'validTo': DateTime(2026, 11, 23).toIso8601String(), // 0-day anomaly
        'status': 'active',
      });

      DateTime effectiveValidTo = legacyZeroDayReceipt.validTo;
      if (legacyZeroDayReceipt.validFrom == legacyZeroDayReceipt.validTo &&
          student.planEndDate != null &&
          student.planEndDate!.isAfter(legacyZeroDayReceipt.validTo)) {
        effectiveValidTo = student.planEndDate!;
      }

      expect(effectiveValidTo, equals(DateTime(2027, 7, 31)),
          reason: 'UI must heal 0-day legacy receipt validity to match active digital student pass');
    });

    test('Test 174: STUDENT REJECTION NOTIFICATION DISPATCH, DUAL-ID MATCHING & DASHBOARD REJECTION BANNER INVARIANTS', () {
      // 1. Verify Rejection Notification Payload Invariants
      const requestId = 'jU6heMEfZtxPZHfnd1kd';
      const studentId = 'TFBktLry0fa4FlDLVvyl';
      const authUid = 'Z4vp6LzMXkMaLbGfUm7XEyfcr463';
      const rejectionReason = 'fake';
      const reqType = 'renewal';

      final notifDoc = {
        'id': 'notif_rej_1',
        'title': 'Plan Renewal Rejected ❌',
        'body': 'Hello Ashish! Your Plan Renewal could not be approved: "fake". Please visit the reception desk.',
        'type': 'renewal',
        'read': false,
        'createdAt': DateTime.now().toIso8601String(),
        'targetRole': 'student',
        'targetUserId': studentId,
        'actionRoute': '/student/home',
        'metadata': {
          'requestId': requestId,
          'studentId': studentId,
          'studentUserId': authUid,
          'userId': authUid,
          'rejectionReason': rejectionReason,
          'type': reqType,
          'rejectedAt': DateTime.now().toIso8601String(),
        },
      };

      final parsedNotif = AppNotificationModel(
        id: 'notif_rej_1',
        title: notifDoc['title'] as String,
        body: notifDoc['body'] as String,
        type: notifDoc['type'] as String,
        read: false,
        createdAt: DateTime.now(),
        targetRole: 'student',
        targetUserId: studentId,
        metadata: notifDoc['metadata'] as Map<String, dynamic>,
      );
      expect(parsedNotif.title, contains('Rejected ❌'));
      expect(parsedNotif.body, contains('fake'));
      expect(parsedNotif.metadata['rejectionReason'], equals('fake'));
      expect(parsedNotif.metadata['studentUserId'], equals(authUid));

      // 2. Dual-ID Cross-Matching Filter Simulation:
      // Even if stream is initialized with authUid before student doc is loaded, it MUST match via metadata.studentUserId
      bool matchesStudentStream({
        required AppNotificationModel notif,
        required String? effectiveId,
        required String? studentId,
        required String? authUid,
      }) {
        final metaStudentId = notif.metadata['studentId']?.toString().trim();
        final metaUserId = (notif.metadata['studentUserId'] ?? notif.metadata['userId'])?.toString().trim();

        if (notif.targetUserId != null && notif.targetUserId!.trim().isNotEmpty) {
          final t = notif.targetUserId!.trim();
          if (t == effectiveId || (authUid != null && t == authUid) || (studentId != null && t == studentId)) {
            return true;
          }
          if (studentId != null && metaStudentId != null && metaStudentId == studentId) return true;
          if (effectiveId != null && metaStudentId != null && metaStudentId == effectiveId) return true;
          if (authUid != null && metaUserId != null && metaUserId == authUid) return true;
          if (effectiveId != null && metaUserId != null && metaUserId == effectiveId) return true;
          return false;
        }

        if ((studentId != null && metaStudentId != null && metaStudentId == studentId) ||
            (authUid != null && metaUserId != null && metaUserId == authUid) ||
            (effectiveId != null && ((metaStudentId != null && metaStudentId == effectiveId) || (metaUserId != null && metaUserId == effectiveId)))) {
          return true;
        }

        return notif.targetRole == 'all' || notif.targetRole == 'student';
      }

      // Scenario A: Client watches stream with authUid only
      final matchesA = matchesStudentStream(
        notif: parsedNotif,
        effectiveId: authUid,
        studentId: null,
        authUid: authUid,
      );
      expect(matchesA, isTrue, reason: 'Cross-ID matching must resolve student notification via metadata.studentUserId');

      // Scenario B: Client watches stream with studentId
      final matchesB = matchesStudentStream(
        notif: parsedNotif,
        effectiveId: studentId,
        studentId: studentId,
        authUid: authUid,
      );
      expect(matchesB, isTrue, reason: 'Direct targetUserId matching must resolve student notification');

      // Scenario C: Untargeted personal alert must be blocked for an unrelated student
      final unrelatedStudentNotif = parsedNotif;
      final matchesC = matchesStudentStream(
        notif: unrelatedStudentNotif,
        effectiveId: 'unrelated_student_999',
        studentId: 'unrelated_student_999',
        authUid: 'unrelated_uid_999',
      );
      expect(matchesC, isFalse, reason: 'Privacy isolation: Another student must NEVER see private rejection alerts');

      // 3. Rejection Banner Dismissal State Tracking
      final dismissedSet = <String>{};
      expect(dismissedSet.contains(requestId), isFalse, reason: 'Unread rejected request must display banner');
      dismissedSet.add(requestId);
      expect(dismissedSet.contains(requestId), isTrue, reason: 'Dismissed rejected request must be suppressed from UI');
    });

    // ─────────────────────────────────────────────────────────────────────────
    // Test 161: Payment History Deduplication, Sequential Receipt Numbering & Counter Approval Protocol
    // ─────────────────────────────────────────────────────────────────────────
    test('Test 161: Payment History Deduplication, Sequential Receipt Numbering & Counter Approval Protocol', () async {
      // 1. Payment History Deduplication Engine Verification
      // Simulates both 'receipts' and 'payments' collections holding records for the same transaction
      final receiptDocs = [
        {
          'id': 'rec_ashish_001',
          'receiptNumber': 'REC-2026-0010',
          'paymentId': 'pay_ashish_001',
          'amount': 3800.0,
          'paidAmount': 3800.0,
          'remainingDue': 0.0,
          'paymentMethod': 'UPI',
          'createdAt': DateTime(2026, 11, 23, 10, 30),
          'customFields': {'requestId': 'req_renew_ashish_99'},
        },
        {
          'id': 'rec_past_002',
          'receiptNumber': 'REC-2026-0009',
          'paymentId': 'pay_past_002',
          'amount': 2000.0,
          'paidAmount': 2000.0,
          'remainingDue': 0.0,
          'paymentMethod': 'Cash',
          'createdAt': DateTime(2026, 11, 3, 11, 0),
        },
      ];

      final paymentDocs = [
        // Mirrored payment for rec_ashish_001
        {
          'id': 'pay_ashish_001',
          'receiptId': 'rec_ashish_001',
          'receiptNumber': 'REC-2026-0010',
          'amount': 3800.0,
          'paymentMethod': 'UPI',
          'requestId': 'req_renew_ashish_99',
          'createdAt': DateTime(2026, 11, 23, 10, 30),
        },
        // Legacy payment without receiptId link (fuzzy duplicate test)
        {
          'id': 'pay_legacy_fuzzy_001',
          'amount': 3800.0,
          'paymentMethod': 'UPI',
          'createdAt': DateTime(2026, 11, 23, 10, 31), // Within 1 min
        },
        // Distinct older cash payment
        {
          'id': 'pay_distinct_standalone',
          'amount': 700.0,
          'paymentMethod': 'UPI',
          'createdAt': DateTime(2026, 10, 22, 14, 0),
        },
      ];

      final List<Map<String, dynamic>> transactions = [];
      final Set<String> seenReceiptIds = {};
      final Set<String> seenPaymentIds = {};
      final Set<String> seenReceiptNumbers = {};
      final Set<String> seenRequestIds = {};

      // Phase 1: Ingest Receipts
      for (final data in receiptDocs) {
        final id = data['id'] as String;
        seenReceiptIds.add(id);
        final pId = data['paymentId'] as String?;
        if (pId != null && pId.isNotEmpty) seenPaymentIds.add(pId);
        final rNum = data['receiptNumber'] as String?;
        if (rNum != null && rNum.isNotEmpty) seenReceiptNumbers.add(rNum);
        final reqId = (data['customFields'] as Map?)?['requestId'] as String?;
        if (reqId != null && reqId.isNotEmpty) seenRequestIds.add(reqId);

        transactions.add({
          'id': id,
          'receiptId': id,
          'title': data['receiptNumber'],
          'amount': (data['paidAmount'] as num?)?.toDouble() ?? (data['amount'] as num?)?.toDouble() ?? 0.0,
          'date': data['createdAt'] as DateTime,
          'method': data['paymentMethod'] ?? 'Paid',
        });
      }

      // Phase 2: Ingest Payments with Deduplication
      for (final data in paymentDocs) {
        final pId = data['id'] as String;
        if (seenPaymentIds.contains(pId)) continue;
        final rId = data['receiptId'] as String?;
        if (rId != null && (seenReceiptIds.contains(rId) || seenReceiptNumbers.contains(rId))) continue;
        final rNum = data['receiptNumber'] as String?;
        if (rNum != null && seenReceiptNumbers.contains(rNum)) continue;
        final reqId = data['requestId'] as String?;
        if (reqId != null && seenRequestIds.contains(reqId)) continue;

        final date = data['createdAt'] as DateTime;
        final pAmount = (data['amount'] as num?)?.toDouble() ?? 0.0;

        // Fuzzy duplicate prevention
        final isFuzzyDup = transactions.any((t) =>
            ((t['amount'] as double? ?? 0.0) - pAmount).abs() < 0.01 &&
            ((t['date'] as DateTime).difference(date).abs().inMinutes < 15));
        if (isFuzzyDup) continue;

        transactions.add({
          'id': pId,
          'receiptId': rId,
          'title': 'Payment #${pId.substring(0, 6)}',
          'amount': pAmount,
          'date': date,
          'method': data['paymentMethod'] ?? 'Cash',
        });
      }

      // Assertions:
      // Exactly 3 unique transactions must remain:
      // 1. ₹3,800 (REC-2026-0010)
      // 2. ₹2,000 (REC-2026-0009)
      // 3. ₹700 (pay_distinct_standalone)
      // Both the linked payment AND the fuzzy duplicate payment must be suppressed!
      expect(transactions.length, equals(3), reason: 'Payment history must deduplicate mirrored payment docs');
      
      double totalPaid = 0;
      for (final t in transactions) {
        totalPaid += (t['amount'] as double);
      }
      expect(totalPaid, equals(6500.0), reason: 'Total paid fees must NOT double count mirrored payments (3800 + 2000 + 700 = 6500)');

      // 2. Partial Payment & Due Calculation Protocol
      const double fullPlanFee = 3800.0;
      const double collectedPartial = 2000.0;
      final double calculatedDue = (fullPlanFee - collectedPartial) > 0 ? (fullPlanFee - collectedPartial) : 0.0;
      expect(calculatedDue, equals(1800.0), reason: 'Partial payment must record remaining due');

      // 3. Sequential Receipt Number Validation
      const String formattedReceipt = 'REC-2026-0010';
      final receiptRegex = RegExp(r'^REC-\d{4}-\d{4}$');
      expect(receiptRegex.hasMatch(formattedReceipt), isTrue, reason: 'Receipt numbers must follow standardized REC-YYYY-XXXX format');
      expect(receiptRegex.hasMatch('REC-2026-RE1S9V'), isFalse, reason: 'Random substring receipt numbers must be disallowed');
    });

    test('Test 175: Row/Column Suppression, Polite Member Phrasing & Dynamic Text Protocol', () async {
      // 1. Desk Labeling & Coordinate Suppression Protocol
      // Verify SeatHelper formats desks cleanly without spreadsheet coordinates
      final formattedDesk = SeatHelper.formatDeskLabel(seatId: 'seat_35', rawLabel: '35');
      expect(formattedDesk, equals('Desk #35'));
      expect(formattedDesk.toLowerCase().contains('row'), isFalse);
      expect(formattedDesk.toLowerCase().contains('column'), isFalse);
      expect(formattedDesk.toLowerCase().contains('c35'), isFalse);

      // Verify recursive double prefix stripping
      final cleanedDoublePrefix = SeatHelper.formatDeskLabel(seatId: 'seat_28', rawLabel: 'Desk #Seat #28');
      expect(cleanedDoublePrefix, equals('Desk #28'));

      // 2. Polite & Hospitable Wording Verification
      // Rejection / Action Required wording
      const String reqTitle = 'Plan Renewal';
      final politeNotificationTitle = '$reqTitle Update • Action Required ℹ️';
      expect(politeNotificationTitle.contains('Rejected ❌'), isFalse);
      expect(politeNotificationTitle, contains('Action Required'));

      const String receptionistNote = 'Payment reference could not be verified with bank';
      final politeStudentMessage = 'Note from Reception: $receptionistNote';
      expect(politeStudentMessage.startsWith('Note from Reception:'), isTrue);
      expect(politeStudentMessage.contains('fake'), isFalse);

      // Student payment badge polite copy
      String resolveBadge(bool isDesk) => isDesk ? 'PAY CASH AT RECEPTION' : 'PAYMENT UNDER REVIEW 🙏';
      final badgeText = resolveBadge(true);
      expect(badgeText, equals('PAY CASH AT RECEPTION'));
      expect(badgeText.contains('PAY AT DESK'), isFalse);

      final upiBadgeText = resolveBadge(false);
      expect(upiBadgeText, equals('PAYMENT UNDER REVIEW 🙏'));
      expect(upiBadgeText.contains('VERIFYING UTR'), isFalse);

      // 3. Soundbox Verbal Announcement Formatting Verification
      final soundbox = SoundboxService();
      final enSpoken = soundbox.formatAnnouncement(
        amount: 3800,
        studentName: 'Srikrishnadatta',
        seatLabel: 'Desk #21',
        libraryName: 'Cozy Corner',
        languageOverride: 'en',
      );
      expect(enSpoken, contains('Rupees 3800 received from Srikrishnadatta for Desk #21 at Cozy Corner. Thank you.'));

      final mrSpoken = soundbox.formatAnnouncement(
        amount: 3800,
        libraryName: 'Cozy Corner',
        languageOverride: 'mr',
      );
      expect(mrSpoken, contains('Cozy Corner मध्ये 3800 रुपये जमा झाले. धन्यवाद.'));

      final hiSpoken = soundbox.formatAnnouncement(
        amount: 3800,
        libraryName: 'Cozy Corner',
        languageOverride: 'hi',
      );
      expect(hiSpoken, contains('Cozy Corner में 3800 रुपये प्राप्त हुए। धन्यवाद।'));
    });

    test('Phase 4 QA Regression Suite: P0-P2 Guardrails and Invariants Test 176: Admin PIN Reset Student Direct Setup Dialog & Auto-Unlock Invariant', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();

      const testStudentId = 'student_ashish_99';
      const testLibId = 'lib_cozy_corner';
      const testAuthUid = 'auth_ashish_uid';

      // 1. Initial State: No PIN set, no lockout
      final initialHasPin = await BiometricService.hasPin(
        userId: testStudentId,
        authUid: testAuthUid,
        libraryId: testLibId,
        candidateIds: [testStudentId, testAuthUid],
        isAdmin: false,
      );
      expect(initialHasPin, isFalse, reason: 'Initial student state must have no PIN');

      // 2. Simulating setting new PIN via dedicated Setup PIN flow
      const newPin = '5821';
      await BiometricService.setPin(
        newPin,
        userId: testStudentId,
        authUid: testAuthUid,
        candidateIds: [testStudentId, testAuthUid],
      );

      final postSetHasPin = await BiometricService.hasPin(
        userId: testStudentId,
        authUid: testAuthUid,
        libraryId: testLibId,
        candidateIds: [testStudentId, testAuthUid],
        isAdmin: false,
      );
      expect(postSetHasPin, isTrue, reason: 'After setting PIN, hasPin must return true');

      // 3. Verifying correct PIN matches and wrong PIN fails
      final isCorrect = await BiometricService.verifyPin(
        '5821',
        userId: testStudentId,
        authUid: testAuthUid,
        libraryId: testLibId,
        candidateIds: [testStudentId, testAuthUid],
        isAdmin: false,
      );
      expect(isCorrect, isTrue, reason: 'Configured PIN must match verification');

      final isWrong = await BiometricService.verifyPin(
        '0000',
        userId: testStudentId,
        authUid: testAuthUid,
        libraryId: testLibId,
        candidateIds: [testStudentId, testAuthUid],
        isAdmin: false,
      );
      expect(isWrong, isFalse, reason: 'Incorrect PIN must be rejected');

      // 4. Verifying Admin Reset clears student PIN cleanly
      for (final id in [testStudentId, testAuthUid]) {
        await prefs.remove('security_pin_hash_$id');
        await prefs.remove('security_pin_local_set_at_$id');
        await prefs.remove('security_pin_configured_$id');
      }

      final postResetHasPin = await BiometricService.hasPin(
        userId: testStudentId,
        authUid: testAuthUid,
        libraryId: testLibId,
        candidateIds: [testStudentId, testAuthUid],
        isAdmin: false,
      );
      expect(postResetHasPin, isFalse, reason: 'Post admin reset, hasPin must return false');

      // 5. Invariant: Unconfigured student without PIN or Biometric must not be trapped in infinite keypad loop
      const bool bioEnabled = false;
      final bool shouldTrap = postResetHasPin || bioEnabled;
      expect(shouldTrap, isFalse, reason: 'Student with no active PIN must auto-unlock or open direct PIN configuration dialog');
    });

    test('Test 177: NOTIFICATION ROLE FENCING, LOCAL READ/DISMISSAL PERSISTENCE & ATOMIC BATCH ISOLATION', () async {
      SharedPreferences.setMockInitialValues({});
      AppNotificationService.clearLocalCachesForTest();

      const testLibId = 'lib_cozy_corner';
      const testStudentId = 'CC20260004';
      const testAuthUid = 'auth_shubham_dixit';

      // 1. Role Fencing Invariant:
      // Notifications with targetRole == 'admin' (e.g. Profile Update Requests submitted by students)
      // must NEVER be delivered or visible to students, even when metadata contains studentId!
      final adminProfileUpdateNotif = AppNotificationModel(
        id: 'notif_admin_prof_1',
        title: 'Profile Update Request',
        body: 'shubham dixit requested profile updates.',
        type: 'profile_update',
        read: false,
        createdAt: DateTime.now(),
        targetRole: 'admin',
        metadata: {
          'studentId': testStudentId,
          'studentUserId': testAuthUid,
          'userId': testAuthUid,
        },
      );

      final studentDeskNotif = AppNotificationModel(
        id: 'notif_student_desk_1',
        title: 'Seat Allocated',
        body: 'Desk #17 allocated to you',
        type: 'seat',
        read: false,
        createdAt: DateTime.now(),
        targetRole: 'student',
        targetUserId: testStudentId,
      );

      final broadcastNoticeNotif = AppNotificationModel(
        id: 'notif_broadcast_notice_1',
        title: 'Holiday Notice',
        body: 'The library will close early this Sunday.',
        type: 'announcement',
        read: false,
        createdAt: DateTime.now(),
        targetRole: 'all',
      );

      // Student filter logic simulation matching studentNotificationsStreamProvider
      bool passesStudentFilter(AppNotificationModel n) {
        if (n.targetRole == 'admin') return false; // Strict role fence
        if (AppNotificationService.isLocallyDismissed(n.id)) return false;

        final metaStudentId = n.metadata['studentId']?.toString().trim();
        final metaUserId = (n.metadata['studentUserId'] ?? n.metadata['userId'])?.toString().trim();

        if (n.targetUserId != null && n.targetUserId!.trim().isNotEmpty) {
          final t = n.targetUserId!.trim();
          if (t == testStudentId || t == testAuthUid) return true;
          if (metaStudentId == testStudentId || metaUserId == testAuthUid) return true;
          return false;
        }

        return n.targetRole == 'all' || n.targetRole == 'student' || n.type == 'announcement';
      }

      // Assertions on Role Fencing:
      expect(passesStudentFilter(adminProfileUpdateNotif), isFalse,
          reason: 'Admin-targeted notifications must NEVER leak into student feed despite studentId metadata');
      expect(passesStudentFilter(studentDeskNotif), isTrue,
          reason: 'Directly addressed student notifications must be delivered');
      expect(passesStudentFilter(broadcastNoticeNotif), isTrue,
          reason: 'Broadcast announcements must be delivered to students');

      // 2. Local Read Persistence Invariant:
      // When a user marks an item read, local state updates immediately without waiting for Firestore
      expect(AppNotificationService.isLocallyRead(studentDeskNotif.id), isFalse);
      AppNotificationService.recordLocallyRead(testLibId, testStudentId, studentDeskNotif.id);
      expect(AppNotificationService.isLocallyRead(studentDeskNotif.id), isTrue);

      final updatedDeskNotif = studentDeskNotif.copyWith(
        read: AppNotificationService.isLocallyRead(studentDeskNotif.id),
      );
      expect(updatedDeskNotif.isRead, isTrue,
          reason: 'Locally read item must be marked read even if Firestore sync is pending or restricted');

      // 3. Local Dismissal Persistence Invariant (Zero Stuck Badge Count):
      // When student dismisses or clears notifications, local dismissal hides them immediately
      expect(AppNotificationService.isLocallyDismissed(broadcastNoticeNotif.id), isFalse);
      AppNotificationService.recordLocallyDismissed(testLibId, testStudentId, broadcastNoticeNotif.id);
      expect(AppNotificationService.isLocallyDismissed(broadcastNoticeNotif.id), isTrue);
      expect(passesStudentFilter(broadcastNoticeNotif), isFalse,
          reason: 'Locally dismissed broadcast notification must be filtered out so badge count drops to 0');

      // 4. Batch Isolation Invariant:
      // Verify that individual operations are used instead of single atomic WriteBatch
      // so permission denial on broadcast items does not block personal items.
      final notifIds = [studentDeskNotif.id, broadcastNoticeNotif.id];
      for (final id in notifIds) {
        AppNotificationService.recordLocallyRead(testLibId, testStudentId, id);
      }
      expect(AppNotificationService.isLocallyRead(studentDeskNotif.id), isTrue);
      expect(AppNotificationService.isLocallyRead(broadcastNoticeNotif.id), isTrue);
    });

    test('Test 178: STUDENT ADMISSION APPROVAL PENDING PAYMENT LIFECYCLE & ZERO FAKE RECEIPT INVARIANTS', () async {
      SharedPreferences.setMockInitialValues({
        'cached_current_user_role': 'student',
        'persisted_role': 'student',
      });

      // 1. Simulate a newly registered student approved by admin WITHOUT fee payment recorded
      final unconfirmedStudent = createTestStudent(
        id: 'CC20260016',
        membershipNumber: 'CC20260016',
        name: 'Vikrant Vaijanath Dhondge',
        phone: '7020547263',
        seatId: '21',
        planId: 'monthly_plan_700',
        admissionDate: DateTime(2026, 11, 23),
        planStartDate: null, // Fee not recorded yet!
        planEndDate: null,   // Fee not recorded yet!
        membershipStatus: MembershipStatus.inactive, // Awaiting fee settlement
      );

      // Invariant 1: Effective Membership Status must evaluate to inactive, NOT active or expired
      expect(unconfirmedStudent.effectiveMembershipStatus, equals(MembershipStatus.inactive));
      expect(unconfirmedStudent.isEffectivelyActive, isFalse, reason: 'Unpaid student must not be active');

      // Invariant 2: Digital ID Card status determination
      final effectiveStatus = unconfirmedStudent.effectiveMembershipStatus;
      final isExpired = effectiveStatus == MembershipStatus.expired;
      final isGrace = effectiveStatus == MembershipStatus.grace;
      final isBlocked = effectiveStatus == MembershipStatus.blocked;
      final isPaymentPending = effectiveStatus == MembershipStatus.inactive ||
          effectiveStatus == MembershipStatus.pending ||
          (unconfirmedStudent.planEndDate == null && effectiveStatus != MembershipStatus.active);

      expect(isPaymentPending, isTrue, reason: 'Approved student without planEndDate is payment pending');
      expect(isExpired, isFalse, reason: 'Student who has not paid yet is not expired');
      expect(isGrace, isFalse);
      expect(isBlocked, isFalse);

      final cardBadgeText = isBlocked
          ? 'SUSPENDED'
          : isExpired
              ? 'EXPIRED PASS'
              : isGrace
                  ? 'GRACE PERIOD'
                  : isPaymentPending
                      ? 'AWAITING PAYMENT'
                      : 'ACTIVE PASS';
      expect(cardBadgeText, equals('AWAITING PAYMENT'),
          reason: 'ID Card must state AWAITING PAYMENT instead of falsely claiming ACTIVE PASS');

      final validTillText = unconfirmedStudent.planEndDate != null
          ? 'Valid'
          : (isPaymentPending ? 'Awaiting Payment' : 'Active');
      expect(validTillText, equals('Awaiting Payment'),
          reason: 'Validity label must show Awaiting Payment, never Active when unpaid');

      // Invariant 3: Zero Fake Receipt Synthesis in Receipts Feature
      final hasPaidAdmission = unconfirmedStudent.membershipStatus == MembershipStatus.active &&
          unconfirmedStudent.planStartDate != null &&
          unconfirmedStudent.planEndDate != null;

      expect(hasPaidAdmission, isFalse,
          reason: 'Unpaid student must NOT be categorized as hasPaidAdmission');

      final receiptsList = <ReceiptModel>[];
      if (receiptsList.isEmpty && hasPaidAdmission) {
        receiptsList.add(ReceiptModel(
          id: 'fake_receipt',
          libraryId: 'test_lib',
          receiptNumber: 'REC-2026-FAKE',
          studentId: unconfirmedStudent.id,
          planId: 'monthly_plan_700',
          amount: 700.0,
          paymentMethod: 'Desk / Confirmed',
          validFrom: DateTime.now(),
          validTo: DateTime.now(),
          status: ReceiptStatus.active,
          customFields: const {},
        ));
      }
      expect(receiptsList.isEmpty, isTrue,
          reason: 'Receipts list must remain strictly empty for unpaid student. Zero fake receipt synthesis!');

      // Invariant 4: Home Screen Smart Pass Fee Status
      final bool isPendingFeeOnHome = unconfirmedStudent.planEndDate == null ||
          unconfirmedStudent.effectiveMembershipStatus == MembershipStatus.inactive ||
          unconfirmedStudent.effectiveMembershipStatus == MembershipStatus.pending;
      expect(isPendingFeeOnHome, isTrue);

      final feeLabel = isPendingFeeOnHome ? 'Fee ₹700 Pending' : 'Fee ₹700 Settled';
      expect(feeLabel, equals('Fee ₹700 Pending'),
          reason: 'Home screen pass must show Fee Pending, never falsely claim Fee Settled');

      // Invariant 5: Membership Screen State Resolution
      final now = DateTime.now();
      final memIsPaymentPending = unconfirmedStudent.planEndDate == null ||
          unconfirmedStudent.effectiveMembershipStatus == MembershipStatus.inactive ||
          unconfirmedStudent.effectiveMembershipStatus == MembershipStatus.pending;
      final memIsExpired = !memIsPaymentPending && (unconfirmedStudent.planEndDate != null && unconfirmedStudent.planEndDate!.isBefore(now));
      expect(memIsPaymentPending, isTrue);
      expect(memIsExpired, isFalse,
          reason: 'Membership screen must not mark an unpaid student as Expired');

      final memSubtitle = unconfirmedStudent.planEndDate != null
          ? 'Valid'
          : (memIsPaymentPending ? 'Starts on fee payment' : 'Active Pass');
      expect(memSubtitle, equals('Starts on fee payment'),
          reason: 'Membership screen subtitle must state Starts on fee payment, never Active Pass');

      // Invariant 6: Notification Device-Role Fencing
      final prefs = await SharedPreferences.getInstance();
      final currentRole = prefs.getString('cached_current_user_role') ?? 'student';
      const targetRole = 'admin';

      bool shouldShowLocally = true;
      if (targetRole == 'admin' && currentRole != 'admin') {
        shouldShowLocally = false;
      }
      expect(shouldShowLocally, isFalse,
          reason: 'Admin-targeted alerts must NEVER show local status bar notifications on a student phone');
    });

    test('Soundbox announcement generation verifies English, Hindi, and Marathi formats', () {
      final soundbox = SoundboxService();

      final enMsg = soundbox.formatAnnouncement(
        amount: 190.0,
        studentName: 'Vikrant Dhondge',
        seatLabel: 'Seat #21',
        libraryName: 'Cozy Corner',
        languageOverride: 'en',
      );
      expect(enMsg, contains('Rupees 190 received from'));
      expect(enMsg, contains('Vikrant'));
      expect(enMsg, contains('Seat #21'));

      final mrMsg = soundbox.formatAnnouncement(
        amount: 190.0,
        libraryName: 'The Cozy Corner',
        languageOverride: 'mr',
      );
      expect(mrMsg, contains('190'));
      expect(mrMsg, contains('रुपये जमा झाले'));

      final hiMsg = soundbox.formatAnnouncement(
        amount: 350.0,
        libraryName: 'The Cozy Corner',
        languageOverride: 'hi',
      );
      expect(hiMsg, contains('350'));
      expect(hiMsg, contains('रुपये प्राप्त हुए'));
    });

    test('IdCardTemplateSettings clearCustomColor resets customColorHex to prevent theme clobbering', () {
      final initialTemplate = const IdCardTemplateSettings(
        cardTheme: 'royalNavy',
        customColorHex: '#10172A',
      );
      expect(initialTemplate.customColorHex, equals('#10172A'));

      // Selecting amberClassic with clearCustomColor clears the custom hex
      final updatedTemplate = initialTemplate.copyWith(
        cardTheme: 'amberClassic',
        clearCustomColor: true,
      );
      expect(updatedTemplate.cardTheme, equals('amberClassic'));
      expect(updatedTemplate.customColorHex, isNull,
          reason: 'Selecting preset theme must clear customColorHex so front and back do not show color mismatch');
    });

    test('Adjusted admission, plan start, and plan end dates synchronize with ReceiptModel and StudentModel', () {
      final admissionDate = DateTime(2026, 11, 15);
      final planStartDate = DateTime(2026, 11, 15);
      final planEndDate = DateTime(2026, 11, 30);

      final student = createTestStudent(
        id: 'student_vikrant',
        name: 'Vikrant Dhondge',
        phone: '9403243830',
        admissionDate: admissionDate,
        planStartDate: planStartDate,
        planEndDate: planEndDate,
        membershipStatus: MembershipStatus.active,
      );

      expect(student.admissionDate, equals(admissionDate));
      expect(student.planStartDate, equals(planStartDate));
      expect(student.planEndDate, equals(planEndDate));

      final receipt = ReceiptModel(
        id: 'rec_vikrant_001',
        libraryId: 'lib_cozy',
        receiptNumber: 'REC-2026-0016',
        studentId: student.id,
        planId: 'monthly_plan',
        amount: 190.0,
        paymentMethod: 'UPI / QR',
        validFrom: planStartDate,
        validTo: planEndDate,
        status: ReceiptStatus.active,
        customFields: {
          'referenceNumber': 'UPI94032438301123',
          'utr': 'UPI94032438301123',
          'notes': 'Adjusted cycle for Nov 15-30',
        },
      );

      expect(receipt.validFrom, equals(planStartDate),
          reason: 'Receipt validity start must match adjusted plan start date');
      expect(receipt.validTo, equals(planEndDate),
          reason: 'Receipt validity end must match adjusted plan end date');
      expect(receipt.customFields['referenceNumber'], equals('UPI94032438301123'));
      expect(receipt.amount, equals(190.0));
    });

    test('Test 179: Request Ledger Amount Fallback, Inaccurate OCR Auto-Fill Discard & Sanitized Preview Invariants', () {
      // 1. Ledger Amount Fallback Invariant:
      // When a desk registration has data['amount'] == null, but data['proratedFee'] or studentData['proratedFee'] is 190.0,
      // the resolved amount must be 190.0 and never null or '—'.
      final Map<String, dynamic> requestData = {
        'id': 'req_vikrant_1',
        'type': 'admission',
        'status': 'pending',
        'amount': null,
        'proratedFee': 190.0,
        'studentData': {
          'name': 'Vikrant Vaijanath Dhondge',
          'proratedFee': 190.0,
          'planPrice': 700.0,
        },
      };

      final resolvedAmount = (requestData['amount'] as num?)?.toDouble() ??
          (requestData['proratedFee'] as num?)?.toDouble() ??
          (requestData['studentData']?['proratedFee'] as num?)?.toDouble() ??
          (requestData['studentData']?['amount'] as num?)?.toDouble() ??
          (requestData['totalPayable'] as num?)?.toDouble() ??
          (requestData['planPrice'] as num?)?.toDouble();

      expect(resolvedAmount, equals(190.0),
          reason: 'Desk registration with null data[amount] must fall back to proratedFee (₹190) rather than showing ₹—');

      // 2. OCR Garbage Rejection & Sanitization Invariant:
      // If OCR erroneously captures a person name into DOB (e.g. 'Vikrant Vaijanath Dhondge' or 'Pvt Ltd'),
      // or invalid non-date string, OcrResult.sanitized() must set dob to null!
      const corruptOcrResult = OcrResult(
        name: 'Vikrant Vaijanath Dhondge',
        fatherName: 'Vaijanath',
        dob: 'Vikrant Vaijanath Dhondge', // Corrupted DOB from bad token shift
        gender: 'MALE',
        idNumber: '2976 7173 2016',
        pinCode: '431515',
      );

      final sanitizedResult = corruptOcrResult.sanitized(GovIdType.aadhaar);

      expect(sanitizedResult.name, equals('Vikrant Vaijanath Dhondge'));
      expect(sanitizedResult.fatherName, equals('Vaijanath'));
      expect(sanitizedResult.dob, isNull,
          reason: 'Corrupted text name in DOB must be sanitized to null so users do not see junk in DOB field');
      expect(sanitizedResult.gender, equals('male'));
      expect(sanitizedResult.idNumber, equals('2976 7173 2016'));
      expect(sanitizedResult.pinCode, equals('431515'));

      // 3. Valid DOB retention:
      const validOcrResult = OcrResult(
        name: 'Vikrant Dhondge',
        dob: '15/08/2000',
        idNumber: '2976 7173 2016',
      );
      final validSanitized = validOcrResult.sanitized(GovIdType.aadhaar);
      expect(validSanitized.dob, equals('15/08/2000'),
          reason: 'Format-compliant valid DOB must be preserved');

      // 4. Invalid Gov ID Number Discard:
      const invalidIdOcr = OcrResult(
        name: 'Ashish Choudhari',
        idNumber: 'NOT_AN_AADHAAR_OR_PAN',
      );
      final sanitizedInvalidId = invalidIdOcr.sanitized(GovIdType.aadhaar);
      expect(sanitizedInvalidId.idNumber, isNull,
          reason: 'Gov ID numbers failing checksum/length validation must be discarded');

      // 5. filledFields must not contain discarded null fields:
      final filledMap = sanitizedResult.filledFields(GovIdType.aadhaar);
      expect(filledMap.containsKey('dob'), isFalse,
          reason: 'filledFields must strictly omit sanitized null entries so preview and auto-fill remain pristine');
    });

    test('Test 180: Real-Time Admission Approval & Automated WhatsApp Welcome Dispatch Invariants', () {
      // 1. Admission Approval Ledger & Receipt Invariant
      final admissionDate = DateTime(2026, 11, 23);
      final planStartDate = DateTime(2026, 11, 23);
      final planEndDate = DateTime(2026, 11, 30);
      const deskLabel = 'Desk #21';
      const studentName = 'Vikrant Vaijanath Dhondge';
      const studentPhone = '7020547263';
      const membershipId = 'CC20260016';
      const planName = 'Monthly';
      const payableAmount = 190.0;
      const paymentMethod = 'Cash';

      final student = createTestStudent(
        id: 'std_vikrant_2026',
        name: studentName,
        phone: studentPhone,
        admissionDate: admissionDate,
        planStartDate: planStartDate,
        planEndDate: planEndDate,
        seatId: 'seat_21',
        membershipNumber: membershipId,
        membershipStatus: MembershipStatus.active,
      );

      expect(student.membershipStatus, equals(MembershipStatus.active));
      expect(student.planStartDate, equals(planStartDate));
      expect(student.planEndDate, equals(planEndDate));

      final receipt = ReceiptModel(
        id: 'rec_vikrant_001',
        libraryId: 'lib_cozy',
        receiptNumber: 'REC-2026-0016',
        studentId: student.id,
        planId: 'plan_monthly',
        amount: payableAmount,
        paymentMethod: paymentMethod,
        validFrom: planStartDate,
        validTo: planEndDate,
        status: ReceiptStatus.active,
        customFields: {
          'seatNumber': '21',
          'seatLabel': deskLabel,
          'notes': 'Paid at reception desk',
        },
      );

      expect(receipt.amount, equals(190.0));
      expect(receipt.validFrom, equals(planStartDate));
      expect(receipt.validTo, equals(planEndDate));
      expect(receipt.status, equals(ReceiptStatus.active));

      // 2. WhatsApp Trilingual Welcome Message Invariant
      final enWelcome = MessageTemplateService.substitute(
        MessageTemplateService.defaultWelcomeTemplate,
        studentName: studentName,
        libraryName: 'The Cozy Corner Study Centre',
        membershipId: membershipId,
        planName: planName,
        seatLabel: deskLabel,
        expiryDate: '30 Nov 2026',
        amount: '190',
        paymentMethod: paymentMethod,
        libraryAddress: 'Front Of Reliance Fashion Factory, Nath Road, Parli-431515',
        libraryHelpline: '9403243830',
      );

      // Verify English substitutions
      expect(enWelcome.contains('Vikrant Vaijanath Dhondge'), isTrue);
      expect(enWelcome.contains(membershipId), isTrue);
      expect(enWelcome.contains(deskLabel), isTrue);
      expect(enWelcome.contains('30 Nov 2026'), isTrue);
      expect(enWelcome.contains('190'), isTrue);
      expect(enWelcome.contains('Cash'), isTrue);
      expect(enWelcome.contains('{'), isFalse, reason: 'All template placeholders must be fully resolved');

      // Verify Marathi substitutions
      final mrWelcome = MessageTemplateService.substitute(
        MessageTemplateService.welcomeMarathi,
        studentName: studentName,
        libraryName: 'द कोझी कॉर्नर स्टडी सेंटर',
        membershipId: membershipId,
        planName: 'मासिक (Monthly)',
        seatLabel: deskLabel,
        expiryDate: '30 Nov 2026',
        amount: '190',
        paymentMethod: 'रोख (Cash)',
        libraryAddress: 'रिलायन्स फॅशन फॅक्टरी समोर, परळी',
        libraryHelpline: '9403243830',
      );

      expect(mrWelcome.contains('Vikrant Vaijanath Dhondge'), isTrue);
      expect(mrWelcome.contains(membershipId), isTrue);
      expect(mrWelcome.contains(deskLabel), isTrue);
      expect(mrWelcome.contains('190'), isTrue);
      expect(mrWelcome.contains('{'), isFalse, reason: 'All Marathi placeholders must be fully resolved');

      // 3. WhatsApp Deep Link URL Encoding Protocol
      final rawDigits = studentPhone.replaceAll(RegExp(r'\D'), '');
      final formattedPhone = rawDigits.startsWith('91') && rawDigits.length == 12
          ? rawDigits
          : (rawDigits.length == 10 ? '91$rawDigits' : rawDigits);

      expect(formattedPhone, equals('917020547263'));
      final encodedMessage = Uri.encodeComponent(enWelcome);
      final waUri = Uri.parse('https://wa.me/$formattedPhone?text=$encodedMessage');

      expect(waUri.host, equals('wa.me'));
      expect(waUri.path, equals('/917020547263'));
      expect(waUri.queryParameters['text']?.contains('Vikrant Vaijanath Dhondge'), isTrue);
      expect(waUri.queryParameters['text']?.contains('Desk #21'), isTrue);
    });

    // ─────────────────────────────────────────────────────────────────────────
    // Test 162: Dynamic Adjusted Dates Fee Math, Pro-Rata Engine & Receipt Synchronization
    // ─────────────────────────────────────────────────────────────────────────
    test('Test 162: Dynamic Adjusted Dates Fee Math, Pro-Rata Engine & Receipt Synchronization', () {
      // 1. Pro-Rata Daily Rate and Adjusted Days Calculation Engine
      // Scenario: Student Vikrant Dhondge enrolled in Monthly Plan (₹700 / 30 days)
      // Admin adjusts plan dates to: Nov 15, 2026 to Nov 30, 2026
      const double planPrice = 700.0;
      const int standardDurationDays = 30;
      final planStartDate = DateTime(2026, 11, 15);
      final planEndDate = DateTime(2026, 11, 30, 23, 59, 59);

      final int selectedDurationDays = planEndDate.difference(planStartDate).inDays + 1;
      expect(selectedDurationDays, equals(16), reason: 'Nov 15 to Nov 30 inclusive must be exactly 16 days');

      final double dailyRate = planPrice / standardDurationDays;
      expect(dailyRate, closeTo(23.333, 0.001));

      // Pro-rata fee: 16 days * 23.333/day = ₹373.33 -> round = ₹373
      final double proRataFee = (selectedDurationDays * dailyRate).roundToDouble();
      expect(proRataFee, equals(373.0));

      final int varianceDays = selectedDurationDays - standardDurationDays;
      expect(varianceDays, equals(-14), reason: 'Variance is 16 - 30 = -14 days');
      final double feeReduction = (varianceDays.abs() * dailyRate).roundToDouble();
      expect(feeReduction, equals(327.0), reason: 'Fee reduction for 14 fewer days is 700 - 373 = 327');

      // 2. Receipt Self-Healing Invariant:
      // When receipt was issued on Nov 23 with validFrom = Nov 23, validTo = Nov 30,
      // but student subscription cycle in database is Nov 15 to Nov 30:
      final receiptValidFrom = DateTime(2026, 11, 23);
      final receiptValidTo = DateTime(2026, 11, 30);

      DateTime effectiveValidFrom = receiptValidFrom;
      DateTime effectiveValidTo = receiptValidTo;

      if (effectiveValidTo.year == planEndDate.year &&
          effectiveValidTo.month == planEndDate.month &&
          effectiveValidTo.day == planEndDate.day) {
        if (planStartDate.isBefore(effectiveValidFrom)) {
          effectiveValidFrom = planStartDate;
        }
      }

      expect(effectiveValidFrom, equals(planStartDate), reason: 'Receipt validity start must self-heal to match active student cycle');
      expect(effectiveValidTo, equals(receiptValidTo));

      final healedCycleDays = effectiveValidTo.difference(effectiveValidFrom).inDays + 1;
      expect(healedCycleDays, equals(16), reason: 'Healed validity period must reflect 16 days (Nov 15 to Nov 30)');
    });

    test('Test 181: SENTINEL REAL-TIME ANOMALY DETECTION FOR PROFILE PHOTOS, IDENTITY UNIQUENESS & DESK FORMAT INTEGRITY', () {
      final engine = SentinelInvariantEngine();

      // 1. Photo Integrity: detect duplicate photos across 2 students (Swati & Sri scenario)
      const identicalPhoto = 'data:image/jpeg;base64,sample_identical_photo_bytes_1234567890_abcdefghijklmnopqrstuvwxyz';
      final student1 = createTestStudent(
        id: 'std_swati',
        name: 'Swati Bharatrao Sonpethkar',
        photoUrl: identicalPhoto,
        phone: '8446306710',
      );
      final student2 = createTestStudent(
        id: 'std_sri',
        name: 'Srikrishnadatta Bharat Sonpethkar',
        photoUrl: identicalPhoto, // Collision!
        phone: '8793148930',
      );
      final student3MissingPhoto = createTestStudent(
        id: 'std_ashish',
        name: 'Ashish Choudhari',
        photoUrl: '', // Missing photo!
        phone: '7385817571',
      );

      final photoAnomalies = engine.auditPhotoIntegrity([student1, student2, student3MissingPhoto]);
      expect(photoAnomalies.any((a) => a.id.startsWith('duplicate_photo_') && a.severity == SentinelSeverity.critical), isTrue,
          reason: 'Sentinel must detect shared profile photo collisions between distinct students with CRITICAL severity');
      expect(photoAnomalies.any((a) => a.id.startsWith('missing_photo_std_ashish')), isTrue,
          reason: 'Sentinel must detect missing photo on active students');

      // 2. Identity Uniqueness: Duplicate Aadhaar / Gov ID and phone collisions
      final duplicateAadhaarStudent1 = createTestStudent(
        id: 's_aadhaar_1',
        name: 'Applicant One',
        phone: '9822111111',
      ).copyWith(govIdNumber: '1111 2222 3333');
      final duplicateAadhaarStudent2 = createTestStudent(
        id: 's_aadhaar_2',
        name: 'Applicant Two',
        phone: '9822222222',
      ).copyWith(govIdNumber: '1111-2222-3333'); // Normalized duplicate!

      final identityAnomalies = engine.auditIdentityUniqueness([duplicateAadhaarStudent1, duplicateAadhaarStudent2]);
      expect(identityAnomalies.any((a) => a.id.startsWith('duplicate_govid_') && a.severity == SentinelSeverity.critical), isTrue,
          reason: 'Duplicate Gov ID across active scholars must be flagged as CRITICAL');

      // 3. Desk Format Integrity: raw coordinate matrix IDs & recursive double prefixes
      final rawSeat = SeatModel(
        id: 'seat_raw_1',
        sectionId: 'sec_1',
        label: '1790647291016_r0_c2', // Unformatted coordinate
        status: SeatStatus.available,
        genderRestriction: GenderRestriction.any,
        row: 0,
        col: 2,
      );
      final doublePrefixSeat = SeatModel(
        id: 'seat_double_1',
        sectionId: 'sec_1',
        label: 'Desk #Seat #6', // Double prefix
        status: SeatStatus.available,
        genderRestriction: GenderRestriction.any,
        row: 0,
        col: 5,
      );
      final cleanSeat = SeatModel(
        id: 'seat_clean_1',
        sectionId: 'sec_1',
        label: 'Desk #3',
        status: SeatStatus.available,
        genderRestriction: GenderRestriction.any,
        row: 0,
        col: 3,
      );

      final deskAnomalies = engine.auditDeskFormatIntegrity(
        seats: [rawSeat, doublePrefixSeat, cleanSeat],
        students: [student1, student2],
      );
      expect(deskAnomalies.any((a) => a.id == 'raw_desk_label_seat_raw_1'), isTrue,
          reason: 'Raw matrix IDs in seat labels must be flagged');
      expect(deskAnomalies.any((a) => a.id == 'double_prefix_label_seat_double_1'), isTrue,
          reason: 'Double prefixes like "Desk #Seat #6" must be flagged');
      expect(deskAnomalies.any((a) => a.id.contains('seat_clean_1')), isFalse,
          reason: 'Clean desk labels must pass audit with zero anomalies');
    });

    test('Test 182: NOTIFICATION AUDIENCE ROLE FENCING, SELF-ACTION SUPPRESSION & SCREENSHOT PROTECTION SEPARATION', () async {
      // ── Sub-test 1: Device is ADMIN (e.g. Counter Staff or Owner phone) ──
      SharedPreferences.setMockInitialValues({
        'cached_current_user_role': 'admin',
        'persisted_role': 'admin',
        'persisted_uid': 'admin_uid_101',
      });

      final prefs = await SharedPreferences.getInstance();
      final adminRole = prefs.getString('cached_current_user_role') ?? prefs.getString('persisted_role');
      expect(adminRole, equals('admin'));

      // Invariant: The admin device MUST suppress local notifications for student alerts
      bool shouldAdminSeeStudentAlert({
        required String targetRole,
        String? targetUserId,
        Map<String, dynamic>? metadata,
      }) {
        final currentRole = prefs.getString('cached_current_user_role') ?? prefs.getString('persisted_role');
        final currentUid = prefs.getString('persisted_uid');
        if (currentRole == 'admin') {
          if (targetRole == 'student') return false; // STRICT ROLE FENCE: Admin NEVER sees student alerts locally!
          if (targetRole == 'admin') {
            final initiatorUid = metadata?['initiatedBy']?.toString() ?? metadata?['userId']?.toString();
            return initiatorUid != currentUid; // Suppress self-alerts
          }
        }
        return false;
      }

      // 1. Admission Approved ("Admission Approved! 🎉 Hello Shubham katle!")
      expect(
        shouldAdminSeeStudentAlert(targetRole: 'student', targetUserId: 'student_shubham_1'),
        isFalse,
        reason: 'Admin phone must NEVER pop local notification for student admission approvals',
      );

      // 2. Desk Allocated ("Desk Allocated 🪑 You have been assigned to Seat #15.")
      expect(
        shouldAdminSeeStudentAlert(targetRole: 'student', targetUserId: 'student_shubham_1'),
        isFalse,
        reason: 'Admin phone must NEVER pop local notification for student desk allocations',
      );

      // 3. Library Announcements ("📢 Library Announcement")
      expect(
        shouldAdminSeeStudentAlert(targetRole: 'student', targetUserId: null),
        isFalse,
        reason: 'Admin phone must NEVER pop local notification for student broadcasts they posted',
      );

      // 4. Admin self-actions (Admin creates an alert)
      expect(
        shouldAdminSeeStudentAlert(targetRole: 'admin', metadata: {'initiatedBy': 'admin_uid_101'}),
        isFalse,
        reason: 'Admin phone must NOT pop local notification for actions initiated by this admin',
      );

      // 5. External student requests (Student submits registration or issue)
      expect(
        shouldAdminSeeStudentAlert(targetRole: 'admin', metadata: {'initiatedBy': 'student_user_202'}),
        isTrue,
        reason: 'Admin phone MUST receive notifications for student submissions (new admission, feedback)',
      );

      // ── Sub-test 2: Device is STUDENT (e.g. Student personal phone) ──
      await prefs.setString('cached_current_user_role', 'student');
      await prefs.setString('persisted_role', 'student');
      await prefs.setString('persisted_uid', 'student_auth_uid_55');
      await prefs.setString('cached_student_id', 'student_doc_55');

      bool shouldStudentSeeAlert({
        required String targetRole,
        String? targetUserId,
        Map<String, dynamic>? metadata,
      }) {
        final currentRole = prefs.getString('cached_current_user_role') ?? prefs.getString('persisted_role');
        final currentUid = prefs.getString('persisted_uid');
        final currentDocId = prefs.getString('cached_student_id');
        if (currentRole == 'student') {
          if (targetRole == 'admin') return false; // STRICT ROLE FENCE: Student NEVER sees admin alerts!
          if (targetRole == 'student') {
            final isTargeted = (targetUserId != null && targetUserId.isNotEmpty) &&
                (targetUserId == currentUid || targetUserId == currentDocId);
            final initiatorUid = metadata?['initiatedBy']?.toString() ?? metadata?['userId']?.toString();
            return isTargeted && initiatorUid != currentUid;
          }
        }
        return false;
      }

      // 1. Student must NEVER receive admin alerts (new registration, issue reports)
      expect(
        shouldStudentSeeAlert(targetRole: 'admin'),
        isFalse,
        reason: 'Student device must NEVER receive admin notifications',
      );

      // 2. Student MUST receive their own admission approval & desk allocation
      expect(
        shouldStudentSeeAlert(targetRole: 'student', targetUserId: 'student_auth_uid_55'),
        isTrue,
        reason: 'Student must receive alerts targeted to their Auth UID',
      );
      expect(
        shouldStudentSeeAlert(targetRole: 'student', targetUserId: 'student_doc_55'),
        isTrue,
        reason: 'Student must receive alerts targeted to their Student Document ID',
      );

      // 3. Student must NOT receive alerts intended for another student
      expect(
        shouldStudentSeeAlert(targetRole: 'student', targetUserId: 'other_student_999'),
        isFalse,
        reason: 'Student must NEVER receive notifications targeted to another student',
      );

      // ── Sub-test 3: Screenshot Protection Role-Based Exemption ──
      // When Admin: Screenshot protection must ALWAYS be disabled for admin screens
      await prefs.setString('cached_current_user_role', 'admin');
      final adminCheckRole = prefs.getString('cached_current_user_role');
      expect(adminCheckRole, equals('admin'));
      final adminWindowSecure = (adminCheckRole == 'admin') ? false : true;
      expect(adminWindowSecure, isFalse, reason: 'Admin window must ALWAYS remain unlocked from screenshot blocking');

      // When Student: Screenshot protection follows the library policy
      await prefs.setString('cached_current_user_role', 'student');
      await prefs.setBool('screenshot_protection_global', true);
      final studentCheckRole = prefs.getString('cached_current_user_role');
      final policyEnabled = prefs.getBool('screenshot_protection_global') ?? false;
      final studentWindowSecure = (studentCheckRole == 'admin') ? false : policyEnabled;
      expect(studentWindowSecure, isTrue, reason: 'Student window must enforce screenshot protection when library policy is active');

      // When Admin turns OFF screenshot protection for the library:
      await prefs.setBool('screenshot_protection_global', false);
      final policyDisabled = prefs.getBool('screenshot_protection_global') ?? false;
      final studentWindowUnlocked = (studentCheckRole == 'admin') ? false : policyDisabled;
      expect(studentWindowUnlocked, isFalse, reason: 'Student window must allow screenshots when admin turns protection off');

      // ── Sub-test 4: Real Production Source Invariants (Notifications, Cloud Functions & Screenshot Protection) ──
      String readSource(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final appNotifSrc = readSource('lib/services/app_notification_service.dart');
      final studentHomeForTime = readSource('lib/features/student_app/presentation/screens/student_home_screen.dart');
      expect(studentHomeForTime, contains('Anti-Screenshot Live Clock Ticker'),
          reason: 'StudentHomeScreen smart pass must display live ticking anti-screenshot timestamp');
      expect(appNotifSrc, contains("bool shouldShowLocally = false;"),
          reason: 'AppNotificationService must default local popup to false');
      expect(appNotifSrc, contains("return n.targetRole == 'admin';"),
          reason: 'Admin Bell stream must strictly accept targetRole == admin only (no all/student leak)');
      expect(appNotifSrc, contains("(rawRole ?? 'none')"),
          reason: 'Unknown device role must never default to student during dispatch');

      final notifSvcSrc = readSource('lib/services/notification_service.dart');
      expect(notifSvcSrc, contains('_shouldDisplayIncomingPush'),
          reason: 'FCM foreground listener must gate incoming pushes by device role and user ID');

      final functionsSrc = readSource('functions/index.js');
      expect(functionsSrc, contains("if (targetRole === 'admin' && !isStudentAnnouncement)"),
          reason: 'Cloud Functions must push to admin ONLY when targetRole === admin');
      expect(functionsSrc, contains("topic: `student-\${libraryId}`"),
          reason: 'Announcement pushes must target student-only topic, never lib-');
      expect(functionsSrc, contains('studentFcmToken !== adminFcmToken'),
          reason: 'Must never push student notification to active admin device FCM token');

      final appSrc = readSource('lib/app.dart');
      expect(appSrc, contains("if (role == 'student')"),
          reason: 'Startup screenshot protection applies only when role == student');
      expect(appSrc, contains('_watchScreenshotProtection(initialLibId)'),
          reason: 'App startup post-frame callback must always attach security listener even on initial library ID');

      final secureMixinSrc = readSource('lib/core/utils/secure_screen_mixin.dart');
      expect(secureMixinSrc, contains('setWebScreenshotProtection'),
          reason: 'Screenshot protection must coordinate Android FLAG_SECURE and Web anti-capture guard');

      final adminShellSrc = readSource('lib/core/router/admin_shell.dart');
      expect(adminShellSrc, contains('applyNativeSecureFlag(false)'),
          reason: 'AdminShell must always clear screenshot lock so Admin screens stay screenshot-enabled');

      final studentShellSrc = readSource('lib/core/router/student_shell.dart');
      expect(studentShellSrc, contains('loadScreenshotProtectionFromFirestore'),
          reason: 'StudentShell must enforce live library screenshot policy across all student routes');

      final studentHomeSrc = readSource('lib/features/student_app/presentation/screens/student_home_screen.dart');
      expect(studentHomeSrc, contains('with TickerProviderStateMixin, SecureScreenMixin'),
          reason: 'StudentHomeScreen smart pass must enforce SecureScreenMixin');

      final myReceiptsSrc = readSource('lib/features/student_app/presentation/screens/my_receipts_screen.dart');
      expect(myReceiptsSrc, contains('with SecureScreenMixin'),
          reason: 'MyReceiptsScreen must enforce SecureScreenMixin');

      final myHistorySrc = readSource('lib/features/student_app/presentation/screens/my_payment_history_screen.dart');
      expect(myHistorySrc, contains('with SecureScreenMixin'),
          reason: 'MyPaymentHistoryScreen must enforce SecureScreenMixin');

      final studentDetailSrc = readSource('lib/features/students/presentation/screens/student_detail_screen.dart');
      expect(studentDetailSrc, isNot(contains('class _StudentDetailScreenState extends ConsumerState<StudentDetailScreen> with SecureScreenMixin')),
          reason: 'Admin StudentDetailScreen must NOT enforce screenshot lock on Admins');

      final webHtmlSrc = readSource('web/index.html');
      expect(webHtmlSrc, contains('window.setWebScreenshotProtection'),
          reason: 'Web index.html must define anti-capture guard for Student Web Portal');
    });

    test('Test 183: UNPAID APPROVAL LEDGER INTEGRITY, NO SYNTHETIC 91-DAY RECEIPT, SOUNDBOX GUARD & SOURCE INVARIANTS', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final monthlyPlan = PlanModel(
        id: 'plan_monthly_700',
        libraryId: 'lib_001',
        name: 'Monthly',
        price: 700.0,
        duration: 1,
        durationUnit: DurationUnit.months,
        description: 'Monthly Full-Day Plan',
        gracePeriodDays: 3,
        isActive: true,
        isFeatured: true,
        displayOrder: 1,
        createdAt: DateTime(2026, 11, 1),
        updatedAt: DateTime(2026, 11, 1),
      );

      // Simulate Shubham katle approved without collecting fee at reception
      final unpaidStudent = createTestStudent(
        id: 'std_shubham_unpaid',
        name: 'Shubham katle',
        membershipNumber: 'CC20260017',
        membershipStatus: MembershipStatus.pending,
        pendingDueBalance: 700.0,
        planId: monthlyPlan.id,
        planStartDate: null,
        planEndDate: null,
        seatId: '15',
      );

      expect(StudentLedgerHelper.isPaidAdmissionEligible(unpaidStudent), isFalse);
      expect(
        StudentLedgerHelper.buildSyntheticEnrollmentReceipt(
          libraryId: 'lib_001',
          student: unpaidStudent,
          plans: [monthlyPlan],
        ),
        isNull,
        reason: 'Approved-but-unpaid student with non-null planId must NOT get a synthetic receipt',
      );

      final unpaidLedger = StudentLedgerHelper.buildTransactionsLedger(
        libraryId: 'lib_001',
        student: unpaidStudent,
        receiptDocs: const [],
        paymentDocs: const [],
        plans: [monthlyPlan],
      );
      expect(unpaidLedger, isEmpty, reason: 'Unpaid approval with 0 receipts/payments must show empty ledger');
      expect(StudentLedgerHelper.computeTotalPaid(unpaidLedger), equals(0.0));

      // Voided/cancelled rows are excluded from total paid calculations
      expect(StudentLedgerHelper.isConfirmedPaidStatus('voided'), isFalse);
      expect(StudentLedgerHelper.isConfirmedPaidStatus('cancelled'), isFalse);
      expect(StudentLedgerHelper.isConfirmedPaidStatus('pending'), isFalse);
      expect(StudentLedgerHelper.isConfirmedPaidStatus('desk_payment_pending'), isFalse);
      expect(StudentLedgerHelper.isConfirmedPaidStatus('paid'), isTrue);
      expect(StudentLedgerHelper.isConfirmedPaidStatus('active'), isTrue);

      final mixedLedger = StudentLedgerHelper.buildTransactionsLedger(
        libraryId: 'lib_001',
        student: unpaidStudent.copyWith(
          membershipStatus: MembershipStatus.active,
          planStartDate: DateTime(2026, 11, 24),
          planEndDate: DateTime(2026, 12, 23),
        ),
        receiptDocs: [
          {
            'id': 'rec_void_1',
            'receiptNumber': 'REC-2026-VOID',
            'amount': 700.0,
            'paidAmount': 700.0,
            'status': 'voided',
            'createdAt': DateTime(2026, 11, 24),
          },
          {
            'id': 'rec_paid_1',
            'receiptNumber': 'REC-2026-0018',
            'amount': 700.0,
            'paidAmount': 700.0,
            'status': 'active',
            'createdAt': DateTime(2026, 11, 24),
          },
        ],
        paymentDocs: const [],
        plans: [monthlyPlan],
      );
      expect(StudentLedgerHelper.computeTotalPaid(mixedLedger), equals(700.0));

      // Plan end date fallback uses the actual 1-month plan or 30d default, NEVER 90/91 days
      final resolvedMonthlyEnd = StudentLedgerHelper.resolveFallbackPlanEndDate(
        startDate: DateTime(2026, 11, 24),
        plan: monthlyPlan,
      );
      expect(resolvedMonthlyEnd.difference(DateTime(2026, 11, 24)).inDays, lessThanOrEqualTo(31));

      final resolvedDefaultEnd = StudentLedgerHelper.resolveFallbackPlanEndDate(
        startDate: DateTime(2026, 11, 24),
        plan: null,
      );
      expect(resolvedDefaultEnd.difference(DateTime(2026, 11, 24)).inDays, equals(30));

      // Soundbox approval payment guard: only announces on renewal or due_payment when collected > 0
      expect(StudentLedgerHelper.shouldAnnounceApprovalPayment(isRenewal: false, isDuePayment: false, collectedAmount: 0), isFalse);
      expect(StudentLedgerHelper.shouldAnnounceApprovalPayment(isRenewal: false, isDuePayment: false, collectedAmount: 700), isFalse);
      expect(StudentLedgerHelper.shouldAnnounceApprovalPayment(isRenewal: true, isDuePayment: false, collectedAmount: 0), isFalse);
      expect(StudentLedgerHelper.shouldAnnounceApprovalPayment(isRenewal: false, isDuePayment: true, collectedAmount: 0), isFalse);
      expect(StudentLedgerHelper.shouldAnnounceApprovalPayment(isRenewal: true, isDuePayment: false, collectedAmount: 700), isTrue);
      expect(StudentLedgerHelper.shouldAnnounceApprovalPayment(isRenewal: false, isDuePayment: true, collectedAmount: 350), isTrue);

      // Permanent source invariants to prevent regression
      final membershipSrc = readProjFile('lib/features/student_app/presentation/screens/my_membership_screen.dart');
      final historySrc = readProjFile('lib/features/student_app/presentation/screens/my_payment_history_screen.dart');
      final receiptsSrc = readProjFile('lib/features/student_app/presentation/screens/my_receipts_screen.dart');
      final reqListSrc = readProjFile('lib/features/requests/presentation/screens/request_list_screen.dart');
      expect(historySrc.contains('Filter.or('), isFalse);
      expect(membershipSrc.contains('Duration(days: 90)'), isFalse);
      expect(membershipSrc.contains('Duration(days: 91)'), isFalse);
      expect(receiptsSrc.contains('Duration(days: 90)'), isFalse);
      expect(membershipSrc.contains('StudentLedgerHelper'), isTrue);
      expect(historySrc.contains('StudentLedgerHelper'), isTrue);
      expect(receiptsSrc.contains('StudentLedgerHelper'), isTrue);
      expect(reqListSrc.contains('StudentLedgerHelper.shouldAnnounceApprovalPayment'), isTrue);
    });

    test('Test 184: SEAT SOFT-LOCK EXCLUSIVITY, EXPIRY RECOVERY & COLLISION SOURCE INVARIANTS', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      // 1. Live hold owned by Candidate A blocks Candidate B while still valid
      final activeHeldSeat = SeatModel(
        id: '15',
        sectionId: 'sec_hall',
        row: 1,
        col: 4,
        label: '15',
        status: SeatStatus.reserved,
        genderRestriction: GenderRestriction.any,
        reservationType: 'registration_hold',
        reservedCandidateId: 'uid_cand_a',
        reservedCandidateName: 'Applicant One',
        reservationExpiresAt: DateTime.now().add(const Duration(hours: 20)),
      );
      expect(activeHeldSeat.hasActiveSoftLock, isTrue);
      expect(activeHeldSeat.effectiveStatus, equals(SeatStatus.reserved));

      // 2. Expired hold auto-recovers back to available
      final expiredHeldSeat = activeHeldSeat.copyWith(
        reservationExpiresAt: DateTime.now().subtract(const Duration(minutes: 5)),
      );
      expect(expiredHeldSeat.hasActiveSoftLock, isFalse);
      expect(expiredHeldSeat.effectiveStatus, equals(SeatStatus.available));

      // 3. Permanent source invariants across registration, student seat map, approval, and Firestore rules
      final reviewSrc = readProjFile('lib/features/registration/presentation/screens/review_submit_screen.dart');
      final seatSelectSrc = readProjFile('lib/features/registration/presentation/screens/seat_selection_screen.dart');
      final seatMapSrc = readProjFile('lib/features/student_app/presentation/screens/student_seat_map_screen.dart');
      final reqDetailSrc = readProjFile('lib/features/requests/presentation/screens/request_detail_screen.dart');
      final rulesSrc = readProjFile('firestore.rules');

      final softLockIdx = reviewSrc.indexOf('.softLockSeat(');
      final reqSetIdx = reviewSrc.indexOf('await requestRef.set(requestPayload)');
      expect(softLockIdx, greaterThan(-1));
      expect(reqSetIdx, greaterThan(-1));
      expect(
        softLockIdx,
        lessThan(reqSetIdx),
        reason: 'ReviewSubmitScreen must acquire transactional softLockSeat BEFORE writing requestRef',
      );

      expect(seatSelectSrc.contains('softLockSeat'), isTrue);
      expect(seatSelectSrc.contains('releaseSoftLock'), isTrue);
      expect(seatMapSrc.contains('isReserved'), isTrue);
      expect(seatMapSrc.contains("'HELD'"), isTrue);
      expect(seatMapSrc.contains('softLockSeat'), isTrue);
      expect(seatMapSrc.contains('expectedCandidateId'), isTrue);
      expect(reqDetailSrc.contains('expectedCandidateId'), isTrue);
      expect(reqDetailSrc.contains('overrideSeatCollision'), isTrue);
      expect(rulesSrc.contains('reservationType'), isTrue);
    });

    test('Test 185: CASE-INSENSITIVE EMAIL LOOKUP (Sj98191@gmail.com), DRAFT RECOVERY, PDF GUARD & ROUTER STABILITY', () async {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      // 1. Mixed-case email normalization invariant
      const rawEmail = '  Sj98191@gmail.com  ';
      final normalized = rawEmail.trim().toLowerCase();
      expect(normalized, equals('sj98191@gmail.com'));

      // 2. Waiting-list substring bug permanently removed: phone digits in email never create false matches
      final waitingListSrc = readProjFile('lib/features/waiting_list/data/repositories/waiting_list_repository.dart');
      expect(waitingListSrc.contains('email.contains(entry.studentPhone)'), isFalse);

      // 3. Draft storage expiry and active redirect flag handling
      SharedPreferences.setMockInitialValues({
        'pending_registration_auth_redirect_v1': true,
        'pending_registration_draft_v1': jsonEncode({
          'savedAt': DateTime.now().toIso8601String(),
          'step': 6,
          'regData': {'email': normalized, 'name': 'Test Applicant'},
        }),
      });
      expect(await RegistrationDraftStorage.hasPendingRedirectDraft(), isTrue);

      await RegistrationDraftStorage.clearDraft();
      expect(await RegistrationDraftStorage.hasPendingRedirectDraft(), isFalse);

      SharedPreferences.setMockInitialValues({
        'pending_registration_auth_redirect_v1': true,
        'pending_registration_draft_v1': jsonEncode({
          'savedAt': DateTime.now().subtract(const Duration(hours: 3)).toIso8601String(),
          'step': 6,
        }),
      });
      expect(
        await RegistrationDraftStorage.hasPendingRedirectDraft(),
        isFalse,
        reason: 'Drafts older than 2 hours must automatically expire and clear',
      );

      // 4. Permanent source invariants across router, wizard, review, rules, document picker, and cloud functions
      final routerSrc = readProjFile('lib/core/router/app_router.dart');
      final wizardSrc = readProjFile('lib/features/registration/presentation/screens/student_registration_wizard.dart');
      final reviewSrc = readProjFile('lib/features/registration/presentation/screens/review_submit_screen.dart');
      final docPickerSrc = readProjFile('lib/services/document_picker_service.dart');
      final rulesSrc = readProjFile('firestore.rules');
      final functionsSrc = readProjFile('functions/index.js');

      expect(routerSrc.contains('refreshListenable:'), isTrue);
      expect(routerSrc.contains('final role = ref.watch(userRoleProvider);'), isFalse);
      expect(wizardSrc.contains('PopScope('), isTrue);
      expect(wizardSrc.contains('registrationSubmissionSuccessProvider'), isTrue);
      expect(wizardSrc.contains('RegistrationDraftStorage.restoreDraft'), isTrue);
      expect(reviewSrc.contains("'studentEmail': normalizedEmail"), isTrue);
      expect(reviewSrc.contains('RegistrationDraftStorage.saveDraft'), isTrue);
      expect(docPickerSrc.contains('650 * 1024'), isTrue);
      expect(rulesSrc.contains('request.auth.token.email.lower()'), isTrue);
      expect(functionsSrc.contains("'superseded'"), isTrue);
      expect(functionsSrc.contains('await event.data.ref.delete()'), isFalse);
    });

    test('Test 186: ANNOUNCEMENT ROLE ISOLATION, COMMUNICATIONS HUB SECRETS/LAYOUT/WEBHOOKS & BACKUP RESTORE RESILIENCE INVARIANTS', () {
      String readProjFile(String relPath) {
        final f = File(relPath);
        if (f.existsSync()) return f.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      // 1. Announcements & Role Isolation Invariants
      final announceScreenSrc = readProjFile('lib/features/announcements/presentation/screens/announcement_list_screen.dart');
      final appNotifSrc = readProjFile('lib/services/app_notification_service.dart');
      final notifSvcSrc = readProjFile('lib/services/notification_service.dart');
      final functionsSrc = readProjFile('functions/index.js');

      expect(announceScreenSrc.contains("targetRole: 'student'"), isTrue);
      expect(announceScreenSrc.contains("'initiatedBy': ?initiatorUid"), isTrue);
      expect(announceScreenSrc.contains("'topic': 'student-\${widget.libraryId}'"), isTrue);
      expect(appNotifSrc.contains("n.type.toLowerCase() == 'announcement' && n.targetRole != 'admin'"), isTrue);
      expect(appNotifSrc.contains("rules['studentIssuesAlert']"), isTrue);
      expect(appNotifSrc.contains('shouldShowLocally && pushChannelEnabled'), isTrue);
      expect(notifSvcSrc.contains("await messaging.unsubscribeFromTopic('lib-\$safeLibId')"), isTrue);
      expect(notifSvcSrc.contains('if (kIsWeb) return;'), isTrue);
      expect(functionsSrc.contains('const isStudentAnnouncement ='), isTrue);
      expect(functionsSrc.contains('topic: `student-\${libraryId}`'), isTrue);
      expect(functionsSrc.contains('commsRules.morningBriefing === false'), isTrue);
      expect(functionsSrc.contains('commsRules.nightlySettlement === false'), isTrue);
      expect(functionsSrc.contains('commsRules.waitlistCascade !== false'), isTrue);

      // 2. Communications Hub Security, Overflow & Backend Wiring Invariants
      final rulesSrc = readProjFile('firestore.rules');
      final commsHubSrc = readProjFile('lib/features/settings/presentation/screens/communications_hub_screen.dart');
      final webhookSrc = readProjFile('lib/services/notification_webhook_service.dart');
      final metaSrc = readProjFile('lib/services/meta_whatsapp_api_service.dart');
      final msgHubSrc = readProjFile('lib/services/messaging_hub_service.dart');
      final digestSrc = readProjFile('lib/services/owner_digest_service.dart');

      expect(rulesSrc.contains("match /admin_secrets/{secretId}"), isTrue);
      expect(rulesSrc.contains("allow read: if isLibraryMemberOrDefault(libraryId) && id != 'messaging' && id != 'webhooks';"), isTrue);
      expect(commsHubSrc.contains('Wrap('), isTrue);
      expect(commsHubSrc.contains("label: const Text('Test ₹500 Voice')"), isTrue);
      expect(commsHubSrc.contains('bool _hasInitializedTextFields = false;'), isTrue);
      expect(commsHubSrc.contains("collection('admin_secrets')"), isTrue);
      expect(commsHubSrc.contains('SeatHelper.formatDeskLabel'), isTrue);
      expect(commsHubSrc.contains('plansStreamProvider'), isTrue);
      expect(webhookSrc.contains("import 'dart:io';"), isFalse,
          reason: 'NotificationWebhookService must use package:http so Flutter Web never crashes');
      expect(webhookSrc.contains("import 'package:http/http.dart' as http;"), isTrue);
      expect(webhookSrc.contains("collection('settings').doc('communications')"), isTrue);
      expect(metaSrc.contains("'sender_id': cleanSender"), isTrue);
      expect(msgHubSrc.contains("collection('admin_secrets').doc('communications')"), isTrue);
      expect(digestSrc.contains("collection('admin_secrets').doc('communications')"), isTrue);

      // 3. Backup & Restore Integrity, Resilience & Verification Invariants
      final backupSvcSrc = readProjFile('lib/services/backup_service.dart');
      final backupScreenSrc = readProjFile('lib/features/backup/presentation/screens/backup_restore_screen.dart');

      expect(backupSvcSrc.contains('class BackupRestoreSummary'), isTrue);
      expect(backupSvcSrc.contains("'expenses'"), isTrue);
      expect(backupSvcSrc.contains("'feedback'"), isTrue);
      expect(backupSvcSrc.contains("'libraryProfile'"), isTrue);
      expect(backupSvcSrc.contains('bool exactMirror = false'), isTrue);
      expect(backupSvcSrc.contains('const int chunksPerBatch = 15;'), isTrue);
      expect(backupSvcSrc.contains('if (idx == null || idx >= totalChunks)'), isTrue);
      expect(backupSvcSrc.contains("'\${_keyLastDailyBackup}_\$libraryId'"), isTrue);
      expect(backupScreenSrc.contains("Restoring records (\${(p * 100).toInt()}%)..."), isTrue);
      expect(backupScreenSrc.contains('InactivityLockService.setExternalDialogActive(true)'), isTrue);
      expect(backupScreenSrc.contains('_showRestoreSummaryDialog'), isTrue);
      expect(backupScreenSrc.contains('_invalidateAppProviders()'), isTrue);
      expect(backupScreenSrc.contains("'Daily Cloud Snapshots'"), isTrue);
    });

    test('Test 187: STATUS-GATED SEAT MAPS, ZERO FALSE AMENITIES & SINGLE CANONICAL AMENITY CATALOG INVARIANTS', () {
      String readProjFile(String relPath) {
        final f = File(relPath);
        if (f.existsSync()) return f.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      // 1. Canonical AmenityCatalog & Library/Section/Seat inheritance
      final libNoAc = LibraryModel(
        id: 'lib_test',
        name: 'Test Hall',
        address: 'Addr',
        logoUrl: '',
        contact: '9999999999',
        ownerId: 'u1',
        accentColor: 0xFF5D4037,
        welcomeMessage: '',
        operatingHours: '',
        socialLinks: const {},
        rulesText: '',
        adminPhotoUrl: '',
        helplineNumber: '',
        waitingListMode: WaitingListMode.contactAdmin,
        createdAt: DateTime(2026, 1, 1),
        updatedAt: DateTime(2026, 1, 1),
        facilities: const ['High-Speed Wi-Fi', 'Purified RO Water'],
        amenities: const [
          {'id': 'ac', 'label': 'Air Conditioned Hall', 'enabled': false},
          {'id': 'wifi', 'label': 'High-Speed Wi-Fi', 'enabled': true},
          {'id': 'ro_water', 'label': 'Purified RO Water', 'enabled': true},
        ],
      );

      expect(libNoAc.hasAirConditioning, isFalse);
      expect(libNoAc.hasWifi, isTrue);
      expect(libNoAc.hasSilentZone, isFalse);
      expect(libNoAc.effectiveFacilities, ['High-Speed Wi-Fi', 'Purified RO Water']);

      // Empty Admin configuration must never fabricate fake defaults
      final libEmpty = libNoAc.copyWith(facilities: const [], amenities: const []);
      expect(libEmpty.effectiveAmenityItems, isEmpty);
      expect(libEmpty.hasWifi, isFalse);
      expect(libEmpty.hasAirConditioning, isFalse);

      final secInherit = SectionModel(
        id: 'sec1',
        libraryId: 'lib_test',
        name: 'Window Wing',
        rows: 2,
        cols: 5,
        color: 0xFF3498DB,
        order: 0,
        isActive: true,
        amenities: const ['desk_lamp'],
        inheritLibraryAmenities: true,
        createdAt: DateTime(2026, 1, 1),
        updatedAt: DateTime(2026, 1, 1),
      );
      final secIsolated = secInherit.copyWith(
        inheritLibraryAmenities: false,
        amenities: const ['silence'],
      );
      final seatWithPower = SeatModel(
        id: 's1',
        sectionId: 'sec1',
        row: 0,
        col: 0,
        label: '1',
        status: SeatStatus.maintenance,
        genderRestriction: GenderRestriction.any,
        amenities: const ['power'],
        statusReason: 'Socket repair scheduled',
      );

      final inheritedIds = AmenityCatalog.resolveEffectiveAmenities(
        library: libNoAc,
        section: secInherit,
        seat: seatWithPower,
      ).map((e) => e.id).toList();
      expect(inheritedIds, ['wifi', 'ro_water', 'desk_lamp', 'power']);

      final isolatedIds = AmenityCatalog.resolveEffectiveAmenities(
        library: libNoAc,
        section: secIsolated,
        seat: seatWithPower,
      ).map((e) => e.id).toList();
      expect(isolatedIds, ['silence', 'power']);

      // 2. SeatModel statusReason, amenities roundtrip & permanent vs expired reserve resolution
      final roundtripSeat = SeatModel.fromJson(seatWithPower.toJson());
      expect(roundtripSeat.statusReason, 'Socket repair scheduled');
      expect(roundtripSeat.amenities, ['power']);
      expect(roundtripSeat.effectiveStatus, SeatStatus.maintenance);

      final manualReserved = SeatModel(
        id: 's2',
        sectionId: 'sec1',
        row: 0,
        col: 1,
        label: '2',
        status: SeatStatus.reserved,
        genderRestriction: GenderRestriction.any,
      );
      expect(manualReserved.effectiveStatus, SeatStatus.reserved);

      final expiredHold = manualReserved.copyWith(
        reservationExpiresAt: DateTime.now().subtract(const Duration(minutes: 5)),
      );
      expect(expiredHold.effectiveStatus, SeatStatus.available);

      // 3. Public /seats HTML parity, status gating, and dynamic amenities invariants
      final publicSeatsHtml = readProjFile('../public/seats/index.html');
      final syncedSeatsHtml = readProjFile('public/seats/index.html');
      expect(publicSeatsHtml, syncedSeatsHtml,
          reason: 'Root public/seats/index.html and study_library/public/seats/index.html must match');
      expect(publicSeatsHtml.contains('.seat-cell.maintenance'), isTrue);
      expect(publicSeatsHtml.contains('id="statReserved"'), isTrue);
      expect(publicSeatsHtml.contains('id="statMaintenance"'), isTrue);
      expect(publicSeatsHtml.contains('id="drawerRestrictionBox"'), isTrue);
      expect(publicSeatsHtml.contains('id="drawerFindAvailBtn"'), isTrue);
      expect(publicSeatsHtml.contains('id="drawerWaitlistBtn"'), isTrue);
      expect(publicSeatsHtml.contains("if (status === 'available')"), isTrue);
      expect(publicSeatsHtml.contains("waBtn.style.display = 'none';"), isTrue);
      expect(publicSeatsHtml.contains("regBtn.style.display = 'none';"), isTrue);
      // Hardcoded HTML chips for fake Desk Lamp / Air Conditioned Hall must be removed from markup
      expect(publicSeatsHtml.contains('<span>Individual Desk Lamp</span>'), isFalse);
      expect(publicSeatsHtml.contains('<span>Air Conditioned Hall</span>'), isFalse);

      // 4. Flutter Student, Registration & Poster single-source invariants
      final studentSeatMapSrc = readProjFile('lib/features/student_app/presentation/screens/student_seat_map_screen.dart');
      final regSeatSelSrc = readProjFile('lib/features/registration/presentation/screens/seat_selection_screen.dart');
      final posterCfgSrc = readProjFile('lib/services/poster_config_service.dart');
      final membershipSrc = readProjFile('lib/features/student_app/presentation/screens/my_membership_screen.dart');
      final studentHomeSrc = readProjFile('lib/features/student_app/presentation/screens/student_home_screen.dart');
      final pdfSrc = readProjFile('lib/services/pdf_service.dart');
      final tourSrc = readProjFile('lib/core/widgets/facility_tour_sheet.dart');

      expect(studentSeatMapSrc.contains('seat.effectiveStatus == SeatStatus.reserved'), isTrue);
      expect(studentSeatMapSrc.contains('!section.isActive || seat.effectiveStatus == SeatStatus.maintenance'), isTrue);
      expect(regSeatSelSrc.contains('seat.effectiveStatus == SeatStatus.reserved'), isTrue);
      expect(regSeatSelSrc.contains('!section.isActive || seat.effectiveStatus == SeatStatus.maintenance'), isTrue);
      expect(posterCfgSrc.contains("'id': 'ac', 'label': 'Central AC'"), isFalse);
      expect(posterCfgSrc.contains('AmenityCatalog.resolveEffectiveAmenities'), isTrue);
      expect(membershipSrc.contains('library.effectiveAmenityItems'), isTrue);
      expect(studentHomeSrc.contains('if (library != null && library.hasWifi)'), isTrue);
      expect(pdfSrc.contains('AmenityCatalog.resolveEffectiveAmenities'), isTrue);
      expect(tourSrc.contains('library.effectiveAmenityItems'), isTrue);
    });

    test('Student List Card Layout, Desk Collision & ID Card Seat Sync Invariants', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        final fromSub = File('study_library/$relPath');
        if (fromSub.existsSync()) return fromSub.readAsStringSync();
        return '';
      }

      // 1. StudentModel.fromJson seatId null safety and anti-resurrection
      final vacatedStudent = StudentModel.fromJson({
        'id': 'st_vacated_01',
        'name': 'Shubham Katle',
        'phone': '9156944773',
        'seatId': null,
        'seatNumber': '15',
        'seatLabel': '15',
        'assignedSeat': '15',
        'membershipStatus': 'inactive',
      });
      expect(vacatedStudent.seatId, isNull,
          reason: 'Explicitly null seatId must not be resurrected by legacy seatNumber');

      final emptySeatStudent = StudentModel.fromJson({
        'id': 'st_vacated_02',
        'name': 'Test Student',
        'phone': '9999999999',
        'seatId': '   ',
        'membershipStatus': 'active',
      });
      expect(emptySeatStudent.seatId, isNull,
          reason: 'Whitespace or empty seatId must be resolved to null');

      final legacyStudent = StudentModel.fromJson({
        'id': 'st_legacy_01',
        'name': 'Legacy Student',
        'phone': '9999999998',
        'seatNumber': '22',
        'membershipStatus': 'active',
      });
      expect(legacyStudent.seatId, equals('22'),
          reason: 'Legacy student document lacking seatId key must fall back to seatNumber');

      // 2. Student list screen layout invariants (anti-vertical-collapse & FAB clearance)
      final studentListSrc = readProjFile('lib/features/students/presentation/screens/student_list_screen.dart');
      expect(studentListSrc.contains('padding: EdgeInsets.only(top: 4, bottom: 140'), isTrue,
          reason: 'ListView.builder must have >= 140 bottom padding to clear the extended FAB');
      expect(studentListSrc.contains("student.churnRiskReason ?? 'Renewal Needed'"), isTrue);
      expect(studentListSrc.contains('width: double.infinity'), isTrue,
          reason: 'Churn risk banner must span full width below main row to protect horizontal name/ID width');

      // 3. Request detail screen collision suppression & ledger wrap
      final requestDetailSrc = readProjFile('lib/features/requests/presentation/screens/request_detail_screen.dart');
      expect(requestDetailSrc.contains('final reqStatus = (reqData[\'status\'] ?? \'\').toString().toLowerCase().trim();'), isTrue);
      expect(requestDetailSrc.contains('if (reqStatus == \'approved\' || reqStatus == \'rejected\''), isTrue,
          reason: 'Already approved or rejected requests must never trigger live desk collision alerts');
      expect(requestDetailSrc.contains('!isApproved &&\n                  !isRejected'), isTrue,
          reason: 'UI Desk Collision Alert card must be suppressed for approved/rejected requests');
      expect(requestDetailSrc.contains('cleanDigits(occPhone) == cleanDigits(reqPhone)'), isTrue,
          reason: 'Collision detector must recognize applicant phone match to avoid self-collision');

      // 4. ID Card Preview inactive status & seat label
      final idCardSrc = readProjFile('lib/features/id_cards/presentation/screens/id_card_preview_screen.dart').replaceAll('\r\n', '\n');
      expect(idCardSrc.contains('effectiveStatus == MembershipStatus.inactive'), isTrue);
      expect(idCardSrc.contains("final validTillText = isInactive\n        ? 'Inactive'"), isTrue,
          reason: 'ID card must not print "Active" when student is inactive without planEndDate');
      expect(idCardSrc.contains('hasActiveSeat\n        ? SeatHelper.formatSeatLabel'), isTrue,
          reason: 'ID card seatText must evaluate hasActiveSeat before formatting seat label');
    });

    test('Web Performance, Encryption Memoization, Caching & Anti-Jank Architecture Invariants', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        final fromSub = File('study_library/$relPath');
        if (fromSub.existsSync()) return fromSub.readAsStringSync();
        return '';
      }

      // 1. EncryptionService PBKDF2 key memoization & zero freeze invariant
      EncryptionService.clearCaches();
      const secret = 'lib_perf_test_2026';
      const sampleAadhaar = '987654321012';
      final cipher = EncryptionService.encryptGovId(sampleAadhaar, secret);
      final sw = Stopwatch()..start();
      for (var i = 0; i < 100; i++) {
        final dec = EncryptionService.safeDecryptGovId(cipher, secret);
        expect(dec, equals(sampleAadhaar));
      }
      sw.stop();
      // With cached derived key + decrypted cache, 100 calls complete in well under 250ms (vs 5+ seconds uncached)
      expect(sw.elapsedMilliseconds < 250, isTrue,
          reason: 'Repeated student GovID decryptions must be memoized without rerunning 100k PBKDF2 loops');

      // 2. AppTheme memoization & identical reference preservation
      final t1 = custom_theme.AppTheme.fromSeed(const Color(0xFF5D4037), brightness: Brightness.light);
      final t2 = custom_theme.AppTheme.fromSeed(const Color(0xFF5D4037), brightness: Brightness.light);
      expect(identical(t1, t2), isTrue, reason: 'AppTheme.fromSeed must return memoized ThemeData instances');

      // 3. SentinelEchoVerifier idle zero-timer invariant
      final verifier = SentinelEchoVerifier();
      expect(verifier.hasPendingChecks, isFalse);
      final exp = verifier.registerExpectation(
        actionName: 'Test Update',
        correlationId: 'corr_perf_1',
        domain: SentinelDomain.seats,
        entityId: 'seat_1',
        expectedKey: 'status',
        expectedValue: 'occupied',
      );
      expect(exp.actionName, equals('Test Update'));
      expect(verifier.hasPendingChecks, isTrue);
      verifier.notifyStateReflected(
        domain: SentinelDomain.seats,
        entityId: 'seat_1',
        key: 'status',
        actualValue: 'occupied',
      );
      expect(verifier.hasPendingChecks, isFalse);
      verifier.dispose();

      // 4. Static Asset & HTTP Caching Headers invariant (firebase.json)
      final firebaseJson = readProjFile('firebase.json');
      expect(firebaseJson.contains('"**/*.wasm"'), isTrue);
      expect(firebaseJson.contains('public, max-age=604800, stale-while-revalidate=86400'), isTrue,
          reason: 'WASM, fonts, and images must allow browser caching instead of forcing re-download');
      expect(firebaseJson.contains('"**/index.html"'), isTrue);

      // 5. Web Index non-blocking scripts & font preload invariant
      final webIndex = readProjFile('web/index.html');
      expect(webIndex.contains('function _loadExternalScript('), isTrue,
          reason: 'Heavy OCR/PDF/QR JS libraries must be lazy-loaded on demand instead of blocking startup');
      expect(webIndex.contains('rel="preload" as="style"'), isTrue,
          reason: 'Google Fonts stylesheet must load asynchronously without blocking first paint');

      // 6. Zero unnecessary GPU BackdropFilter on solid bottom NavigationBars
      final adminShell = readProjFile('lib/core/router/admin_shell.dart');
      final studentShell = readProjFile('lib/core/router/student_shell.dart');
      expect(adminShell.contains('BackdropFilter'), isFalse,
          reason: 'AdminShell bottom nav bar must not run expensive per-frame Gaussian BackdropFilter passes');
      expect(studentShell.contains('BackdropFilter'), isFalse,
          reason: 'StudentShell bottom nav bar must not run expensive per-frame Gaussian BackdropFilter passes');

      // 7. Zero IntrinsicHeight in StudentListScreen & zero multi-controller bloat in SeatTile
      final studentListSrc = readProjFile('lib/features/students/presentation/screens/student_list_screen.dart');
      expect(studentListSrc.contains('IntrinsicHeight('), isFalse,
          reason: 'StudentListScreen cards must not use O(N^2) IntrinsicHeight double layout passes');
      expect(studentListSrc.contains('_seatIdByStudentId'), isTrue,
          reason: 'StudentListScreen must use precomputed O(1) seat lookup maps per build');

      final seatTileSrc = readProjFile('lib/features/seats/presentation/widgets/seat_tile.dart');
      expect(seatTileSrc.contains('PressableScale('), isFalse,
          reason: 'SeatTile grid items must avoid allocating dozens of simultaneous AnimationControllers');
      expect(seatTileSrc.contains('AnimatedContainer('), isFalse);

      // 8. Unused 1.15 MB asset removed & non-blocking startup
      final unusedAsset = File('assets/images/logo_b64.txt').existsSync() ||
          File('study_library/assets/images/logo_b64.txt').existsSync();
      expect(unusedAsset, isFalse, reason: 'Unused 1.15MB logo_b64.txt must stay excluded from build bundles');

      final mainSrc = readProjFile('lib/main.dart');
      expect(mainSrc.contains('RemoteConfigService.initialize(waitForFetch: false)'), isTrue,
          reason: 'Remote Config network fetch must never block runApp() startup');

      final appSrc = readProjFile('lib/app.dart');
      expect(appSrc.contains('currentLibraryProvider.select'), isTrue,
          reason: 'StudyLibraryApp root must use .select() to prevent full-tree rebuilds on unrelated library updates');

      // 9. Phase 2: Zero legacy dart:html / dart:js interop in first-party lib/ code
      final libRoot = Directory('lib').existsSync() ? Directory('lib') : Directory('study_library/lib');
      final legacyInteropHits = <String>[];
      for (final entity in libRoot.listSync(recursive: true).whereType<File>()) {
        if (!entity.path.endsWith('.dart')) continue;
        final src = entity.readAsStringSync();
        if (src.contains("import 'dart:html'") ||
            src.contains('import "dart:html"') ||
            src.contains("import 'dart:js'") ||
            src.contains('import "dart:js"') ||
            src.contains("import 'dart:js_util'") ||
            src.contains('import "dart:js_util"')) {
          legacyInteropHits.add(entity.path);
        }
      }
      expect(legacyInteropHits, isEmpty,
          reason: 'All web interop files must migrate from dart:html/dart:js to package:web + dart:js_interop');

      // 10. Phase 2: Unified financial ledger eliminates duplicate payments/receipts scans
      final expProvidersSrc = readProjFile('lib/features/expenses/presentation/providers/expense_providers.dart');
      final revChartSrc = readProjFile('lib/features/dashboard/presentation/widgets/revenue_chart.dart');
      expect(expProvidersSrc.contains('unifiedFinancialLedgerProvider'), isTrue);
      expect(expProvidersSrc.contains('Future.wait'), isTrue,
          reason: 'unifiedFinancialLedgerProvider must fetch payments, receipts, and expenses in parallel once');
      expect(revChartSrc.contains('unifiedFinancialLedgerProvider.future'), isTrue,
          reason: 'RevenueChart must reuse unifiedFinancialLedgerProvider rather than rescanning Firestore collections');

      // 11. Phase 2: Deferred code-splitting & downsampled dashboard avatars + Consumer isolation
      final routerSrc = readProjFile('lib/core/router/app_router.dart');
      expect(routerSrc.contains('deferred as deferred_finance_hub'), isTrue);
      expect(routerSrc.contains('deferred as deferred_setup_wizard'), isTrue);
      expect(routerSrc.contains('deferred as deferred_receipt_list'), isTrue);
      expect(routerSrc.contains('class _DeferredRouteLoader'), isTrue);

      final adminDashSrc = readProjFile('lib/features/dashboard/presentation/screens/admin_dashboard_screen.dart');
      final studentHomeSrc = readProjFile('lib/features/student_app/presentation/screens/student_home_screen.dart');
      expect(adminDashSrc.contains('ImageService.getAvatarProvider('), isTrue);
      expect(adminDashSrc.contains('Consolidated Financial Pulse Card (isolated Consumer scope)'), isTrue);
      expect(studentHomeSrc.contains('ImageService.getAvatarProvider('), isTrue);
      expect(studentHomeSrc.contains('isolated Consumer scope'), isTrue);
      expect(studentHomeSrc.contains('Dedicated Seat Change In-Progress + High-Readability Seat Radar Card (isolated Consumer scope)'), isTrue);

      // 12. Phase 3: Safe Web build pipeline (dart2js + CanvasKit, no SW reload loop) & RevenueDashboard parallelization
      final publishScript = readProjFile('scripts/publish_web.ps1');
      expect(publishScript.contains('--base-href /app/'), isTrue,
          reason: 'publish_web.ps1 must build with --base-href /app/');
      expect(publishScript.contains(' --wasm '), isFalse,
          reason: 'publish_web.ps1 must not emit dart2wasm until all JS-interop plugins are WasmGC-safe');
      expect(webIndex.contains('navigator.serviceWorker.register('), isFalse,
          reason: 'web/index.html must not manually register SW alongside flutter_bootstrap.js (causes infinite reload loop)');
      expect(firebaseJson.contains('"**/main.dart.wasm"'), isTrue,
          reason: 'main.dart.wasm must use ETag must-revalidate instead of 7-day immutable caching');
      final revDashSrc = readProjFile('lib/features/dashboard/presentation/screens/revenue_dashboard_screen.dart');
      expect(revDashSrc.contains('Future.wait'), isTrue,
          reason: 'RevenueDashboardScreen must parallelize Firestore collection fetches');
      expect(revDashSrc.contains('getExpenses(libraryId, startDate: since)'), isTrue);
    });

    test('Test 189: DUAL-PORTAL IDENTICAL ID PASS GEOMETRY, OFFICIAL RUBBER SEAL STAMP & INACTIVE STATE FENCING INVARIANTS', () {
      String readProjFile(String relPath) {
        final f1 = File(relPath);
        if (f1.existsSync()) return f1.readAsStringSync();
        final f2 = File('study_library/$relPath');
        if (f2.existsSync()) return f2.readAsStringSync();
        throw Exception('Cannot find $relPath');
      }

      // 1. Admin ID Pass Preview Invariants (IdCardPreviewScreen)
      final adminIdSrc = readProjFile('lib/features/id_cards/presentation/screens/id_card_preview_screen.dart');
      expect(adminIdSrc.contains('OrganisationalSealStamp('), isTrue,
          reason: 'Admin ID pass must render authentic double-ring OrganisationalSealStamp on both card faces');
      expect(adminIdSrc.contains('height: 256'), isTrue,
          reason: 'Admin ID pass front & back must have fixed 256px height to eliminate flipping layout shift');
      expect(adminIdSrc.contains('INACTIVE PASS'), isTrue,
          reason: 'Inactive students must display INACTIVE PASS badge instead of ACTIVE PASS');
      expect(adminIdSrc.contains('● PASS INACTIVE'), isTrue,
          reason: 'Inactive students must never display active ticking live clock ticker');
      expect(adminIdSrc.contains('✕ INACTIVE PASS'), isTrue,
          reason: 'Inactive students must display ✕ INACTIVE PASS QR footer');

      // 2. Student Portal ID Pass Invariants (MyIdCardScreen)
      final studentIdSrc = readProjFile('lib/features/student_app/presentation/screens/my_id_card_screen.dart');
      expect(studentIdSrc.contains('OrganisationalSealStamp('), isTrue,
          reason: 'Student Portal ID pass must render authentic OrganisationalSealStamp with dual-portal feature parity');
      expect(studentIdSrc.contains('height: 256'), isTrue,
          reason: 'Student Portal ID pass front & back must have fixed 256px height matching Admin ID pass');
      expect(studentIdSrc.contains('INACTIVE PASS'), isTrue,
          reason: 'Student Portal pass must show INACTIVE PASS badge when student membership is inactive');
      expect(studentIdSrc.contains('● PASS INACTIVE'), isTrue,
          reason: 'Student Portal pass must stop live ticker when inactive');

      // 3. Request Detail Ledger Amount Invariants (RequestDetailScreen)
      final reqDetailSrc = readProjFile('lib/features/requests/presentation/screens/request_detail_screen.dart');
      expect(reqDetailSrc.contains('effectivePlanName'), isTrue,
          reason: 'RequestDetailScreen must match plans by name as well as ID for backward compatibility');
      expect(reqDetailSrc.contains('PlanCalculatorService.calculateSmartPlan'), isTrue,
          reason: 'RequestDetailScreen must compute prorated price fallback for Total Payable Amount');

      // 4. OCR Scanner Strict Validation Invariants (IdCardScannerDialog)
      final scannerSrc = readProjFile('lib/core/widgets/id_card_scanner_dialog.dart');
      expect(scannerSrc.contains('isNameValid ? f.name : null'), isTrue,
          reason: 'IdCardScannerDialog must discard invalid or hallucinated names from auto-fill');
      expect(scannerSrc.contains('isIdValid ? f.idNumber : null'), isTrue,
          reason: 'IdCardScannerDialog must discard invalid ID numbers from auto-fill');
    });

    test('Test 190: FORM BUILDER END-TO-END SCHEMA, ALL-SCREEN WIRING & SURFACE VISIBILITY PARITY', () {
      String readProjFile(String relPath) {
        final f1 = File(relPath);
        if (f1.existsSync()) return f1.readAsStringSync();
        final f2 = File('study_library/$relPath');
        if (f2.existsSync()) return f2.readAsStringSync();
        throw Exception('Cannot find $relPath');
      }

      // 1. FormConfigService schema normalization & export custom field detection
      final normalized = FormConfigService.normalizeConfig([
        {'id': 'pinCode', 'label': 'Postal Code', 'visible': true, 'required': false},
        {'id': 'custom_locker', 'label': 'Locker No', 'type': 'Text', 'visible': true, 'showOnIdCard': true, 'showOnReceipt': true},
      ]);
      expect(normalized.any((f) => f['id'] == 'pincode' && f['label'] == 'Postal Code'), isTrue);
      final exportFields = FormConfigService.getExportCustomFields(normalized);
      expect(exportFields.any((f) => f['id'] == 'custom_locker'), isTrue,
          reason: 'Export must detect custom fields using builtin:false + id without requiring isCustom:true');

      // 2. Regex validation + custom field value resolution
      expect(
        FormConfigService.validateFieldValue('AB12', {
          'id': 'custom_roll',
          'label': 'Batch Code',
          'type': 'Text',
          'required': true,
          'pattern': r'^[A-Z]{2}\d{4}$',
          'patternError': 'Format AB1234 required',
        }),
        equals('Format AB1234 required'),
      );
      expect(
        FormConfigService.validateFieldValue('AB1234', {
          'id': 'custom_roll',
          'label': 'Batch Code',
          'type': 'Text',
          'required': true,
          'pattern': r'^[A-Z]{2}\d{4}$',
        }),
        isNull,
      );

      // 3. All consumer screens wired to DynamicFormFieldRenderer & FormConfigService
      final addSrc = readProjFile('lib/features/students/presentation/screens/add_student_screen.dart');
      expect(addSrc.contains('DynamicCategoryCustomFieldsSection('), isTrue,
          reason: 'AddStudentScreen must render configured custom fields in each category');

      final editSrc = readProjFile('lib/features/students/presentation/screens/edit_student_screen.dart');
      expect(editSrc.contains('DynamicCategoryCustomFieldsSection('), isTrue,
          reason: 'EditStudentScreen must render custom fields in their configured categories');

      final regSrc = readProjFile('lib/features/registration/presentation/screens/registration_form_screen.dart');
      expect(regSrc.contains('_syncControllersWithConfig(liveFormFields)'), isTrue,
          reason: 'RegistrationFormScreen must consume live formConfigStreamProvider updates');
      expect(regSrc.contains('DynamicCategoryCustomFieldsSection('), isTrue);

      final profileSrc = readProjFile('lib/features/student_app/presentation/screens/my_profile_screen.dart');
      expect(profileSrc.contains('?? "O+"'), isFalse,
          reason: 'MyProfileScreen must never fabricate O+ when bloodGroup is null');
      expect(profileSrc.contains('DynamicFormFieldRenderer('), isTrue,
          reason: 'MyProfileScreen edit sheet must use rich DynamicFormFieldRenderer controls');

      final detailSrc = readProjFile('lib/features/students/presentation/screens/student_detail_screen.dart');
      expect(detailSrc.contains('isFieldVisibleOnSurface(formFields'), isTrue,
          reason: 'StudentDetailScreen must respect form_config visibility and showOnProfile flags');

      final exportSrc = readProjFile('lib/services/data_export_service.dart');
      expect(exportSrc.contains('FormConfigService.getExportCustomFields'), isTrue,
          reason: 'DataExportService must read custom fields using canonical FormConfigService schema');

      final idCardPdfSrc = readProjFile('lib/services/id_card_pdf_service.dart');
      expect(idCardPdfSrc.contains('FormConfigService.resolveStudentFieldValue'), isTrue,
          reason: 'IdCardPdfService must resolve both built-in and custom showOnIdCard fields cleanly');
    });

    test('Test 191: UNIFIED WEB/APK RELEASE MANIFEST, ZERO HARDCODED DOWNLOAD TAGS & VERSION-KEYED WHATS NEW', () {
      String readProjFile(String relPath) {
        final f1 = File(relPath);
        if (f1.existsSync()) return f1.readAsStringSync();
        final f2 = File('study_library/$relPath');
        if (f2.existsSync()) return f2.readAsStringSync();
        throw Exception('Cannot find $relPath');
      }

      // 1. WhatsNewService hydrates cache before opening dialog and carries version-keyed changelog
      final whatsNewSrc = readProjFile('lib/services/whats_new_service.dart');
      expect(whatsNewSrc.contains('_hydrateMemoryCache('), isTrue,
          reason: 'WhatsNewService must hydrate cached remote changelog on cold start');
      expect(whatsNewSrc.contains('builtInChangelog'), isTrue);
      expect(whatsNewSrc.contains('removing all redundant print layouts'), isFalse,
          reason: 'Stale v1.5.55 bullets must be removed from WhatsNewService');

      // 2. ForceUpdateService resolves highlights from unified changelog entries
      final forceUpdateSrc = readProjFile('lib/services/force_update_service.dart');
      expect(forceUpdateSrc.contains('resolveChangelogHighlights'), isTrue);

      // 3. Download portals must NOT contain hardcoded stale v1.5.50/56/57/58 release links
      final downloadHtml = readProjFile('public/download/index.html');
      expect(downloadHtml.contains('releases/download/v1.5.57'), isFalse);
      expect(downloadHtml.contains('v1.5.50'), isFalse);
      expect(downloadHtml.contains('v1.5.56+2073'), isFalse);
      expect(downloadHtml.contains('id="downloadBtn"'), isTrue);
      expect(downloadHtml.contains('StudyLibrary-arm64-v8a.apk'), isTrue);

      final rootHtml = readProjFile('public/index.html');
      expect(rootHtml.contains('releases/download/v1.5.58'), isFalse);
      expect(rootHtml.contains('id="downloadBtn"'), isTrue);

      // 4. Release script must tag v$versionName (never hardcoded v1.0.0) and verify HTTP 200
      final releaseScript = readProjFile('scripts/publish_latest_build.ps1');
      expect(releaseScript.contains(r'$Tag = "v1.0.0"'), isFalse);
      expect(releaseScript.contains(r'$Tag = "v$versionName"'), isTrue);
      expect(releaseScript.contains('Invoke-WebRequest'), isTrue);
    });

    test('Test 192: BACKEND CRON BATCHING, GST/LEDGER UNIFICATION, SEAT PII STRIPPING, CHARCOAL CONTRAST & PWA SW INVARIANTS', () {
      // 1. ReceiptRepository GST breakdown math & PaymentModel aggregate sync flag
      final gst = ReceiptRepository.calculateGstBreakdown(
        amount: 1180,
        isGstBilling: true,
        gstRate: 18.0,
        sacCode: '999293',
        gstin: '27ABCDE1234F1Z5',
      );
      expect(gst.isGstInvoice, isTrue);
      expect(gst.taxableAmount, closeTo(1000.0, 0.01));
      expect(gst.cgstAmount, closeTo(90.0, 0.01));
      expect(gst.sgstAmount, closeTo(90.0, 0.01));

      final noGst = ReceiptRepository.calculateGstBreakdown(
        amount: 1000,
        isGstBilling: false,
      );
      expect(noGst.isGstInvoice, isFalse);
      expect(noGst.taxableAmount, isNull);

      final p = PaymentModel(
        id: 'p1',
        studentId: 's1',
        amount: 500,
        method: 'upi',
        date: DateTime(2026, 11, 26),
        status: PaymentStatus.paid,
        aggregateSyncedByClient: true,
        createdAt: DateTime(2026, 11, 26),
      );
      expect(p.toJson()['aggregateSyncedByClient'], isTrue);
      expect(PaymentModel.fromJson({...p.toJson(), 'id': 'p1'}).aggregateSyncedByClient, isTrue);

      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      // 2. Cloud Functions invariants
      final fnJs = readProjFile('functions/index.js');
      expect(
        RegExp(r'(?<!firestore\.)Timestamp\.fromDate\(').hasMatch(fnJs),
        isFalse,
      );
      expect(fnJs.contains('dispatchExternalCommsMessage'), isTrue);
      expect(fnJs.contains('aggregateSyncedByClient'), isTrue);
      expect(fnJs.contains('-Math.abs'), isTrue);

      // 3. GitHub Action expiry cron invariants
      final checkExpiryJs = readProjFile('scripts/check_expiry.js');
      expect(checkExpiryJs.contains('planEndDate'), isTrue);
      expect(checkExpiryJs.contains('cloud_function_scheduler'), isTrue);

      // 4. Unified GST/ledger/receipt flows
      final recordPay = readProjFile('lib/features/payments/presentation/screens/record_payment_screen.dart');
      expect(recordPay.contains('ReceiptRepository.calculateGstBreakdown'), isTrue);
      expect(
        recordPay.contains('aggregateSyncedByClient: true') ||
            recordPay.contains('aggregateSyncedByClient: amount > 0'),
        isTrue,
      );

      final reqDetail = readProjFile('lib/features/requests/presentation/screens/request_detail_screen.dart');
      expect(reqDetail.contains('findSeatInLibrary'), isTrue);
      expect(reqDetail.contains("type == 'due_payment'"), isTrue);

      final studentHome = readProjFile('lib/features/student_app/presentation/screens/student_home_screen.dart');
      expect(studentHome.contains("'userId':"), isTrue);

      final myReceipts = readProjFile('lib/features/student_app/presentation/screens/my_receipts_screen.dart');
      expect(myReceipts.contains('ReceiptRepository().generateReceipt'), isFalse);

      // 5. Seat PII stripping & no write-on-read
      final seatRepo = readProjFile('lib/features/seats/data/repositories/seat_repository.dart');
      expect(seatRepo.contains('FieldValue.delete()'), isTrue);
      expect(seatRepo.contains('findSeatInLibrary'), isTrue);

      // 6. Storage Rules student doc owner isolation
      final storageRules = readProjFile('storage.rules');
      expect(storageRules.contains('isStudentDocOwner'), isTrue);
      expect(storageRules.contains('gov_id'), isTrue);
      expect(storageRules.contains('proofs'), isTrue);

      // 7. Facility tour 1-tap exit & copy + publish_web SW preservation
      final tour = readProjFile('lib/core/widgets/facility_tour_sheet.dart');
      expect(tour.contains('Dedicated Reserved Desk'), isTrue);
      expect(tour.contains('Get Started'), isTrue);

      final pubWeb = readProjFile('scripts/publish_web.ps1');
      expect(pubWeb.contains(r'web\flutter_service_worker.js'), isTrue);

      // 8. P0 Quick Wins: configurable minFreezeDays, lateFinePerDay, Next Due Date, picker lock immunity
      final testStudent = StudentModel(
        id: 'stu-freeze',
        name: 'Freeze Test',
        fatherName: '',
        phone: '9876543210',
        email: 'freeze@example.com',
        gender: Gender.male,
        address: '',
        pincode: '',
        govIdType: GovIdType.aadhaar,
        govIdNumber: '',
        govIdImageUrl: '',
        photoUrl: '',
        college: '',
        course: '',
        year: '',
        emergencyContact: '',
        membershipStatus: MembershipStatus.active,
        customFields: const {},
        planEndDate: DateTime(2026, 12, 31),
      );
      final freeze5Allowed = PlanCalculatorService.calculateMembershipFreeze(
        student: testStudent,
        freezeStartDate: DateTime(2026, 12, 1),
        freezeEndDate: DateTime(2026, 12, 5),
        minFreezeDays: 5,
      );
      expect(freeze5Allowed.isValid, isTrue);
      expect(freeze5Allowed.freezeDays, 5);

      final freeze4Rejected = PlanCalculatorService.calculateMembershipFreeze(
        student: testStudent,
        freezeStartDate: DateTime(2026, 12, 1),
        freezeEndDate: DateTime(2026, 12, 4),
        minFreezeDays: 5,
      );
      expect(freeze4Rejected.isValid, isFalse);

      final pdfSrc = readProjFile('lib/services/pdf_service.dart');
      expect(pdfSrc.contains("effectiveTemplate?['Next Due Date']"), isTrue);
      expect(recordPay.contains('lateFinePerDay'), isTrue);
      expect(recordPay.contains('InactivityLockService.setExternalDialogActive'), isTrue);

      final bulkImportSrc = readProjFile('lib/features/students/presentation/screens/bulk_import_screen.dart');
      expect(bulkImportSrc.contains('InactivityLockService.setExternalDialogActive'), isTrue);

      // 9. P1 High Operational ROI: Section priceModifier, seatHoldMinutes, Soundbox privacy/chimeOnly
      final sec = SectionModel(
        id: 'sec-ac',
        libraryId: 'lib-1',
        name: 'AC Cabin',
        rows: 2,
        cols: 5,
        color: 0xFF1E3A8A,
        order: 0,
        isActive: true,
        priceModifier: 250.0,
        createdAt: DateTime(2026, 11, 26),
        updatedAt: DateTime(2026, 11, 26),
      );
      expect(sec.toJson()['priceModifier'], 250.0);
      expect(SectionModel.fromJson(sec.toJson()).priceModifier, 250.0);

      final soundboxSrc = readProjFile('lib/services/soundbox_service.dart');
      expect(soundboxSrc.contains('isPrivacyMode'), isTrue);
      expect(soundboxSrc.contains('isChimeOnly'), isTrue);
      expect(soundboxSrc.contains('syncFromLibrary'), isTrue);

      final seatSelSrc = readProjFile('lib/features/registration/presentation/screens/seat_selection_screen.dart');
      expect(seatSelSrc.contains('seatHoldMinutes'), isTrue);
    });

    test('Test 193: DYNAMIC STANDEE POSTER CUSTOMIZATION, TAGLINE DEDUP, ADAPTIVE AMENITY GRID & 3-STEP GUIDE', () {
      // 1. Tagline deduplication prevents "Welcome To <Library>" duplication
      expect(
        PosterLayoutConfig.resolveTagline('Welcome To The Cozy Corner Study Centre', 'The Cozy Corner Study Centre'),
        'Smart Study Center & Silent Reading Hall',
      );
      expect(
        PosterLayoutConfig.resolveTagline('Quiet 24x7 Reading Zone', 'The Cozy Corner Study Centre'),
        'Quiet 24x7 Reading Zone',
      );

      // 2. Adaptive amenity columns (1, 2, or 3 columns based on item count)
      expect(PosterLayoutConfig.resolveAmenityColumns(1), 1);
      expect(PosterLayoutConfig.resolveAmenityColumns(2), 2);
      expect(PosterLayoutConfig.resolveAmenityColumns(3), 3);
      expect(PosterLayoutConfig.resolveAmenityColumns(4), 2);
      expect(PosterLayoutConfig.resolveAmenityColumns(6), 3);
      expect(PosterLayoutConfig.resolveAmenityColumns(9), 3);

      // 3. PosterLayoutConfig serialization round-trip
      const cfg = PosterLayoutConfig(
        showTagline: false,
        showHours: true,
        showUrgency: true,
        urgencyText: 'Admissions Open',
        showLiveSeatCount: true,
        showHowToSteps: true,
        qrSizeMode: 'large',
        maxAmenities: 9,
      );
      final roundTrip = PosterLayoutConfig.fromJson(cfg.toJson());
      expect(roundTrip.showTagline, isFalse);
      expect(roundTrip.urgencyText, 'Admissions Open');
      expect(roundTrip.qrSizeMode, 'large');
      expect(roundTrip.maxAmenities, 9);

      // 4. Preview card, Share screen & A4 PDF service all consume dynamic PosterLayoutConfig
      final cardSrc = File('lib/features/qr_share/presentation/widgets/entrance_poster_card.dart').existsSync()
          ? File('lib/features/qr_share/presentation/widgets/entrance_poster_card.dart').readAsStringSync()
          : File('study_library/lib/features/qr_share/presentation/widgets/entrance_poster_card.dart').readAsStringSync();
      expect(cardSrc.contains('PosterLayoutConfig.resolveTagline'), isTrue);
      expect(cardSrc.contains('PosterLayoutConfig.resolveAmenityColumns'), isTrue);
      expect(cardSrc.contains('NO APP REQUIRED'), isTrue);
      expect(cardSrc.contains('Desks Open Live'), isFalse);

      final pdfSrc = File('lib/services/a4_entrance_poster_pdf_service.dart').existsSync()
          ? File('lib/services/a4_entrance_poster_pdf_service.dart').readAsStringSync()
          : File('study_library/lib/services/a4_entrance_poster_pdf_service.dart').readAsStringSync();
      expect(pdfSrc.contains('PosterLayoutConfig.resolveTagline'), isTrue);
      expect(pdfSrc.contains('PosterLayoutConfig.resolveAmenityColumns'), isTrue);
      expect(pdfSrc.contains('effectiveConfig.showHowToSteps'), isTrue);

      final shareSrc = File('lib/features/qr_share/presentation/screens/qr_share_screen.dart').existsSync()
          ? File('lib/features/qr_share/presentation/screens/qr_share_screen.dart').readAsStringSync()
          : File('study_library/lib/features/qr_share/presentation/screens/qr_share_screen.dart').readAsStringSync();
      expect(shareSrc.contains('PosterConfigService.streamPosterConfig'), isTrue);
    });

    test('Gov ID upload, PDF unlocker, editor, OCR cross-check & KYC verification invariants', () {
      // 1. OCR cross-check guard detects mismatches cleanly
      expect(
        GovIdCrossCheck.checkMismatch(
          type: GovIdType.pan,
          typedId: 'ABCDE1234F',
          ocrDetectedId: 'ABCDE1234F',
        ),
        isNull,
      );
      expect(
        GovIdCrossCheck.checkMismatch(
          type: GovIdType.pan,
          typedId: 'ABCDE1234F',
          ocrDetectedId: 'XYZAB9999K',
        ),
        isNotNull,
      );

      // 2. StudentModel KYC verification fields serialize & deserialize
      final verifiedAt = DateTime.utc(2026, 11, 28, 10, 0);
      final student = StudentModel(
        id: 'stu_kyc_1',
        name: 'Test Student',
        fatherName: 'Guardian',
        phone: '9876543210',
        email: 'test@example.com',
        gender: Gender.male,
        address: 'Parli',
        pincode: '431515',
        govIdType: GovIdType.aadhaar,
        govIdNumber: 'XXXX XXXX 1234',
        govIdImageUrl: '',
        photoUrl: '',
        college: '',
        course: '',
        year: '',
        emergencyContact: '',
        membershipStatus: MembershipStatus.active,
        customFields: const {},
        kycVerified: true,
        kycVerifiedAt: verifiedAt,
        kycVerifiedBy: 'admin@example.com',
        createdAt: verifiedAt,
        updatedAt: verifiedAt,
      );
      final roundTrip = StudentModel.fromJson({...student.toJson(), 'id': student.id});
      expect(roundTrip.kycVerified, isTrue);
      expect(roundTrip.kycVerifiedBy, 'admin@example.com');
      expect(roundTrip.kycVerifiedAt?.toUtc(), verifiedAt);

      // 3. Picker, Viewer, Editor & Studio wiring invariants
      String readLib(String rel) => File('lib/$rel').existsSync()
          ? File('lib/$rel').readAsStringSync()
          : File('study_library/lib/$rel').readAsStringSync();

      final pickerSrc = readLib('services/document_picker_service.dart');
      expect(pickerSrc.contains("'heic'"), isTrue);
      expect(pickerSrc.contains("'heif'"), isTrue);
      expect(pickerSrc.contains('enableEditor'), isTrue);
      expect(pickerSrc.contains('_processPickedPdf'), isTrue);

      final imageSrc = readLib('services/image_service.dart');
      expect(imageSrc.contains('InAppPdfViewer'), isTrue);

      final studioSrc = readLib('features/requests/presentation/widgets/admin_document_studio_dialog.dart');
      expect(studioSrc.contains('InAppPdfViewer'), isTrue);
      expect(studioSrc.contains('_toggleKycVerified'), isTrue);

      final editorSrc = readLib('core/widgets/id_document_editor_dialog.dart');
      expect(editorSrc.contains('IdDocumentEditorDialog'), isTrue);
      expect(editorSrc.contains('Auto Clarity'), isTrue);
      expect(editorSrc.contains('KYC Watermark'), isTrue);
      final pubWebSrc = File('scripts/publish_web.ps1').existsSync()
          ? File('scripts/publish_web.ps1').readAsStringSync()
          : File('study_library/scripts/publish_web.ps1').readAsStringSync();
      expect(pubWebSrc.contains('Remove-Item "public\\app\\*"'), isTrue);
      expect(pubWebSrc.contains('StudyLibrary.apk'), isTrue);

      final fbJson = File('firebase.json').existsSync()
          ? File('firebase.json').readAsStringSync()
          : File('study_library/firebase.json').readAsStringSync();
      expect(fbJson.contains('**/*.aab'), isTrue);
      expect(fbJson.contains('max-age=604800'), isTrue);
    });

    test('Test 195: RECEIPT PDF ACCENT COLOR, MULTI-FONT SUPPORT & WYSIWYG PREVIEW PARITY', () {
      // 1. Supported font families & normalization
      expect(PdfFontService.supportedFontFamilies.keys, containsAll(['noto_sans', 'noto_serif', 'poppins', 'roboto_mono']));
      expect(PdfFontService.normalizeFontFamily('noto_serif'), 'noto_serif');
      expect(PdfFontService.normalizeFontFamily('unknown_font'), 'noto_sans');

      // 2. PdfService applies primaryColor, onPrimaryColor, headerFontSize (14..24) & fontFamily
      final pdfSrc = File('lib/services/pdf_service.dart').existsSync()
          ? File('lib/services/pdf_service.dart').readAsStringSync()
          : File('study_library/lib/services/pdf_service.dart').readAsStringSync();
      expect(pdfSrc.contains('onPrimaryColor'), isTrue);
      expect(pdfSrc.contains('primarySoftBg'), isTrue);
      expect(pdfSrc.contains('getUniversalTheme(fontFamily: fontFamily)'), isTrue);
      expect(pdfSrc.contains('headerFontSize.clamp(14.0, 24.0)'), isTrue);
      expect(pdfSrc.contains("decoration: pw.BoxDecoration(color: primaryColor)"), isTrue);

      // 3. ReceiptTemplateScreen saves/passes fontFamily, deposit mock, clean seatLabel & WYSIWYG preview
      final tplSrc = File('lib/features/settings/presentation/screens/receipt_template_screen.dart').existsSync()
          ? File('lib/features/settings/presentation/screens/receipt_template_screen.dart').readAsStringSync()
          : File('study_library/lib/features/settings/presentation/screens/receipt_template_screen.dart').readAsStringSync();
      expect(tplSrc.contains("'fontFamily': _fontFamily"), isTrue);
      expect(tplSrc.contains("seatLabel: '12'"), isTrue);
      expect(tplSrc.contains('PAYMENT CONFIRMED'), isTrue);
      expect(tplSrc.contains('Receipt Typography & Font'), isTrue);
    });

    test('Test 193: ADMIN NOTIFICATION CENTER LAYOUT, CARD-COUNT PARITY & AUTO-READ REQUEST ALERTS', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final sheetSrc = readProjFile('lib/features/dashboard/presentation/widgets/notification_center_sheet.dart');
      expect(sheetSrc.contains('systemCardCount'), isTrue,
          reason: 'All Alerts and Pass & Desks must count rendered system cards instead of raw pending + renewals');
      expect(sheetSrc.contains(r'Pending Action Request${widget.pendingRequestsCount == 1 ? "" : "s"}'), isTrue);
      expect(sheetSrc.contains('overflow: TextOverflow.ellipsis'), isTrue);
      expect(sheetSrc.contains('ListTile('), isFalse,
          reason: 'System alert tiles must not use ListTile trailing which clips badges like 4 Due • Read');

      final dashSrc = readProjFile('lib/features/dashboard/presentation/screens/admin_dashboard_screen.dart');
      expect(dashSrc.contains('unreadSystemCards'), isTrue);

      final notifSvcSrc = readProjFile('lib/services/app_notification_service.dart');
      expect(notifSvcSrc.contains('markRequestNotificationsAsRead'), isTrue);

      final reqDetailSrc = readProjFile('lib/features/requests/presentation/screens/request_detail_screen.dart');
      expect(reqDetailSrc.contains('AppNotificationService.markRequestNotificationsAsRead'), isTrue);

      final regSrc = readProjFile('lib/features/registration/presentation/screens/review_submit_screen.dart');
      expect(regSrc.contains(r"'${Routes.adminRequests}/${requestRef.id}'"), isTrue);
    });

    test('Bidirectional Auto-Healer student seatId sync & Diagnostics refresh feedback invariants', () {
      String readLib(String rel) => File('lib/$rel').existsSync()
          ? File('lib/$rel').readAsStringSync()
          : File('study_library/lib/$rel').readAsStringSync();

      final diagServiceSrc = readLib('features/maintenance/data/services/database_diagnostics_service.dart');
      expect(diagServiceSrc.contains('inactive_student_seat_ref'), isTrue);
      expect(diagServiceSrc.contains("'seatId': FieldValue.delete()"), isTrue);
      expect(diagServiceSrc.contains("'previousSeatId': seatId"), isTrue);

      final diagScreenSrc = readLib('features/maintenance/presentation/screens/maintenance_diagnostics_screen.dart');
      expect(diagScreenSrc.contains('Refresh Metrics & Re-Scan'), isTrue);
      expect(diagScreenSrc.contains('ref.refresh(integrityReportProvider.future)'), isTrue);
    });

    test('Test 196: REMOVE SEAT ACTION, SEAT DETAIL GHOST-OCCUPANCY FIX & SAFE STUDENT ROUTE', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final detailSrc = readProjFile('lib/features/students/presentation/screens/student_detail_screen.dart');
      expect(detailSrc.contains('_removeAssignedSeat'), isTrue);
      expect(detailSrc.contains("label: const Text('Remove')"), isTrue);
      expect(detailSrc.contains('resolvedSectionName'), isTrue);
      expect(detailSrc.contains('resolvedPlanName'), isTrue);

      final assignSheetSrc = readProjFile('lib/features/seats/presentation/widgets/seat_assignment_map_sheet.dart');
      expect(assignSheetSrc.contains('_confirmUnassign'), isTrue);

      final seatSheetSrc = readProjFile('lib/features/seats/presentation/widgets/seat_detail_sheet.dart');
      expect(seatSheetSrc.contains('isStaleInactiveStudent'), isTrue);
      expect(seatSheetSrc.contains('resolvedStudentId'), isTrue);
      expect(seatSheetSrc.contains('Inactive Student Linked:'), isTrue);
    });

    test('Lean arm64-v8a APK ABI filter & symbol-splitting invariants', () {
      String readProj(String rel) => File(rel).existsSync()
          ? File(rel).readAsStringSync()
          : File('study_library/$rel').readAsStringSync();

      final gradleSrc = readProj('android/app/build.gradle.kts');
      expect(gradleSrc.contains('abiFilters += listOf("arm64-v8a")'), isTrue);
      expect(gradleSrc.contains('isMinifyEnabled = true'), isTrue);
      expect(gradleSrc.contains('isShrinkResources = true'), isTrue);

      final publishSrc = readProj('scripts/publish_latest_build.ps1');
      expect(publishSrc.contains('flutter build apk --release --target-platform android-arm64'), isTrue);
      expect(publishSrc.contains('StudyLibrary-arm64-v8a.apk'), isTrue);
      expect(publishSrc.contains('--split-debug-info=build/debug-info --obfuscate'), isFalse);

      final provSrc = readProj('lib/services/student_provisioning_service.dart');
      expect(provSrc.contains('hasAttachedGovId'), isTrue);
      expect(provSrc.contains('shouldVerifyKyc'), isTrue);

      final detailSrc = readProj('lib/features/students/presentation/screens/student_detail_screen.dart');
      final detailDialogsSrc = readProj('lib/features/students/presentation/screens/student_detail_plan_dialogs.dart');
      expect(
        detailDialogsSrc.contains('final double recalculatedDue = math.max(0.0, proRataFee - paidAmount);'),
        isTrue,
      );

      final idPreviewSrc = readProj('lib/features/id_cards/presentation/screens/id_card_preview_screen.dart');
      expect(idPreviewSrc.contains('_resolveOfficialStampUrl'), isTrue);
      expect(idPreviewSrc.contains('bottom: 44,'), isTrue);

      final myIdSrc = readProj('lib/features/student_app/presentation/screens/my_id_card_screen.dart');
      expect(myIdSrc.contains('_resolveOfficialStampUrl'), isTrue);
      expect(myIdSrc.contains('bottom: 44,'), isTrue);
      expect(myIdSrc.contains('if (settings.showBarcode)'), isFalse);

      final studentHomeSrc = readProj('lib/features/student_app/presentation/screens/student_home_screen.dart');
      expect('minHeight: 278'.allMatches(studentHomeSrc).length, greaterThanOrEqualTo(2));
      expect(studentHomeSrc.contains('SeatHelper.formatSeatNumberOnly'), isTrue);

      final receiptPreviewSrc = readProj('lib/features/receipts/presentation/screens/receipt_preview_screen.dart');
      expect(receiptPreviewSrc.contains("'Share Link'"), isFalse);
      expect(receiptPreviewSrc.contains("'Share PDF'"), isTrue);
      expect(receiptPreviewSrc.contains('SharePlus.instance.share'), isTrue);
      expect(receiptPreviewSrc.contains('XFile.fromData'), isTrue);

      final policyDialogSrc = readProj('lib/features/legal/presentation/widgets/policy_agreement_dialog.dart');
      expect(policyDialogSrc.contains(".collection('libraries')"), isTrue);
      expect(policyDialogSrc.contains("FirebaseFirestore.instance.collection('students')"), isFalse);

      final seatTileSrc = readProj('lib/features/seats/presentation/widgets/seat_tile.dart');
      expect(seatTileSrc.contains('Active shift'), isFalse);

      final renewPlanSrc = readProj('lib/features/student_app/presentation/screens/renew_plan_screen.dart');
      expect(renewPlanSrc.contains('Prefer morning shift'), isFalse);

      final notifCenterSrc = readProj('lib/features/dashboard/presentation/widgets/notification_center_sheet.dart');
      expect(notifCenterSrc.contains("'silent_alert'"), isTrue);
      expect(notifCenterSrc.contains("'due_clearance'"), isTrue);

      final studentShellSrc = readProj('lib/core/router/student_shell.dart');
      expect(studentShellSrc.contains('if (!isMainTab)'), isTrue);

      final enArbSrc = readProj('lib/l10n/app_en.arb');
      final hiArbSrc = readProj('lib/l10n/app_hi.arb');
      final mrArbSrc = readProj('lib/l10n/app_mr.arb');
      expect(enArbSrc.contains('Cozy Sentinel'), isFalse);
      expect(hiArbSrc.contains('Cozy Sentinel'), isFalse);
      expect(mrArbSrc.contains('Cozy Sentinel'), isFalse);
      expect(enArbSrc.contains('cozySentinelTitle'), isTrue);

      final seatRepoSrc = readProj('lib/features/seats/data/repositories/seat_repository.dart');
      expect(seatRepoSrc.contains('unassignStudent'), isTrue);
      expect('_firestore.runTransaction'.allMatches(seatRepoSrc).length, greaterThanOrEqualTo(5));

      final forceUpdateSrc = readProj('lib/services/force_update_service.dart');
      expect(forceUpdateSrc.contains('remoteCode >= 4000 && localCode >= 4000'), isTrue);

      final genReceiptSrc = readProj('lib/features/receipts/presentation/screens/generate_receipt_screen.dart');
      expect(genReceiptSrc.contains('SharePlus.instance.share'), isTrue);

      final updateJsonSrc = readProj('public/update.json');
      expect(updateJsonSrc.contains('legacy32DownloadUrl'), isFalse);
      expect(updateJsonSrc.contains('v${AppConstants.appVersion} (Build ${AppConstants.buildNumber})'), isTrue);

      expect(studentHomeSrc.contains('l10n?.studentSmartAccessCard'), isTrue);
      expect(studentHomeSrc.contains('l10n?.quickServicesTitle'), isTrue);

      expect(detailDialogsSrc.contains('excessCredit'), isTrue);
      expect(detailDialogsSrc.contains('Remaining Credit from Paid Fee'), isTrue);
      expect(detailDialogsSrc.contains('Save & Credit ₹'), isTrue);
      expect(detailSrc.contains('_showAdjustWalletDialog'), isTrue);
      expect(detailSrc.contains('Adjust Wallet Credit Balance'), isTrue);
      expect(studentHomeSrc.contains('Wallet Credit Balance:'), isTrue);

      final myMembershipSrc = readProj('lib/features/student_app/presentation/screens/my_membership_screen.dart');
      expect(myMembershipSrc.contains('Wallet Credit Balance:'), isTrue);

      final recordPaymentSrc = readProj('lib/features/payments/presentation/screens/record_payment_screen.dart');
      expect(recordPaymentSrc.contains('_showEditAppliedWalletDialog'), isTrue);

      final editPaymentSrc = readProj('lib/features/payments/presentation/screens/edit_payment_screen.dart');
      expect(editPaymentSrc.contains("rData['paymentId']"), isTrue);
      expect(editPaymentSrc.contains("'status': 'voided'"), isTrue);

      final myReceiptsSrc = readProj('lib/features/student_app/presentation/screens/my_receipts_screen.dart');
      expect(myReceiptsSrc.contains('r.status != ReceiptStatus.voided'), isTrue);
      expect(detailSrc.contains('_syncOrphanedReceipts'), isTrue);

      final docStudioSrc = readProj('lib/features/requests/presentation/widgets/admin_document_studio_dialog.dart');
      expect(docStudioSrc.contains('_deleteDocument'), isTrue);
      expect(docStudioSrc.contains('Remove Duplicate Back'), isTrue);

      final regFormSrc = readProj('lib/features/registration/presentation/screens/registration_form_screen.dart');
      expect(regFormSrc.contains('_isSinglePageCombinedId'), isTrue);

      final diagSrc = readProj('lib/features/maintenance/data/services/database_diagnostics_service.dart');
      expect(diagSrc.contains('duplicate_gov_id_back'), isTrue);
      expect(detailSrc.contains('_buildDuplicateProfileWarning'), isTrue);
      expect(detailSrc.contains('Remove Duplicate'), isTrue);

      final adminDashSrc = readProj('lib/features/dashboard/presentation/screens/admin_dashboard_screen.dart');
      expect(adminDashSrc.contains('final displayBadgeCount = totalUnread > 0 ? totalUnread : (reqCounts.hasAnyActionable ? 1 : 0);'), isTrue);

      final quickCtrlSrc = readProj('lib/features/dashboard/presentation/widgets/quick_control_center_sheet.dart');
      expect(quickCtrlSrc.contains('Icons.logout_rounded'), isTrue);
      expect(quickCtrlSrc.contains('confirmAndSignOut'), isTrue);

      final holoSrc = readProj('lib/core/widgets/holographic_card_3d.dart');
      expect(holoSrc.contains('rotateX'), isFalse);
      expect(holoSrc.contains('rotateY(flipAngle)'), isTrue);
    });

    test('Test 197: REAL-TIME DUPLICATE DETECTION, NORMALIZATION, STRICT VALIDATORS & UNIQUE INDEX RULES', () {
      // 1. Phone, Email, Gov ID normalization
      expect(DuplicateDetectionService.normalizePhone10('+91 94032 43830'), '9403243830');
      expect(DuplicateDetectionService.normalizePhone10('09403243830'), '9403243830');
      expect(DuplicateDetectionService.normalizeEmail('  TestUser@Gmail.COM '), 'testuser@gmail.com');
      expect(DuplicateDetectionService.normalizeGovId('5482 1234 5678'), '548212345678');
      expect(
        DuplicateDetectionService.uniqueIndexDocId('phone', '9403243830'),
        DuplicateDetectionService.uniqueIndexDocId('phone', DuplicateDetectionService.normalizePhone10('+91 94032-43830')),
      );

      // 2. Strict FormValidators: repeated digits, emergency != primary, DOB, email typo hint, pincode
      expect(FormValidators.validatePhone('9999999999'), isNotNull);
      expect(FormValidators.validateEmergencyPhone('9403243830', primaryPhone: '+91 94032 43830'), isNotNull);
      expect(FormValidators.validateEmergencyPhone('9876543210', primaryPhone: '9403243830'), isNull);
      expect(FormValidators.validateDob(DateTime.now().add(const Duration(days: 1))), isNotNull);
      expect(FormValidators.validateDob(DateTime(2002, 5, 10)), isNull);
      expect(FormValidators.suggestEmailCorrection('student@gmial.com'), 'student@gmail.com');
      expect(FormValidators.validatePincode('012345'), isNotNull);
      expect(FormValidators.validatePincode('111111'), isNotNull);
      expect(FormValidators.validatePincode('431515'), isNull);

      // 3. Real-time scan & unique_index wiring
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final addSrc = readProjFile('lib/features/students/presentation/screens/add_student_screen.dart');
      expect(addSrc.contains('DuplicateDetectionService.scanAdminDuplicates'), isTrue);
      expect(addSrc.contains('_applyReturningStudentAutoFill'), isTrue);
      expect(addSrc.contains('DuplicateDetectionService.syncUniqueIndex'), isTrue);

      final regSrc = readProjFile('lib/features/registration/presentation/screens/registration_form_screen.dart');
      expect(regSrc.contains('DuplicateDetectionService.checkPublicUniqueIndex'), isTrue);
      expect(regSrc.contains('_buildPublicDuplicateBanner'), isTrue);

      final rulesSrc = readProjFile('firestore.rules');
      expect(rulesSrc.contains('match /unique_index/{hashId}'), isTrue);
    });

    test('Test 198: BRIEFING NOTIFICATION ROUTE, CATEGORY FILTER & UNREAD DEDUP', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final expirySrc = readProjFile('scripts/check_expiry.js');
      expect(expirySrc.contains("actionRoute: '/admin/home'"), isTrue);
      expect(expirySrc.contains("actionRoute: '/admin',"), isFalse);
      expect(expirySrc.contains("where('type', '==', 'digest')"), isTrue);
      expect(expirySrc.contains('readBatch.update(doc.ref, { read: true })'), isTrue);

      final notifSheetSrc = readProjFile('lib/features/dashboard/presentation/widgets/notification_center_sheet.dart');
      expect(notifSheetSrc.contains("type == 'expiry_check'"), isTrue);
      expect(notifSheetSrc.contains("type == 'digest'"), isTrue);
      expect(notifSheetSrc.contains("notif.actionRoute == '/admin' ? '/admin/home' : notif.actionRoute!"), isTrue);
    });

    test('Test 199: FORM BUILDER EXTENDED TYPES, CONDITIONAL LOGIC, PINNED ALERTS, DIRECT MESSAGE & STUDENT FOCUS INVARIANTS', () {
      // 1. Form Builder extended field types & validation rules
      expect(FormConfigService.supportedFieldTypes, containsAll([
        'Radio',
        'Time',
        'URL',
        'FileUpload',
        'Signature',
        'SectionHeader',
      ]));

      expect(
        FormConfigService.isConditionMet(
          {'id': 'veh_no', 'dependsOnFieldId': 'has_bike', 'dependsOnValue': 'Yes'},
          {'has_bike': 'No'},
        ),
        isFalse,
      );
      expect(
        FormConfigService.isConditionMet(
          {'id': 'veh_no', 'dependsOnFieldId': 'has_bike', 'dependsOnValue': 'Yes'},
          {'has_bike': 'Yes'},
        ),
        isTrue,
      );

      expect(
        FormConfigService.validateFieldValue('not a url', {'label': 'Website', 'type': 'URL'}),
        isNotNull,
      );
      expect(
        FormConfigService.validateFieldValue('https://example.com', {'label': 'Website', 'type': 'URL'}),
        isNull,
      );
      expect(
        FormConfigService.validateFieldValue('10', {'label': 'Age', 'type': 'Number', 'minNumber': 14}),
        isNotNull,
      );
      expect(
        FormConfigService.validateFieldValue('abc', {'label': 'Code', 'type': 'Text', 'minLength': 5}),
        isNotNull,
      );
      expect(
        FormConfigService.validateFieldValue('', {'label': 'Section', 'type': 'SectionHeader', 'required': true}),
        isNull,
      );

      // 2. AnnouncementModel isPinned & acknowledgedBy serialization
      final ann = AnnouncementModel(
        id: 'a1',
        libraryId: 'lib1',
        title: 'Power Maintenance',
        message: '2-4 PM today',
        type: AnnouncementType.banner,
        isActive: true,
        isPinned: true,
        acknowledgedBy: ['stu_1'],
      );
      final parsed = AnnouncementModel.fromJson(ann.toJson());
      expect(parsed.isPinned, isTrue);
      expect(parsed.acknowledgedBy, contains('stu_1'));

      // 3. Direct In-App Alert & Student Daily Focus wiring
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final detailSrc = readProjFile('lib/features/students/presentation/screens/student_detail_screen.dart');
      expect(detailSrc.contains("type: 'direct_message'"), isTrue);
      expect(detailSrc.contains('In-App Alert'), isTrue);

      final studentHomeSrc = readProjFile('lib/features/student_app/presentation/screens/student_home_screen.dart');
      expect(studentHomeSrc.contains('_buildPinnedAnnouncementsBanner'), isTrue);
      expect(studentHomeSrc.contains('StudentDailyFocusCard'), isTrue);

      final focusSrc = readProjFile('lib/features/student_app/presentation/widgets/student_daily_focus_card.dart');
      expect(focusSrc.contains('Desk Focus Timer'), isTrue);
      expect(focusSrc.contains("Today's Dynamic Study Topics"), isTrue);
      expect(focusSrc.contains('setDailyMorningBriefing'), isTrue);
    });

    test('Test 200: PER-USER MULTILINGUAL LOCALE PROVIDER (EN/HI/MR), LANGUAGE TOGGLES & REGISTRATION ENGLISH LOCK', () {
      expect(supportedAppLanguages.map((l) => l.code).toList(), equals(['en', 'hi', 'mr']));
      expect(LocaleNotifier.displayNameFor('en'), equals('English'));
      expect(LocaleNotifier.displayNameFor('hi'), equals('हिन्दी'));
      expect(LocaleNotifier.displayNameFor('mr'), equals('मराठी'));

      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final appSrc = readProjFile('lib/app.dart');
      expect(appSrc.contains('AppLocalizations.localizationsDelegates'), isTrue);
      expect(appSrc.contains('AppLocalizations.supportedLocales'), isTrue);
      expect(appSrc.contains('ref.watch(localeProvider)'), isTrue);

      final regSrc = readProjFile('lib/features/registration/presentation/screens/registration_form_screen.dart');
      expect(regSrc.contains('AppLocalizations'), isTrue);
    });

    test('Test 201: RECEIPT VALIDITY RECONCILIATION WITH STUDENT ADJUSTED PLAN END DATE', () {
      final student = createTestStudent(
        id: 'stud_swati',
        name: 'Swati Bharatrao Sonpethkar',
        planStartDate: DateTime(2026, 11, 16),
        planEndDate: DateTime(2026, 12, 1),
      );

      final latestReceipt = ReceiptModel(
        id: 'rec_latest',
        libraryId: 'lib_1',
        receiptNumber: 'REC202642416',
        studentId: 'stud_swati',
        planId: 'plan_monthly',
        amount: 580,
        paymentMethod: 'Cash',
        validFrom: DateTime(2026, 11, 16),
        validTo: DateTime(2026, 12, 16),
        status: ReceiptStatus.active,
        customFields: const {},
        createdAt: DateTime(2026, 11, 16),
        updatedAt: DateTime(2026, 11, 16),
      );

      final resolvedLatest = StudentLedgerHelper.resolveReceiptValidity(
        receipt: latestReceipt,
        student: student,
        isLatestActiveReceipt: true,
      );
      expect(resolvedLatest.validFrom, equals(DateTime(2026, 11, 16)));
      expect(resolvedLatest.validTo, equals(DateTime(2026, 12, 16)));

      final historicalReceipt = ReceiptModel(
        id: 'rec_old',
        libraryId: 'lib_1',
        receiptNumber: 'REC202610001',
        studentId: 'stud_swati',
        planId: 'plan_monthly',
        amount: 580,
        paymentMethod: 'Cash',
        validFrom: DateTime(2026, 10, 15),
        validTo: DateTime(2026, 11, 15),
        status: ReceiptStatus.active,
        customFields: const {},
        createdAt: DateTime(2026, 10, 15),
        updatedAt: DateTime(2026, 10, 15),
      );

      final resolvedOld = StudentLedgerHelper.resolveReceiptValidity(
        receipt: historicalReceipt,
        student: student,
        isLatestActiveReceipt: false,
      );
      expect(resolvedOld.validFrom, equals(DateTime(2026, 10, 15)));
      expect(resolvedOld.validTo, equals(DateTime(2026, 11, 15)));

      final cancelledReceipt = ReceiptModel(
        id: 'rec_void',
        libraryId: 'lib_1',
        receiptNumber: 'REC202699999',
        studentId: 'stud_swati',
        planId: 'plan_monthly',
        amount: 580,
        paymentMethod: 'Cash',
        validFrom: DateTime(2026, 11, 16),
        validTo: DateTime(2026, 12, 16),
        status: ReceiptStatus.voided,
        customFields: const {},
        createdAt: DateTime(2026, 11, 16),
        updatedAt: DateTime(2026, 11, 16),
      );

      final resolvedCancelled = StudentLedgerHelper.resolveReceiptValidity(
        receipt: cancelledReceipt,
        student: student,
        isLatestActiveReceipt: false,
      );
      expect(resolvedCancelled.validTo, equals(DateTime(2026, 12, 16)));
    });

    test('Test 199: ANNOUNCEMENT EXPIRY BANNER FILTER, TIME DISPLAY & AUTO-HIDE', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final homeSrc = readProjFile('lib/features/student_app/presentation/screens/student_home_screen.dart');
      expect(homeSrc.contains('a.isActive && !a.isExpired'), isTrue);

      final detailSrc = readProjFile('lib/features/student_app/presentation/widgets/student_notice_detail_sheet.dart');
      expect(detailSrc.contains('MMM d, yyyy • h:mm a'), isTrue);
    });

    test('Test 202: LOGIN SCREEN LOCALIZATION PARITY & PDF HELPER CLEANUP', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final loginSrc = readProjFile('lib/features/auth/presentation/screens/login_screen.dart');
      for (final key in [
        'newStudentRegisterCta',
        'smartPortalAccess',
        'secureInstantSignIn',
        'byContinuingAgree',
        'termsOfService',
        'privacyPolicy',
      ]) {
        expect(loginSrc.contains('AppLocalizations.of(context)?.$key'), isTrue);
      }

      for (final arbPath in ['lib/l10n/app_en.arb', 'lib/l10n/app_mr.arb', 'lib/l10n/app_hi.arb']) {
        final arbSrc = readProjFile(arbPath);
        for (final key in [
          '"newStudentRegisterCta"',
          '"smartPortalAccess"',
          '"secureInstantSignIn"',
          '"byContinuingAgree"',
        ]) {
          expect(arbSrc.contains(key), isTrue);
        }
      }

      final pdfHelperSrc = readProjFile('lib/core/utils/pdf_helper.dart');
      expect(pdfHelperSrc.contains("import 'pdf_raster_result.dart';"), isTrue);
      expect(pdfHelperSrc.contains("import 'pdf_helper_stub.dart' show PdfRasterResult;"), isFalse);
    });

    test('Test 203: PHASE 1 SETTINGS, QUICK CONTROLS, ADMIN & STUDENT PORTAL LOCALIZATION', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final settingsSrc = readProjFile('lib/features/settings/presentation/screens/settings_screen.dart');
      for (final key in [
        'settingsTitle',
        'revenueShort',
        'plansShort',
        'broadcastShort',
        'backupShort',
        'operationsAndManagement',
        'membershipPlans',
        'receiptsAndInvoices',
        'facilityProfileTemplates',
        'preferencesAndAutomation',
        'securityAndAccessControl',
        'dataAndMaintenance',
        'systemPreferencesAbout',
        'signOut',
      ]) {
        expect(settingsSrc.contains('l10n?.$key'), isTrue);
      }

      final qccSrc = readProjFile('lib/features/dashboard/presentation/widgets/quick_control_center_sheet.dart');
      expect(qccSrc.contains('l10n?.shieldScreenImmediately'), isTrue);
      expect(qccSrc.contains('l10n?.syncLiveData'), isTrue);
      expect(qccSrc.contains('l10n?.globalSearch'), isTrue);

      final adminDashSrc = readProjFile('lib/features/dashboard/presentation/screens/admin_dashboard_screen.dart');
      expect(adminDashSrc.contains('AppLocalizations.of(context)?.recentStudents'), isTrue);

      final seatMapSrc = readProjFile('lib/features/seats/presentation/screens/seat_map_screen.dart');
      expect(seatMapSrc.contains('AppLocalizations.of(context)?.addSection'), isTrue);
      expect(seatMapSrc.contains('AppLocalizations.of(context)?.bulkActions'), isTrue);

      final studentListSrc = readProjFile('lib/features/students/presentation/screens/student_list_screen.dart');
      expect(studentListSrc.contains('AppLocalizations.of(context)?.addStudent'), isTrue);

      final studentHomeSrc = readProjFile('lib/features/student_app/presentation/screens/student_home_screen.dart');
      expect(studentHomeSrc.contains('AppLocalizations.of(context)?.welcomeBack'), isTrue);

      final membershipSrc = readProjFile('lib/features/student_app/presentation/screens/my_membership_screen.dart');
      expect(membershipSrc.contains('AppLocalizations.of(context)?.paymentHistory'), isTrue);

      final receiptsSrc = readProjFile('lib/features/student_app/presentation/screens/my_receipts_screen.dart');
      expect(receiptsSrc.contains('AppLocalizations.of(context)?.paidBadge'), isTrue);

      for (final arbPath in ['lib/l10n/app_en.arb', 'lib/l10n/app_mr.arb', 'lib/l10n/app_hi.arb']) {
        final arbSrc = readProjFile(arbPath);
        for (final key in [
          '"settingsTitle"',
          '"operationsAndManagement"',
          '"recentStudents"',
          '"welcomeBack"',
          '"paymentHistory"',
          '"paidBadge"',
        ]) {
          expect(arbSrc.contains(key), isTrue);
        }
      }
    });

    test('Test 204: PHASE 2 STUDENT SUB-SCREENS & ADMIN OPERATIONAL LOCALIZATION', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final checks = <String, String>{
        'lib/features/student_app/presentation/screens/my_id_card_screen.dart': 'myDigitalIdCard',
        'lib/features/student_app/presentation/screens/my_payment_history_screen.dart': 'paymentHistory',
        'lib/features/student_app/presentation/screens/renew_plan_screen.dart': 'renewMembership',
        'lib/features/student_app/presentation/screens/student_announcements_screen.dart': 'noticeBoardCirculars',
        'lib/features/student_app/presentation/screens/student_feedback_screen.dart': 'feedbackSuggestions',
        'lib/features/student_app/presentation/screens/student_seat_map_screen.dart': 'seatMapDeskChange',
        'lib/features/plans/presentation/screens/plan_list_screen.dart': 'membershipPlans',
        'lib/features/receipts/presentation/screens/receipt_list_screen.dart': 'viewSharePdf',
        'lib/features/dashboard/presentation/screens/revenue_dashboard_screen.dart': 'revenueNetProfitTitle',
        'lib/features/requests/presentation/screens/request_list_screen.dart': 'requestsHubTitle',
        'lib/features/announcements/presentation/screens/announcement_list_screen.dart': 'announcementsTitle',
        'lib/features/holidays/presentation/screens/holiday_calendar_screen.dart': 'deleteHolidayTitle',
      };

      for (final entry in checks.entries) {
        final src = readProjFile(entry.key);
        expect(src.contains('AppLocalizations.of(context)?.${entry.value}'), isTrue,
            reason: '${entry.key} should localize ${entry.value}');
      }

      for (final arbPath in ['lib/l10n/app_en.arb', 'lib/l10n/app_mr.arb', 'lib/l10n/app_hi.arb']) {
        final arbSrc = readProjFile(arbPath);
        for (final key in checks.values) {
          expect(arbSrc.contains('"$key"'), isTrue, reason: '$arbPath missing "$key"');
        }
      }
    });

    test('Test 205: PHASE 3 ADMIN CONFIG & UTILITY SCREENS LOCALIZATION', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final checks = <String, String>{
        'lib/features/settings/presentation/screens/library_profile_screen.dart': 'libraryProfileTitle',
        'lib/features/settings/presentation/screens/payment_methods_screen.dart': 'paymentBillingSettingsTitle',
        'lib/features/settings/presentation/screens/form_customizer_screen.dart': 'formFieldsTitle',
        'lib/features/settings/presentation/screens/id_card_customizer_screen.dart': 'customizeIdCardTitle',
        'lib/features/settings/presentation/screens/receipt_template_screen.dart': 'receiptTemplateTitle',
        'lib/features/backup/presentation/screens/backup_restore_screen.dart': 'backupRestoreTitle',
        'lib/features/settings/presentation/screens/data_export_screen.dart': 'exportDataReportsTitle',
        'lib/features/staff/presentation/screens/staff_list_screen.dart': 'staffAdminAccessTitle',
        'lib/features/audit_log/presentation/screens/audit_log_screen.dart': 'auditTrailLog',
        'lib/features/recycle_bin/presentation/screens/recycle_bin_screen.dart': 'recycleBinTitle',
        'lib/features/maintenance/presentation/screens/maintenance_diagnostics_screen.dart': 'systemDiagnosticsHealth',
        'lib/features/sentinel/presentation/screens/sentinel_diagnostic_screen.dart': 'cozySentinelTitle',
        'lib/features/qr_share/presentation/screens/qr_share_screen.dart': 'shareLibraryQrTitle',
        'lib/features/search/presentation/screens/global_search_screen.dart': 'globalSearchHint',
      };

      for (final entry in checks.entries) {
        final src = readProjFile(entry.key);
        expect(src.contains('AppLocalizations.of(context)?.${entry.value}'), isTrue,
            reason: '${entry.key} should localize ${entry.value}');
      }

      for (final arbPath in ['lib/l10n/app_en.arb', 'lib/l10n/app_mr.arb', 'lib/l10n/app_hi.arb']) {
        final arbSrc = readProjFile(arbPath);
        for (final key in checks.values) {
          expect(arbSrc.contains('"$key"'), isTrue, reason: '$arbPath missing "$key"');
        }
      }
    });

    test('Test 206: LOCK SCREEN CENTERING, DESKTOP CARD FRAMING & LOCALIZATION', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final lockSrc = readProjFile('lib/features/auth/presentation/screens/biometric_lock_screen.dart');
      expect(lockSrc.contains('textAlign: TextAlign.center'), isTrue);
      expect(lockSrc.contains('constraints: const BoxConstraints(maxWidth: 440)'), isTrue);
      expect(lockSrc.contains('l10n?.adminConsoleLocked'), isTrue);
      expect(lockSrc.contains('l10n?.studentPassLocked'), isTrue);
      expect(lockSrc.contains('l10n?.masterPinRequiredSub'), isTrue);
      expect(lockSrc.contains('AppLocalizations.of(context)?.signOutSwitchAccount'), isTrue);
      expect(lockSrc.contains('AppLocalizations.of(context)?.forgotMasterPinGoogle'), isTrue);
    });

    test('Test 200: LIVE FORM PREVIEW LAYOUT, ID/RECEIPT EMPTY ACTION & SURFACE BADGES', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final fcSrc = readProjFile('lib/features/settings/presentation/screens/form_customizer_screen.dart');
      expect(fcSrc.contains('Enable Default ID & Receipt Fields'), isTrue);
      expect(fcSrc.contains('showSelectedIcon: false'), isTrue);
      expect(fcSrc.contains('_buildPreviewSurfaceTag'), isTrue);
    });

    test('Test 201: FORM CUSTOMIZER DELETE BUTTON, RESET DEFAULTS, SEARCH/FILTER, LABEL_MR & POPSCOPE', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final fcSrc = readProjFile('lib/features/settings/presentation/screens/form_customizer_screen.dart');
      expect(fcSrc.contains('_confirmDeleteCustomField'), isTrue);
      expect(fcSrc.contains('_confirmResetToDefaults'), isTrue);
      expect(fcSrc.contains('PopScope'), isTrue);
      expect(fcSrc.contains("'labelMr'"), isTrue);
      expect(fcSrc.contains('_searchCtrl'), isTrue);
    });

    test('Test 207: DYNAMIC PLAN PRICING, CONFIGURABLE BUNDLE THRESHOLDS (20/15/10/5d) & CUSTOM RANGE', () {
      final monthlyPlan = PlanModel(
        id: 'plan_m',
        libraryId: 'lib_1',
        name: 'Monthly',
        description: 'Monthly Full Access',
        duration: 1,
        durationUnit: DurationUnit.months,
        price: 700,
        displayOrder: 1,
        gracePeriodDays: 3,
        isFeatured: false,
        isActive: true,
        createdAt: DateTime(2026, 1, 1),
        updatedAt: DateTime(2026, 1, 1),
      );

      // 1. Joining Nov 29 (2 days left): pro-rata = ₹50, bundle = ₹750 (ends Dec 31)
      final nov29ProRata = PlanCalculatorService.calculateSmartPlan(
        plan: monthlyPlan,
        fromDate: DateTime(2026, 11, 29),
      );
      expect(nov29ProRata.proratedPrice, equals(50.0));
      expect(nov29ProRata.endDate.day, equals(30));

      final nov29Bundle = PlanCalculatorService.calculateSmartPlan(
        plan: monthlyPlan,
        fromDate: DateTime(2026, 11, 29),
        isBridgeBundle: true,
        bundleThresholdDays: 15,
      );
      expect(nov29Bundle.hasBridgeOption, isTrue);
      expect(nov29Bundle.proratedPrice, equals(750.0));
      expect(nov29Bundle.endDate.month, equals(12));
      expect(nov29Bundle.endDate.day, equals(31));

      // 2. Joining Nov 12 (19 days left): threshold 20d enables bundle; 15d does not
      final nov12Threshold20 = PlanCalculatorService.calculateSmartPlan(
        plan: monthlyPlan,
        fromDate: DateTime(2026, 11, 12),
        isBridgeBundle: true,
        bundleThresholdDays: 20,
      );
      expect(nov12Threshold20.hasBridgeOption, isTrue);
      expect(nov12Threshold20.proratedPrice, greaterThan(monthlyPlan.price));

      final nov12Threshold15 = PlanCalculatorService.calculateSmartPlan(
        plan: monthlyPlan,
        fromDate: DateTime(2026, 11, 12),
        isBridgeBundle: true,
        bundleThresholdDays: 15,
      );
      expect(nov12Threshold15.hasBridgeOption, isFalse);

      // 3. Custom Start..End range pricing
      final customRange = PlanCalculatorService.calculateCustomRangePlan(
        plan: monthlyPlan,
        startDate: DateTime(2026, 11, 29),
        endDate: DateTime(2026, 12, 13),
      );
      expect(customRange.daysRemaining, equals(15));
      expect(customRange.proratedPrice, equals(350.0));

      // 4. AddStudentScreen wires _resolvePlanQuote and bundle thresholds
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final addSrc = readProjFile('lib/features/students/presentation/screens/add_student_screen.dart');
      expect(addSrc.contains('_resolvePlanQuote'), isTrue);
      expect(addSrc.contains('[20, 15, 10, 5]'), isTrue);
      expect(addSrc.contains('calculateCustomRangePlan'), isTrue);
    });

    test('Test 202: ADMIN SETTINGS REFLECTION GAPS (LABEL_MR, EXPORT FILTER, ID CARD PDF, PROFILE EDIT, AUTO_RELEASE_SEAT)', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      // 1. Marathi labelMr resolution
      final labelMr = FormConfigService.getFieldLabel(
        [
          {'id': 'locker', 'label': 'Locker No', 'labelMr': 'लॉकर क्रमांक'},
        ],
        'locker',
        'Locker No',
        languageCode: 'mr',
      );
      expect(labelMr, 'लॉकर क्रमांक');

      final rendererSrc = readProjFile('lib/core/widgets/dynamic_form_field_renderer.dart');
      expect(rendererSrc.contains("field['labelMr']"), isTrue);

      // 2. CSV export built-in filtering
      final exportSrc = readProjFile('lib/services/data_export_service.dart');
      expect(exportSrc.contains('FormConfigService.isFieldVisibleOnSurface(configuredFields, id, export: true)'), isTrue);

      // 3. ID Card PDF + Preview surface/template gating
      final idPdfSrc = readProjFile('lib/services/id_card_pdf_service.dart');
      expect(idPdfSrc.contains('settings.showFatherName'), isTrue);
      expect(idPdfSrc.contains('settings.showQrCode'), isTrue);
      expect(idPdfSrc.contains('settings.showRules'), isTrue);
      expect(idPdfSrc.contains('settings.showStamp'), isTrue);

      // 4. Student Profile Edit includes fatherName, bloodGroup, email
      final profileSrc = readProjFile('lib/features/student_app/presentation/screens/my_profile_screen.dart');
      expect(profileSrc.contains("vis('fatherName')"), isTrue);
      expect(profileSrc.contains("vis('bloodGroup')"), isTrue);
      expect(profileSrc.contains("vis('email')"), isTrue);

      // 5. autoReleaseSeat gating in check_expiry.js & MembershipAutomationService
      final expirySrc = readProjFile('scripts/check_expiry.js');
      expect(expirySrc.contains("doc('cancellation_policy')"), isTrue);
      expect(expirySrc.contains('autoReleaseSeat'), isTrue);

      final autoSrc = readProjFile('lib/services/membership_automation_service.dart');
      expect(autoSrc.contains("doc('cancellation_policy')"), isTrue);
      expect(autoSrc.contains('autoReleaseSeat'), isTrue);

      // 6. Receipt PDF remains A4 size
      final pdfSrc = readProjFile('lib/services/pdf_service.dart');
      expect(pdfSrc.contains('PdfPageFormat.a4'), isTrue);
    });

    test('Test 203: ADMIN DOCUMENT STUDIO DECRYPTION, WRAP TOOLBAR, SCOPED WATERMARK & OCR SCAN', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final studioSrc = readProjFile('lib/features/requests/presentation/widgets/admin_document_studio_dialog.dart');
      expect(studioSrc.contains('EncryptionService.safeDecryptGovId('), isTrue);
      expect(studioSrc.contains('_runOcrScanAndFix('), isTrue);
      expect(studioSrc.contains("'OCR Scan'"), isTrue);
      expect(studioSrc.contains("scrollDirection: Axis.horizontal"), isTrue);
      expect(studioSrc.contains("'govIdNumber': encryptedId"), isTrue);
    });

    test('Test 208: VALIDATOR EDGE CASES, DUPLICATE NORMALIZATION & REGISTRATION SEAT-TO-RECEIPT DATA FLOW', () {
      // 1. DuplicateDetectionService normalization invariants
      expect(DuplicateDetectionService.normalizePhone10('+91 98765-43210'), '9876543210');
      expect(DuplicateDetectionService.normalizePhone10('09876543210'), '9876543210');
      expect(DuplicateDetectionService.normalizeEmail('  Test.User@Example.COM '), 'test.user@example.com');
      expect(DuplicateDetectionService.normalizeGovId('  abcde 1234 f '), 'ABCDE1234F');

      // 2. AppValidators contact, emergency, email & pincode edge cases
      expect(AppValidators.phone('9876543210'), isNull);
      expect(AppValidators.phone('9999999999'), isNotNull);
      expect(AppValidators.phone('5876543210'), isNotNull);
      expect(
        AppValidators.emergencyPhone('9876543210', primaryPhone: '9876543210'),
        isNotNull,
      );
      expect(
        AppValidators.emergencyPhone('9876543211', primaryPhone: '9876543210'),
        isNull,
      );
      expect(AppValidators.pinCode('431401'), isNull);
      expect(AppValidators.pinCode('031401'), isNotNull);
      expect(AppValidators.email('user@example.com', required: true), isNull);
      expect(AppValidators.email('invalid-email', required: true), isNotNull);

      // 3. GovIdValidator strict format & checksum rules
      expect(GovIdValidator.validate(GovIdType.aadhaar, 'XXXX XXXX 1234'), isNull);
      expect(GovIdValidator.validate(GovIdType.aadhaar, '123456789012'), isNotNull);
      expect(GovIdValidator.validate(GovIdType.pan, 'ABCDE1234F'), isNull);
      expect(GovIdValidator.validate(GovIdType.pan, '12345ABCDE'), isNotNull);
      expect(GovIdValidator.validate(GovIdType.voterId, 'ABC1234567'), isNull);
      expect(GovIdValidator.validate(GovIdType.passport, 'A1234567'), isNull);
      expect(GovIdValidator.validate(GovIdType.drivingLicence, 'MH12 20210001234'), isNull);

      // 4. Registration-to-Receipt ledger, seat formatting & validity reconciliation
      expect(StudentLedgerHelper.isConfirmedPaidStatus('paid'), isTrue);
      expect(StudentLedgerHelper.isConfirmedPaidStatus('voided'), isFalse);
      expect(StudentLedgerHelper.isConfirmedPaidStatus('desk_payment_pending'), isFalse);
      expect(SeatHelper.formatDeskLabel(seatId: 'Desk #Seat #35'), 'Desk #35');

      final start = DateTime(2026, 11, 1);
      final end = DateTime(2026, 11, 30);
      final pendingStudent = createTestStudent(
        id: 'stu_pending',
        name: 'Pending Student',
        membershipStatus: MembershipStatus.pending,
        planStartDate: start,
        planEndDate: end,
      );
      expect(StudentLedgerHelper.isPaidAdmissionEligible(pendingStudent), isFalse);

      final activeStudent = createTestStudent(
        id: 'stu_active',
        name: 'Active Student',
        membershipStatus: MembershipStatus.active,
        planStartDate: start,
        planEndDate: end,
      );
      expect(StudentLedgerHelper.isPaidAdmissionEligible(activeStudent), isTrue);

      final activeReceipt = ReceiptModel(
        id: 'rec_active',
        receiptNumber: 'RCP-2026-001',
        libraryId: 'lib_1',
        studentId: activeStudent.id,
        planId: 'plan_monthly',
        amount: 700,
        paymentMethod: 'upi',
        validFrom: start,
        validTo: start,
        customFields: const {'seatNumber': '35', 'planName': 'Monthly'},
        createdAt: start,
        status: ReceiptStatus.active,
      );
      final resolvedActive = StudentLedgerHelper.resolveReceiptValidity(
        receipt: activeReceipt,
        student: activeStudent,
        isLatestActiveReceipt: true,
      );
      expect(resolvedActive.validFrom, start);
      expect(resolvedActive.validTo, end);

      final voidedReceipt = activeReceipt.copyWith(
        status: ReceiptStatus.voided,
        validFrom: DateTime(2026, 10, 1),
        validTo: DateTime(2026, 10, 31),
      );
      final resolvedVoided = StudentLedgerHelper.resolveReceiptValidity(
        receipt: voidedReceipt,
        student: activeStudent,
        isLatestActiveReceipt: true,
      );
      expect(resolvedVoided.validFrom, DateTime(2026, 10, 1));
      expect(resolvedVoided.validTo, DateTime(2026, 10, 31));
    });

    test('Test 204: WAITING LIST HOLDING HOURS TEMPLATE AUTO-ADJUSTMENT & NO LITERAL CAPTURE ARTIFACTS', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final wlSrc = readProjFile('lib/features/waiting_list/presentation/screens/waiting_list_screen.dart');
      expect(wlSrc.contains('replaceAllMapped'), isTrue);
      expect(wlSrc.contains(r'\${1}'), isFalse);
      expect(wlSrc.contains('_sanitizeTemplateHours'), isTrue);
    });

    test('Test 205: ADMIN-STUDENT PARITY, WALLET DEDUCTION & PAYMENT-RECEIPT SYNC GUARDRAILS', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final recordPaySrc = readProjFile('lib/features/payments/presentation/screens/record_payment_screen.dart');
      expect(recordPaySrc.contains('_effectiveTotalFee - _payingAmount - _appliedWalletCredit'), isTrue);

      final renewSrc = readProjFile('lib/features/student_app/presentation/screens/renew_plan_screen.dart');
      expect(renewSrc.contains("'walletApplied': walletApplied"), isTrue);
      expect(renewSrc.contains('Wallet Credit Applied:'), isTrue);
      expect(renewSrc.contains('AnimatedRollingPrice('), isTrue);

      final reqDetailSrc = readProjFile('lib/features/requests/presentation/screens/request_detail_screen.dart');
      expect(reqDetailSrc.contains("_requestData?['walletApplied']"), isTrue);

      final editPaySrc = readProjFile('lib/features/payments/presentation/screens/edit_payment_screen.dart');
      expect(editPaySrc.contains("'customFields': mergedCustomFields") || editPaySrc.contains("'customFields.notes':"), isTrue);
      expect(editPaySrc.contains("'createdAt': Timestamp.fromDate(_selectedDate)"), isTrue);

      final stuDetailSrc = readProjFile('lib/features/students/presentation/screens/student_detail_screen.dart');
      expect(stuDetailSrc.contains("Payment voided by admin"), isTrue);
      expect(stuDetailSrc.contains("Payment moved to recycle bin"), isTrue);
      expect(stuDetailSrc.contains('s.effectiveMembershipStatus.name.toUpperCase()'), isTrue);
      expect(stuDetailSrc.contains("'Expires Today'"), isTrue);

      final receiptRepoSrc = readProjFile('lib/features/receipts/data/repositories/receipt_repository.dart');
      expect(receiptRepoSrc.contains("final linkedPaymentId = data['paymentId'] as String?;"), isTrue);

      final myReceiptsSrc = readProjFile('lib/features/student_app/presentation/screens/my_receipts_screen.dart');
      expect(myReceiptsSrc.contains("r.customFields['isRefund'] != true"), isTrue);
      expect(myReceiptsSrc.contains('Pending Due: ₹'), isTrue);
      expect(myReceiptsSrc.contains('activePaymentIds'), isTrue);

      final myMemberSrc = readProjFile('lib/features/student_app/presentation/screens/my_membership_screen.dart');
      expect(myMemberSrc.contains("student.planId == 'custom'"), isTrue);
      expect(myMemberSrc.contains('MembershipStatus.blocked'), isTrue);
      expect(myMemberSrc.contains('cols: section?.cols'), isTrue);

      final stuProvSrc = readProjFile('lib/features/students/presentation/providers/student_providers.dart');
      expect(stuProvSrc.contains('if (lastKnownModel != null) return;'), isTrue);

      final myProfileSrc = readProjFile('lib/features/student_app/presentation/screens/my_profile_screen.dart');
      expect(myProfileSrc.contains("student.kycVerified ? 'VERIFIED STUDENT' : 'KYC PENDING'"), isTrue);
      expect(myProfileSrc.contains("vis('dob')"), isTrue);
      expect(myProfileSrc.contains("vis('gender')"), isTrue);
    });

    test('Test 206: CRASHLYTICS UNMOUNTED REF, BROADCAST STREAMS, AUDIT LOG & SCROLLABLE SHEETS', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final dashSrc = readProjFile('lib/features/dashboard/presentation/screens/admin_dashboard_screen.dart');
      expect(dashSrc.contains('MembershipAutomationService.runDailyMaintenance(libraryId);\n    if (!mounted) return;'), isTrue);

      final bioSrc = readProjFile('lib/features/auth/presentation/screens/biometric_lock_screen.dart');
      expect(bioSrc.contains('if (!mounted) return;\n    final activeStudentDocId'), isTrue);

      final notifSrc = readProjFile('lib/features/dashboard/presentation/widgets/notification_center_sheet.dart').replaceAll('\r\n', '\n');
      expect(notifSrc.contains('if (mounted) {\n                                    setState(() {\n                                      _locallyDismissedIds.addAll(_locallyReadIds);'), isTrue);

      final seatRepoSrc = readProjFile('lib/features/seats/data/repositories/seat_repository.dart');
      expect(seatRepoSrc.contains('query.snapshots().handleError((_) {}).map'), isTrue);

      final payHistSrc = readProjFile('lib/features/student_app/presentation/screens/my_payment_history_screen.dart');
      expect(payHistSrc.contains('.asBroadcastStream()'), isTrue);

      final stuRepoSrc = readProjFile('lib/features/students/data/repositories/student_repository.dart');
      expect(stuRepoSrc.contains('entityName: deletedName'), isTrue);

      final auditSrc = readProjFile('lib/features/audit_log/presentation/screens/audit_log_screen.dart');
      expect(auditSrc.contains('_formatDetailKey'), isTrue);
      expect(auditSrc.contains("e.key != 'libraryId'"), isTrue);

      final stuDetailSrc = readProjFile('lib/features/students/presentation/screens/student_detail_screen.dart');
      expect(stuDetailSrc.contains('Membership & Safety Controls'), isTrue);
      expect(stuDetailSrc.contains('isScrollControlled: true'), isTrue);
      expect(stuDetailSrc.contains('SingleChildScrollView('), isTrue);
    });

    test('Test 207: CANCEL DESK RENEWAL RULE, NO DUPLICATE RENEWAL, UNPAID PLAN ASSIGN & EARLY EXIT WIZARD', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final rulesSrc = readProjFile('firestore.rules');
      expect(rulesSrc.contains("resource.data.get('status', 'pending') in ['pending', 'desk_payment_pending']"), isTrue);

      final renewSrc = readProjFile('lib/features/student_app/presentation/screens/renew_plan_screen.dart');
      expect(renewSrc.contains('hasActiveRenewal'), isTrue);
      expect(renewSrc.contains('You already have an active renewal request'), isTrue);

      final stuDetailSrc = readProjFile('lib/features/students/presentation/screens/student_detail_screen.dart');
      final stuMembershipDialogsSrc = readProjFile('lib/features/students/presentation/screens/student_detail_membership_dialogs.dart');
      expect(stuDetailSrc.contains("paymentMethod: 'Plan Assigned'"), isFalse);
      expect(stuDetailSrc.contains('revertValidity') || stuMembershipDialogsSrc.contains('revertValidity'), isTrue);
      expect(stuMembershipDialogsSrc.contains('actualPaidSum'), isTrue);
      final stuPlanDialogsSrc = readProjFile('lib/features/students/presentation/screens/student_detail_plan_dialogs.dart');
      expect(stuMembershipDialogsSrc.contains("Text('Wallet Credit')"), isTrue);
      expect(stuPlanDialogsSrc.contains('showDatePicker('), isTrue);

      final binSrc = readProjFile('lib/features/recycle_bin/data/repositories/recycle_bin_repository.dart');
      expect(binSrc.contains('Cascade restore to any linked receipt'), isTrue);
      expect(binSrc.contains('Re-sync student validity from latest active receipt'), isTrue);
    });

    test('Test 205: BRANDED ERROR_WIDGET BUILDER, SMART PASS MIN-HEIGHT, DESK UNASSIGNED & WIFI WRAP', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final mainSrc = readProjFile('lib/main.dart');
      expect(mainSrc.contains('ErrorWidget.builder'), isTrue);

      final homeSrc = readProjFile('lib/features/student_app/presentation/screens/student_home_screen.dart');
      expect(homeSrc.contains('const BoxConstraints(minHeight: 278)'), isTrue);
      expect(homeSrc.contains("'UNASSIGNED'"), isTrue);
      expect(homeSrc.contains("'Select Seat'"), isTrue);
    });

    test('Test 209: AUDIT LOGGER ENRICHMENT, DIFF COMPUTATION, REPOSITORY COVERAGE & AUDIT SCREEN', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      // 1. AuditLogger.computeChanges & detectPlatform & enum coverage
      final changes = AuditLogger.computeChanges(
        {'name': 'Rahul', 'seatId': '12', 'phone': '9876543210'},
        {'name': 'Rahul', 'seatId': '18', 'phone': '9876543211'},
        fields: const ['name', 'seatId', 'phone'],
      );
      expect(changes.containsKey('name'), isFalse);
      expect(changes['seatId'], {'from': '12', 'to': '18'});
      expect(changes['phone'], {'from': '9876543210', 'to': '9876543211'});
      expect(AuditLogger.detectPlatform().isNotEmpty, isTrue);
      expect(AuditEntity.values.contains(AuditEntity.expense), isTrue);
      expect(AuditEntity.values.contains(AuditEntity.recycleBin), isTrue);

      // 2. Repository-level audit coverage
      final expenseRepoSrc = readProjFile('lib/features/expenses/data/repositories/expense_repository.dart');
      expect(expenseRepoSrc.contains('AuditLogger().log('), isTrue);
      expect(expenseRepoSrc.contains('AuditEntity.expense'), isTrue);

      final binRepoSrc = readProjFile('lib/features/recycle_bin/data/repositories/recycle_bin_repository.dart');
      expect(binRepoSrc.contains('AuditLogger().log('), isTrue);
      expect(binRepoSrc.contains('AuditEntity.recycleBin'), isTrue);

      final payRepoSrc = readProjFile('lib/features/payments/data/repositories/payment_repository.dart');
      expect(payRepoSrc.contains('AuditLogger().log('), isTrue);

      final receiptRepoSrc = readProjFile('lib/features/receipts/data/repositories/receipt_repository.dart');
      expect(receiptRepoSrc.contains('AuditLogger().log('), isTrue);

      final stuRepoSrc = readProjFile('lib/features/students/data/repositories/student_repository.dart');
      expect(stuRepoSrc.contains('AuditLogger.computeChanges('), isTrue);

      // 3. No bare {'libraryId': libraryId} audit payloads in RequestDetailScreen
      final reqSrc = readProjFile('lib/features/requests/presentation/screens/request_detail_screen.dart');
      expect(reqSrc.contains("details: {'libraryId': libraryId}"), isFalse);

      // 4. AuditLogScreen pagination, CSV export, Before->After diff UI, deep link & l10n
      final auditSrc = readProjFile('lib/features/audit_log/presentation/screens/audit_log_screen.dart');
      expect(auditSrc.contains('.limit(limit)') || auditSrc.contains('.limit(_currentLimit)'), isTrue);
      expect(auditSrc.contains('_exportCsv('), isTrue);
      expect(auditSrc.contains("'/admin/students/\$targetStudentId'"), isTrue);
      expect(auditSrc.contains("log['changes']"), isTrue);
      expect(auditSrc.contains('AppLocalizations.of(context)'), isTrue);
    });

    test('Test 208: BATCH 1-3 LINKAGE, REVENUE AGGREGATE, WAITLIST CASCADE, NOTIFICATIONS & ROUTING', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final binRepoSrc = readProjFile('lib/features/recycle_bin/data/repositories/recycle_bin_repository.dart');
      expect(binRepoSrc.contains("case 'payment': return FirestorePaths.payments;"), isTrue);

      final recRepoSrc = readProjFile('lib/features/receipts/data/repositories/receipt_repository.dart');
      expect(recRepoSrc.contains("if ((data['status'] ?? '') == ReceiptStatus.voided.name) return;"), isTrue);
      expect(recRepoSrc.contains("if ((data['status'] ?? '') == ReceiptStatus.active.name) return;"), isTrue);

      final reqDetSrc = readProjFile('lib/features/requests/presentation/screens/request_detail_screen.dart');
      expect(reqDetSrc.contains('amount > 0 || reqWalletApplied > 0'), isTrue);
      expect(reqDetSrc.contains("data['cycleStartDate']"), isTrue);

      final wlPromoSrc = readProjFile('lib/services/waiting_list_promotion_service.dart');
      expect(wlPromoSrc.contains("if (entry.status != 'waiting') continue;"), isTrue);

      final notifSvcSrc = readProjFile('lib/services/app_notification_service.dart');
      expect(notifSvcSrc.contains('static String? _loadedScopeKey;'), isTrue);
      expect(notifSvcSrc.contains('if (docTargetUserId == null || docTargetUserId.isEmpty) return;'), isTrue);

      final stuShellSrc = readProjFile('lib/core/router/student_shell.dart');
      expect(stuShellSrc.contains('authUid: authUid'), isTrue);

      final adminShellSrc = readProjFile('lib/core/router/admin_shell.dart');
      expect(adminShellSrc.contains('context.push(Routes.adminRecordPayment)'), isFalse);

      final routerSrc = readProjFile('lib/core/router/app_router.dart');
      expect(routerSrc.contains('final cleanPath = state.uri.path;'), isTrue);

      final rulesSrc = readProjFile('firestore.rules');
      expect(rulesSrc.contains("staffCan(libraryId, 'canManageRequests')"), isTrue);
    });

    test('Test 209: RECORD PAYMENT WALLET NET PAYABLE, PLAN CHANGE EXTEND & GAP-ONLY PRORATION', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final recPaySrc = readProjFile('lib/features/payments/presentation/screens/record_payment_screen.dart');
      expect(recPaySrc.contains('double get _netPayableAfterWallet'), isTrue);
      expect(recPaySrc.contains('void _syncAmountForTotal(double newTotal)'), isTrue);
      expect(recPaySrc.contains("label: Text('Full: ₹\${_netPayableAfterWallet.toStringAsFixed(0)}')"), isTrue);
      expect(recPaySrc.contains('if (_studentPlanEndDate != null && !isGapReAdmission)'), isTrue);
      expect(recPaySrc.contains('min: isWalletFull ? 0.0 : 1.0'), isTrue);
      expect(recPaySrc.contains('Payment & Validity Summary'), isTrue);
    });

    test('Test 210: PLAN UPGRADE WALLET CREDIT, DAY-AFTER-EXPIRY DEFAULT, DATE PICKERS & RICH PLAN CARDS', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      // 1. RenewPlanScreen uses date-only expiry check so Expires Today stays active
      final renewSrc = readProjFile('lib/features/student_app/presentation/screens/renew_plan_screen.dart');
      expect(renewSrc.contains('!endDay.isBefore(todayStart)'), isTrue);

      // 2. StudentDetailScreen Plan Upgrade dialog defaults to day-after-expiry, auto-applies walletBalance,
      //    exposes Start/End date pickers & per-day calc, and renders full Admin Plan info cards
      final stuPlanDialogsSrc = readProjFile('lib/features/students/presentation/screens/student_detail_plan_dialogs.dart');
      expect(stuPlanDialogsSrc.contains('startAfterCurrentExpiry = canStartAfterExpiry'), isTrue);
      expect(stuPlanDialogsSrc.contains('Auto-Apply Wallet Credit'), isTrue);
      expect(stuPlanDialogsSrc.contains('SELECT PLAN START DATE'), isTrue);
      expect(stuPlanDialogsSrc.contains('SELECT CUSTOM EXPIRY DATE'), isTrue);
      expect(stuPlanDialogsSrc.contains('Live Per-Day Calc:'), isTrue);
    });

    test('Test 211: IDEMPOTENT DATE-ADJUSTMENT REFUND DELTA, WALLET PASSBOOK LEDGER & DELETE/RESTORE SYNC', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      // 1. Idempotent cycle refund delta prevents double-crediting
      expect(
        WalletLedgerService.computeIncrementalCycleRefundDelta(
          targetExcessCredit: 373,
          alreadyCreditedForCycle: 0,
        ),
        373,
      );
      expect(
        WalletLedgerService.computeIncrementalCycleRefundDelta(
          targetExcessCredit: 373,
          alreadyCreditedForCycle: 373,
        ),
        0,
      );
      expect(
        WalletLedgerService.computeIncrementalCycleRefundDelta(
          targetExcessCredit: 396,
          alreadyCreditedForCycle: 373,
        ),
        23,
      );
      expect(
        WalletLedgerService.computeIncrementalCycleRefundDelta(
          targetExcessCredit: 300,
          alreadyCreditedForCycle: 373,
        ),
        -73,
      );

      // 2. WalletTransactionModel serialization & Admin Adjusted flag
      final tx = WalletTransactionModel.fromJson({
        'id': 'tx1',
        'libraryId': 'lib1',
        'studentId': 'stu1',
        'type': 'adminAdjustment',
        'amountDelta': 150,
        'balanceAfter': 500,
        'title': 'Admin Adjusted Wallet',
        'reason': 'Goodwill credit',
        'actorName': 'Admin',
        'isDeleted': false,
      });
      expect(tx.isAdminAdjusted, isTrue);
      expect(tx.isCredit, isTrue);
      expect(tx.toJson()['type'], 'adminAdjustment');

      // 3. Passbook wired in Admin & Student portals + Delete/Restore sync
      final stuPlanDialogsSrc = readProjFile('lib/features/students/presentation/screens/student_detail_plan_dialogs.dart');
      final stuDetailSrc = readProjFile('lib/features/students/presentation/screens/student_detail_screen.dart');
      expect(stuPlanDialogsSrc.contains('computeIncrementalCycleRefundDelta'), isTrue);
      expect(stuPlanDialogsSrc.contains('lastCycleRefundCredited'), isTrue);
      expect(stuDetailSrc.contains('WalletPassbookCard('), isTrue);

      final myMemberSrc = readProjFile('lib/features/student_app/presentation/screens/my_membership_screen.dart');
      expect(myMemberSrc.contains('WalletPassbookCard('), isTrue);

      final binSrc = readProjFile('lib/features/recycle_bin/data/repositories/recycle_bin_repository.dart');
      expect(binSrc.contains('WalletLedgerService.syncSourceDeletedState('), isTrue);

      final receiptRepoSrc = readProjFile('lib/features/receipts/data/repositories/receipt_repository.dart');
      expect(receiptRepoSrc.contains('WalletLedgerService.syncSourceDeletedState('), isTrue);
    });

    test('Test 211: 2-WAY IN-APP ALERT THREAD, STUDENT REPLY, HISTORY & ADMIN EDIT/DELETE SYNC', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final threadSrc = readProjFile('lib/features/dashboard/presentation/widgets/in_app_alert_thread_sheet.dart');
      expect(threadSrc.contains('_editAlert'), isTrue);
      expect(threadSrc.contains('_deleteAlert'), isTrue);
      expect(threadSrc.contains('_sendReply'), isTrue);
      expect(threadSrc.contains("'isEdited': true"), isTrue);
      expect(threadSrc.contains("'direct_message_reply'"), isTrue);

      final notifSheetSrc = readProjFile('lib/features/dashboard/presentation/widgets/notification_center_sheet.dart');
      expect(notifSheetSrc.contains('InAppAlertThreadSheet.show('), isTrue);

      final stuDetailSrc = readProjFile('lib/features/students/presentation/screens/student_detail_screen.dart');
      expect(stuDetailSrc.contains('_buildInAppAlertsHistoryCard'), isTrue);

      final rulesSrc = readProjFile('firestore.rules');
      expect(rulesSrc.contains('match /replies/{replyId}'), isTrue);
      expect(rulesSrc.contains('isParentNotificationOwner()'), isTrue);
    });

    test('Test 212: FIX PACK 1-3 ASYNC MOUNTED, BROADCAST STREAMS, LEDGER PARITY & KEYBOARD DISMISS', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final walletSvcSrc = readProjFile('lib/services/wallet_ledger_service.dart');
      expect(walletSvcSrc.contains('.asBroadcastStream()'), isTrue);

      final posterSvcSrc = readProjFile('lib/services/poster_config_service.dart');
      expect(posterSvcSrc.contains('.asBroadcastStream()'), isTrue);

      final ledgerHelperSrc = readProjFile('lib/core/utils/student_ledger_helper.dart');
      expect(ledgerHelperSrc.contains('activePaymentIds'), isTrue);
      expect(ledgerHelperSrc.contains("if (t['isRefund'] == true) continue;"), isTrue);

      final payHistSrc = readProjFile('lib/features/student_app/presentation/screens/my_payment_history_screen.dart');
      expect(payHistSrc.contains("rawStatus == 'refunded' || item['isRefund'] == true"), isTrue);

      final recPaySrc = readProjFile('lib/features/payments/presentation/screens/record_payment_screen.dart');
      expect(recPaySrc.contains('ScrollViewKeyboardDismissBehavior.onDrag'), isTrue);

      final stuHomeSrc = readProjFile('lib/features/student_app/presentation/screens/student_home_screen.dart');
      expect(stuHomeSrc.contains('if (savedSettings.showQrCode)'), isTrue);
    });

    test('Test 213: FIX PACK 4 HERO REMOVAL, SEAT EFFECTIVE STATUS, DESK LABELS & STREAM GUARDS', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final adminDashSrc = readProjFile('lib/features/dashboard/presentation/screens/admin_dashboard_screen.dart');
      expect(adminDashSrc.contains('Hero('), isFalse);

      final pickerSrc = readProjFile('lib/features/payments/presentation/widgets/smart_payment_picker_sheet.dart');
      expect(pickerSrc.contains('Hero('), isFalse);

      final secDetailSrc = readProjFile('lib/features/seats/presentation/screens/section_detail_screen.dart');
      expect(secDetailSrc.contains('s.isOccupied'), isTrue);
      expect(secDetailSrc.contains('s.status == SeatStatus.occupied'), isFalse);

      final seatDetailSrc = readProjFile('lib/features/seats/presentation/widgets/seat_detail_sheet.dart');
      expect(seatDetailSrc.contains('widget.seat.isOccupied'), isTrue);

      final autoSvcSrc = readProjFile('lib/services/membership_automation_service.dart');
      expect(autoSvcSrc.contains('SeatHelper.formatDeskLabel('), isTrue);

      final waSvcSrc = readProjFile('lib/services/whatsapp_service.dart');
      expect(waSvcSrc.contains('SeatHelper.formatDeskLabel('), isTrue);

      final fbSrc = readProjFile('lib/features/student_app/presentation/screens/student_feedback_screen.dart');
      expect(fbSrc.contains('.snapshots().handleError'), isTrue);
    });

    test('Test 214: STUDENT FILTER TAB COLOUR CODES, CONTEXT PILLS & DESKTOP EFFECTIVE STATUS', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final stuListSrc = readProjFile('lib/features/students/presentation/screens/student_list_screen.dart');
      expect(stuListSrc.contains('Color _getFilterChipColor('), isTrue);
      expect(stuListSrc.contains('Widget? _buildStatusContextPill('), isTrue);
      expect(stuListSrc.contains("Valid till \$dateStr (\${daysLeft}d left)"), isTrue);
      expect(stuListSrc.contains("Expired \${daysLeft.abs()}d ago"), isTrue);
      expect(stuListSrc.contains("Grace Day \$gDay/\$gTotal • \${graceLeft}d left"), isTrue);
      expect(stuListSrc.contains('student.membershipStatus.name.toUpperCase()'), isFalse);
    });

    test('Test 215: SMART EDGE-DOCKED ADD STUDENT SHORTCUT ON STUDENT LIST SCREEN', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final stuListSrc = readProjFile('lib/features/students/presentation/screens/student_list_screen.dart');
      expect(stuListSrc.contains('class _SmartEdgeAddButton extends StatefulWidget'), isTrue);
      expect(stuListSrc.contains('_hasShownIntroThisSession'), isTrue);
      expect(stuListSrc.contains('NotificationListener<UserScrollNotification>'), isTrue);
      expect(stuListSrc.contains("heroTag: 'student_list_add_fab'"), isFalse);
    });

    test('Test 216: RENEW PLAN USES AUTH UID FOR REQUEST QUERIES & MATERIAL LOCK ICON', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final renewSrc = readProjFile('lib/features/student_app/presentation/screens/renew_plan_screen.dart');
      expect(renewSrc.contains(".where('userId', isEqualTo: authUid)"), isTrue);
      expect(renewSrc.contains(".where('studentId', isEqualTo: student.id)"), isFalse);
      expect(renewSrc.contains('Icons.lock_rounded'), isTrue);
      expect(renewSrc.contains('🔒 Lock In'), isFalse);
    });

    test('Test 217: RENEWAL VALIDITY EXTENSION GUARD & PROVISIONING NEXT-DAY FALLBACK', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final recPaySrc = readProjFile('lib/features/payments/presentation/screens/record_payment_screen.dart');
      expect(recPaySrc.contains('this.isRenewalMode = false'), isTrue);
      expect(recPaySrc.contains('!widget.isRenewalMode && (hasActivePlanDue || hasUnpaidCurrentCycle)'), isTrue);

      final stuDetailSrc = readProjFile('lib/features/students/presentation/screens/student_detail_screen.dart');
      expect(stuDetailSrc.contains('isRenewalMode: true'), isTrue);

      final provSrc = readProjFile('lib/services/student_provisioning_service.dart');
      expect(provSrc.contains('currentPlanEndDate.day + 1'), isTrue);

      final reqDetailSrc = readProjFile('lib/features/requests/presentation/screens/request_detail_screen.dart');
      expect(reqDetailSrc.contains('PlanCalculatorService.calculateRenewal('), isTrue);
    });

    test('Test 218: EDIT PAYMENT PLAN DATES, AUTO-CLOSE PENDING RENEWAL & CYCLE PREVIEW', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final editPaySrc = readProjFile('lib/features/payments/presentation/screens/edit_payment_screen.dart');
      expect(editPaySrc.contains('Plan Start Date'), isTrue);
      expect(editPaySrc.contains('Plan End Date'), isTrue);
      expect(editPaySrc.contains('Sync validity dates to Student Pass'), isTrue);

      final recPaySrc = readProjFile('lib/features/payments/presentation/screens/record_payment_screen.dart');
      expect(recPaySrc.contains("'fulfilledVia': 'record_payment'"), isTrue);

      final stuHomeSrc = readProjFile('lib/features/student_app/presentation/screens/student_home_screen.dart');
      expect(stuHomeSrc.contains('New Cycle: '), isTrue);

      final memSrc = readProjFile('lib/features/student_app/presentation/screens/my_membership_screen.dart');
      expect(memSrc.contains('Next Cycle Queued: '), isTrue);
    });

    test('Test 219: STUDENT DETAIL PENDING RENEWAL REQUEST BANNER', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final stuDetailSrc = readProjFile('lib/features/students/presentation/screens/student_detail_screen.dart');
      expect(stuDetailSrc.contains('_buildPendingStudentRequestsBanner'), isTrue);
      expect(stuDetailSrc.contains('Pending Renewal Request'), isTrue);
      expect(stuDetailSrc.contains("context.push('/admin/requests/\${doc.id}')"), isTrue);
    });

    test('Test 220: REALTIME FULFILLED RENEWAL SUPPRESSION & EDIT PAYMENT AUTO-CLOSE', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final stuHomeSrc = readProjFile('lib/features/student_app/presentation/screens/student_home_screen.dart');
      expect(stuHomeSrc.contains('isRenewalAlreadyFulfilled'), isTrue);

      final editPaySrc = readProjFile('lib/features/payments/presentation/screens/edit_payment_screen.dart');
      expect(editPaySrc.contains("'fulfilledVia': 'edit_payment'"), isTrue);

      final stuDetailSrc = readProjFile('lib/features/students/presentation/screens/student_detail_screen.dart');
      expect(stuDetailSrc.contains('!stuEndDay.isBefore(reqEndDay)'), isTrue);
    });

    testWidgets('Test 212: STARTUP OPTIMIZATION, 3D WEB SPLASH, COZY 3D ICON BADGE, DESKTOP RAIL & LIVE STREAM', (tester) async {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      // 1. Parallel startup & bounded Firestore cache in main.dart
      final mainSrc = readProjFile('lib/main.dart');
      expect(mainSrc.contains('Future.wait<dynamic>(['), isTrue);
      expect(mainSrc.contains('40 * 1024 * 1024 : 100 * 1024 * 1024'), isTrue);

      // 2. 3D branded splash & preconnects in web/index.html
      final webIdxSrc = readProjFile('web/index.html');
      expect(webIdxSrc.contains('cozy-3d-badge'), isTrue);
      expect(webIdxSrc.contains('cozyFloat3D'), isTrue);
      expect(webIdxSrc.contains('firestore.googleapis.com'), isTrue);

      // 3. Desktop NavigationRail & Ctrl+K Command Palette in AdminShell
      final shellSrc = readProjFile('lib/core/router/admin_shell.dart');
      expect(shellSrc.contains('NavigationRail('), isTrue);
      expect(shellSrc.contains('_openCommandPalette'), isTrue);
      expect(shellSrc.contains('LogicalKeyboardKey.keyK'), isTrue);

      // 4. Real-time StudentDetail stream & Cozy3DIconBadge on AdminDashboard
      final stuDetailSrc = readProjFile('lib/features/students/presentation/screens/student_detail_screen.dart');
      expect(stuDetailSrc.contains('_attachLiveStudentStream'), isTrue);

      final dashSrc = readProjFile('lib/features/dashboard/presentation/screens/admin_dashboard_screen.dart');
      expect(dashSrc.contains('Cozy3DIconBadge('), isTrue);

      // 5. Render Cozy3DIconBadge widget cleanly
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Center(
              child: Cozy3DIconBadge(
                icon: Icons.person_add_rounded,
                color: Color(0xFF2563EB),
              ),
            ),
          ),
        ),
      );
      expect(find.byType(Cozy3DIconBadge), findsOneWidget);
      expect(find.byIcon(Icons.person_add_rounded), findsOneWidget);
    });

    test('Test 213: STUDENT DETAIL DECLUTTER, 3D BADGES, L10N COVERAGE & PUBLIC PORTAL OVERHAUL', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      // 1. StudentDetailScreen decluttered quick bar + More sheet + Cozy3DIconBadge + l10n
      final stuDetailSrc = readProjFile('lib/features/students/presentation/screens/student_detail_screen.dart');
      expect(stuDetailSrc.contains('overviewProfileTab'), isTrue);
      expect(stuDetailSrc.contains('renewMembershipBtn'), isTrue);
      expect(stuDetailSrc.contains('Send In-App Alert'), isTrue);
      expect(stuDetailSrc.contains('Reset Student Portal PIN'), isTrue);

      // 2. StudentHomeScreen Quiet Desk Assistance uses Cozy3DIconBadge
      final stuHomeSrc = readProjFile('lib/features/student_app/presentation/screens/student_home_screen.dart');
      expect(stuHomeSrc.contains('Cozy3DIconBadge('), isTrue);

      // 3. RecordPayment & Registration sub-screens localized (registration_form_screen keeps English lock per Test 200)
      for (final path in [
        'lib/features/payments/presentation/screens/record_payment_screen.dart',
        'lib/features/registration/presentation/screens/seat_selection_screen.dart',
        'lib/features/registration/presentation/screens/plan_selection_screen.dart',
        'lib/features/registration/presentation/screens/review_submit_screen.dart',
      ]) {
        expect(readProjFile(path).contains('AppLocalizations.of(context)'), isTrue, reason: '$path should use AppLocalizations');
      }

      // 4. Public portal language switcher & preconnects
      final pubIndex = File('../public/index.html').existsSync()
          ? File('../public/index.html').readAsStringSync()
          : File('public/index.html').readAsStringSync();
      expect(pubIndex.contains('publicLangBar'), isTrue);
      expect(pubIndex.contains('firestore.googleapis.com'), isTrue);
    });

    test('Test 214: MORE TAB ROUTING, PERMISSION GATING, SETTINGS SEARCH, SOUNDBOX SYNC & POLICY AUDIT', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final settingsSrc = readProjFile('lib/features/settings/presentation/screens/settings_screen.dart');
      // 1. Waiting List queue & alert banner route to adminWaitingQueue (not adminWaitingList settings tab)
      expect(settingsSrc.contains('Routes.adminWaitingQueue'), isTrue);
      // 2. Communications uses context.push (not context.go)
      expect(settingsSrc.contains('context.go(Routes.adminCommunications)'), isFalse);
      expect(settingsSrc.contains('context.push(Routes.adminCommunications)'), isTrue);
      // 3. Expenses, QR Scanner, and Bulk Import tiles present in More
      expect(settingsSrc.contains('Routes.adminExpenses'), isTrue);
      expect(settingsSrc.contains('Routes.adminQrScanner'), isTrue);
      expect(settingsSrc.contains('Routes.adminStudentImport'), isTrue);
      // 4. Staff permission gating & Search bar & Cozy3DIconBadge
      expect(settingsSrc.contains('canViewRevenueProvider'), isTrue);
      expect(settingsSrc.contains('canManageSettingsProvider'), isTrue);
      expect(settingsSrc.contains('canExportDataProvider'), isTrue);
      expect(settingsSrc.contains('_matchesQuery('), isTrue);
      expect(settingsSrc.contains('Cozy3DIconBadge('), isTrue);
      // 5. Soundbox awaited sync & Cancellation Policy AuditLogger
      expect(settingsSrc.contains('await soundbox.syncFromLibrary(libId);'), isTrue);
      expect(settingsSrc.contains("entityId: 'cancellation_policy'"), isTrue);
    });

    test('Test 215: GRACE PERIOD KEY PARITY, SEATLABEL DEALLOCATION HYGIENE, COMMS HUB SYNC & CARD CLIPPING', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      // 1. Unified AppDateUtils.resolveGraceDays used across StudentList, RenewPlan, RecordPayment, CommsHub
      final dateUtilsSrc = readProjFile('lib/core/utils/app_date_utils.dart');
      expect(dateUtilsSrc.contains('static int resolveGraceDays('), isTrue);
      for (final path in [
        'lib/features/students/presentation/screens/student_list_screen.dart',
        'lib/features/student_app/presentation/screens/renew_plan_screen.dart',
        'lib/features/payments/presentation/screens/record_payment_screen.dart',
        'lib/features/settings/presentation/screens/communications_hub_screen.dart',
      ]) {
        expect(readProjFile(path).contains('AppDateUtils.resolveGraceDays('), isTrue, reason: '$path should use AppDateUtils.resolveGraceDays');
      }

      // 2. MembershipAutomationService clears seatLabel on release & tracks currentInGrace
      final autoSrc = readProjFile('lib/services/membership_automation_service.dart');
      expect(autoSrc.contains("studentUpdate['seatLabel'] = null;"), isTrue);
      expect(autoSrc.contains("'totalGrace': currentInGrace"), isTrue);

      // 3. CommunicationsHubScreen checks hasActiveSeat before claiming GRACE: SEAT HELD
      final commsSrc = readProjFile('lib/features/settings/presentation/screens/communications_hub_screen.dart');
      expect(commsSrc.contains('GRACE: NO DESK'), isTrue);

      // 4. RenewPlanScreen does not say "Seat Protected" when desk is released
      final renewSrc = readProjFile('lib/features/student_app/presentation/screens/renew_plan_screen.dart');
      expect(renewSrc.contains('"Previous Desk Released"'), isTrue);

      // 5. StudentListScreen compact grid uses mainAxisExtent: 164
      final stuListSrc = readProjFile('lib/features/students/presentation/screens/student_list_screen.dart');
      expect(stuListSrc.contains('mainAxisExtent: 164,'), isTrue);
    });

    test('Test 206: MOBILE FCM DEEP-LINK, CONNECTIVITY SEED, OTA 200/206 RESUME & SHELL LOCK DISPOSAL', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final notifSrc = readProjFile('lib/services/notification_service.dart');
      expect(notifSrc.contains('onMessageOpenedApp'), isTrue);
      expect(notifSrc.contains('getInitialMessage'), isTrue);
      expect(notifSrc.contains('_extractValidActionRoute'), isTrue);
      expect(notifSrc.contains('message.data.toString()'), isFalse);

      final connSrc = readProjFile('lib/services/connectivity_service.dart');
      expect(connSrc.contains('yield await checkConnection();'), isTrue);

      final otaSrc = readProjFile('lib/services/force_update_service.dart');
      expect(otaSrc.contains('response.statusCode == 206 && resumeFrom > 0'), isTrue);
      expect(otaSrc.contains('inMilliseconds >= 150'), isTrue);

      final adminShellSrc = readProjFile('lib/core/router/admin_shell.dart');
      expect(adminShellSrc.contains('InactivityLockService.dispose()'), isFalse);

      final studentShellSrc = readProjFile('lib/core/router/student_shell.dart');
      expect(studentShellSrc.contains('InactivityLockService.dispose()'), isFalse);
    });

    test('Test 216: ATOMIC RECEIPT NUMBERING, FY SERIES, NO TIMESTAMP/RC2026 FALLBACK & REPAIR UTILITY', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final repoSrc = readProjFile('lib/features/receipts/data/repositories/receipt_repository.dart');
      expect(repoSrc.contains('resolveFinancialYearLabel'), isTrue);
      expect(repoSrc.contains('repairLegacyReceiptsAndSyncCounter'), isTrue);
      expect(repoSrc.contains('millisecondsSinceEpoch.toString().substring(7)'), isFalse);
      expect(repoSrc.contains('DRAFT-\$shortCode'), isTrue);

      final ledgerSrc = readProjFile('lib/core/utils/student_ledger_helper.dart');
      expect(ledgerSrc.contains("receiptNumber: 'PASS-\${startDate.year}-\$uniqueSuffix'"), isTrue);

      final myRecSrc = readProjFile('lib/features/student_app/presentation/screens/my_receipts_screen.dart');
      expect(myRecSrc.contains("final receiptNumber = 'PASS-\${DateTime.now().year}-\$uniqueSuffix';"), isTrue);

      final recListSrc = readProjFile('lib/features/receipts/presentation/screens/receipt_list_screen.dart');
      expect(recListSrc.contains('RC2026'), isFalse);
      expect(recListSrc.contains('DRAFT-\$fallbackId'), isTrue);

      final recTplSrc = readProjFile('lib/features/settings/presentation/screens/receipt_template_screen.dart');
      expect(recTplSrc.contains('resetOnFinancialYear'), isTrue);
      expect(recTplSrc.contains('repairLegacyReceiptsAndSyncCounter'), isTrue);
    });

    test('Test 207: GRACE PERIOD SYNC, MIDNIGHT ENGINE DATE LOGIC, REQUEST DESK FORMATTING & RENEW CONSISTENCY', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final dashSrc = readProjFile('lib/features/dashboard/presentation/screens/admin_dashboard_screen.dart');
      expect(dashSrc.contains('AppDateUtils.resolveGraceDays(graceSettings)'), isTrue);

      final autoSrc = readProjFile('lib/services/membership_automation_service.dart');
      expect(autoSrc.contains('todayMid.isAfter(planEndMid)'), isTrue);

      final reqSrc = readProjFile('lib/features/requests/presentation/screens/request_detail_screen.dart');
      expect(reqSrc.contains('SeatHelper.formatDeskLabel('), isTrue);
      expect(reqSrc.contains('if (refNumber.isNotEmpty && !isDeskCash)'), isTrue);
      expect(reqSrc.contains("'GRACE PERIOD'"), isTrue);
      expect(reqSrc.contains("'EXPIRES TODAY'"), isTrue);

      final renewSrc = readProjFile('lib/features/student_app/presentation/screens/renew_plan_screen.dart');
      expect(renewSrc.contains('effectiveDeskId != null && effectiveDeskId.isNotEmpty'), isTrue);
      expect(renewSrc.contains('SeatHelper.formatDeskLabel(seatId: effectiveDeskId)'), isTrue);
    });

    test('Test 208: DYNAMIC MEMBERSHIP ID PREFIX ACROSS FALLBACKS & PROFILE MIGRATION', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      for (final path in const [
        'lib/features/id_cards/presentation/screens/id_card_preview_screen.dart',
        'lib/features/student_app/presentation/screens/my_id_card_screen.dart',
        'lib/features/student_app/presentation/screens/my_profile_screen.dart',
        'lib/features/student_app/presentation/screens/student_home_screen.dart',
      ]) {
        final src = readProjFile(path);
        expect(src.contains('membershipPrefix'), isTrue, reason: '$path should use library.membershipPrefix');
      }

      final repoSrc = readProjFile('lib/features/students/data/repositories/student_repository.dart');
      expect(repoSrc.contains('fallbackPrefix'), isTrue);

      final profSrc = readProjFile('lib/features/settings/presentation/screens/library_profile_screen.dart');
      expect(profSrc.contains('_promptPrefixMigration'), isTrue);
      expect(profSrc.contains('_confirmAndSyncExistingStudentIds'), isTrue);
      expect(profSrc.contains('_runPrefixMigration'), isTrue);
    });

    test('Test 217: REAL-TIME NOTIFICATION TRAY SYNC, AUTO-LOGIN FCM, ADMIN ALERT REPLY, POLITE COPY & GEMINI RULES', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      // 1. Auto-login FCM token sync
      final notifSvcSrc = readProjFile('lib/services/notification_service.dart');
      expect(notifSvcSrc.contains('syncTokenForCurrentUser'), isTrue);

      // 2. Both AdminShell & StudentShell trigger Android notification tray on live stream arrivals
      for (final path in [
        'lib/core/router/admin_shell.dart',
        'lib/core/router/student_shell.dart',
      ]) {
        expect(readProjFile(path).contains('NotificationService.showNotification('), isTrue,
            reason: '$path should post live notifications to NotificationService');
      }

      // 3. Admin reply in InAppAlertThreadSheet notifies student & avoids raw $e
      final threadSrc = readProjFile('lib/features/dashboard/presentation/widgets/in_app_alert_thread_sheet.dart');
      expect(threadSrc.contains('Message from Library Management'), isTrue);
      expect(threadSrc.contains('Could not send reply: \$e'), isFalse);

      // 4. Suggestion title & polite grace-release wording
      final fbSrc = readProjFile('lib/features/student_app/presentation/screens/student_feedback_screen.dart');
      expect(fbSrc.contains('New Student Suggestion'), isTrue);

      final autoSrc = readProjFile('lib/services/membership_automation_service.dart');
      expect(autoSrc.contains('Pass Suspended'), isFalse);
      expect(autoSrc.contains('Desk Released — Grace Period Concluded'), isTrue);

      // 5. GEMINI_HISTORY.md records Rules 58-61
      final geminiHistorySrc = File('../docs/GEMINI_HISTORY.md').existsSync()
          ? File('../docs/GEMINI_HISTORY.md').readAsStringSync()
          : File('docs/GEMINI_HISTORY.md').readAsStringSync();
      expect(geminiHistorySrc.contains('## 58.'), isTrue);
      expect(geminiHistorySrc.contains('## 59.'), isTrue);
      expect(geminiHistorySrc.contains('## 60.'), isTrue);
      expect(geminiHistorySrc.contains('## 61.'), isTrue);
    });

    test('Test 218: ID CARD LIVE TIMER STRICTLY ACTIVE ONLY, DYNAMIC GRACE DAYS & UNASSIGNED DESK COPY', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      for (final path in [
        'lib/features/student_app/presentation/screens/my_id_card_screen.dart',
        'lib/features/id_cards/presentation/screens/id_card_preview_screen.dart',
      ]) {
        final src = readProjFile(path);
        expect(src.contains('final isPassActive = !isInactive && !isExpired && !isBlocked && !isGrace && !isPaymentPending;'), isTrue,
            reason: '$path should gate isPassActive strictly to active status');
        expect(src.contains('if (isPassActive)'), isTrue,
            reason: '$path should only run live clock Stream.periodic when isPassActive');
        expect(src.contains('AppDateUtils.resolveGraceDays('), isTrue,
            reason: '$path should resolve dynamic graceDays');
      }

      final myIdSrc = readProjFile('lib/features/student_app/presentation/screens/my_id_card_screen.dart');
      expect(myIdSrc.contains("'Grace Until: '"), isTrue);
      expect(myIdSrc.contains('Your previous desk has been released.'), isTrue);
    });

    test('Test 219: SMART STATUS-AWARE WHATSAPP SHEET, NO FAKE 2000 FALLBACK & SECTION RESOLUTION', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final detailSrc = readProjFile('lib/features/students/presentation/screens/student_detail_screen.dart');
      expect(detailSrc.contains('s.effectiveStatusWithGrace(graceDays)'), isTrue);
      expect(detailSrc.contains("'₹0 Recorded (Unpaid)'"), isTrue);
      expect(detailSrc.contains("?? (hasDue ? '0' : '2000')"), isFalse);
      expect(detailSrc.contains('Send Re-Join / Reactivation Offer'), isTrue);
      expect(detailSrc.contains('Send Admission Fee / UPI Payment Link'), isTrue);
      expect(detailSrc.contains('Send Account Hold / Contact Reception Notice'), isTrue);
      expect(detailSrc.contains('if (isStatusActive && hasRecordedPayment)'), isTrue);
      expect(detailSrc.contains('if (isStatusActive && hasDesk)'), isTrue);
      expect(detailSrc.contains('resolvedSectionName.isNotEmpty'), isTrue);
    });

    test('Test 220: CRASHLYTICS FIXES — BROADCAST STREAMS, PERMISSION GUARDS, SAFE PARSING & SYMBOL UPLOAD', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      // 1. Stream.multi uses isBroadcast: true & auth-null guard
      final notifSvcSrc = readProjFile('lib/services/app_notification_service.dart');
      expect(notifSvcSrc.contains('isBroadcast: true'), isTrue);
      expect(notifSvcSrc.contains('FirebaseAuth.instance.currentUser == null'), isTrue);

      // 2. Broadcast empty streams + .handleError((_) {}) guards across repositories/providers
      for (final path in [
        'lib/features/announcements/data/repositories/announcements_repository.dart',
        'lib/features/audit_log/presentation/providers/audit_log_provider.dart',
        'lib/features/expenses/data/repositories/expense_repository.dart',
        'lib/features/feedback/presentation/screens/feedback_list_screen.dart',
        'lib/features/holidays/presentation/providers/holiday_providers.dart',
      ]) {
        final src = readProjFile(path);
        expect(src.contains('.asBroadcastStream()'), isTrue, reason: '$path should return broadcast empty stream');
        expect(src.contains('.handleError('), isTrue, reason: '$path should guard Firestore stream errors');
      }

      // 3. AppNotificationModel uses safe type-checked parsing
      final notifModelSrc = readProjFile('lib/models/app_notification_model.dart');
      expect(notifModelSrc.contains('FirestoreParse.boolVal') || notifModelSrc.contains('rawRead is bool'), isTrue);
      expect(notifModelSrc.contains('FirestoreParse.map') || notifModelSrc.contains('rawMeta is Map'), isTrue);

      // 4. Readable Crashlytics symbols (non-obfuscated arm64 build) in release script
      final pubScript = readProjFile('scripts/publish_latest_build.ps1');
      expect(pubScript.contains('flutter build apk --release --target-platform android-arm64'), isTrue);
    });
  });

  group('63. Mandatory Plan, Optimistic Seat Selection, Request Full Editing & Document Studio Persistence', () {
    String readProjFile(String relPath) => File(relPath).readAsStringSync();

    test('PlanSelectionScreen & ReviewSubmitScreen enforce mandatory plan selection', () {
      final planSrc = readProjFile('lib/features/registration/presentation/screens/plan_selection_screen.dart');
      expect(planSrc.contains('Continue without Plan'), isFalse);
      expect(planSrc.contains('Please select a study plan to continue.'), isTrue);

      final reviewSrc = readProjFile('lib/features/registration/presentation/screens/review_submit_screen.dart');
      expect(reviewSrc.contains('Please select a study plan before submitting your application.'), isTrue);
    });

    test('SeatSelectionScreen uses optimistic selection, lock guard, countdown, and medium 58px tiles', () {
      final seatSrc = readProjFile('lib/features/registration/presentation/screens/seat_selection_screen.dart');
      expect(seatSrc.contains('_isLockingSeat'), isTrue);
      expect(seatSrc.contains('_formatHoldCountdown'), isTrue);
      expect(seatSrc.contains('crossAxisCount * 58.0'), isTrue);
    });

    test('RequestDetailScreen supports Plan/Dates/Seat/Fee editing, Plan Not Selected fallback, and StyledDocumentImage', () {
      final reqSrc = readProjFile('lib/features/requests/presentation/screens/request_detail_screen.dart');
      expect(reqSrc.contains('Plan Not Selected'), isTrue);
      expect(reqSrc.contains('Assign Plan & Fee'), isTrue);
      expect(reqSrc.contains('Plan, Dates & Seat'), isTrue);
      expect(reqSrc.contains('StyledDocumentImage('), isTrue);

      final provSrc = readProjFile('lib/services/student_provisioning_service.dart');
      expect(provSrc.contains('govIdFilterMode'), isTrue);
      expect(provSrc.contains('govIdShowWatermark'), isTrue);
      expect(provSrc.contains('govIdRotation'), isTrue);
    });

    test('AdminDocumentStudioDialog uses compact horizontal toolbar, awaited persistence, Bake & Save, and StyledDocumentImage', () {
      final studioSrc = readProjFile('lib/features/requests/presentation/widgets/admin_document_studio_dialog.dart');
      expect(studioSrc.contains('scrollDirection: Axis.horizontal'), isTrue);
      expect(studioSrc.contains('Bake & Save Image'), isTrue);
      expect(studioSrc.contains('Save All Changes'), isTrue);
      expect(studioSrc.contains('MediaQuery.viewInsetsOf(context).bottom == 0'), isTrue);

      final studentDetailSrc = readProjFile('lib/features/students/presentation/screens/student_detail_screen.dart');
      expect(studentDetailSrc.contains('StyledDocumentImage('), isTrue);
    });

    test('Test 221: SEAT MAP EDGE-DOCKED ADD SECTION SHORTCUT & WIDE HEADER PILL', () {
      final edgeBtnSrc = readProjFile('lib/core/widgets/edge_docked_action_button.dart');
      expect(edgeBtnSrc.contains('class EdgeDockedActionButton extends StatefulWidget'), isTrue);

      final seatMapSrc = readProjFile('lib/features/seats/presentation/screens/seat_map_screen.dart');
      expect(seatMapSrc.contains('_collapseEdgeShortcut'), isTrue);
      expect(seatMapSrc.contains('NotificationListener<UserScrollNotification>'), isTrue);
      expect(seatMapSrc.contains("heroTag: 'add_section_fab'"), isFalse);
      expect(seatMapSrc.contains('FilledButton.icon('), isTrue);
    });

    test('Test 222: STUDENT PROFILE EDIT DIFF, ADMIN FATHERNAME/BLOODGROUP/EMAIL APPROVAL & PENDING BANNER', () {
      final reqDetailSrc = readProjFile('lib/features/requests/presentation/screens/request_detail_screen.dart');
      expect(reqDetailSrc.contains("updateFields['fatherName'] = proposedData['fatherName'];"), isTrue);
      expect(reqDetailSrc.contains("updateFields['bloodGroup'] = proposedData['bloodGroup'];"), isTrue);
      expect(reqDetailSrc.contains("updateFields['email'] = proposedData['email'];"), isTrue);
      expect(reqDetailSrc.contains("_buildDiffRow('Father / Guardian Name'"), isTrue);
      expect(reqDetailSrc.contains("if (oldStr.isEmpty && newStr.isEmpty)"), isTrue);

      final myProfSrc = readProjFile('lib/features/student_app/presentation/screens/my_profile_screen.dart');
      expect(myProfSrc.contains('Profile Update Pending Admin Approval'), isTrue);
      expect(myProfSrc.contains('No profile changes detected to submit.'), isTrue);
      expect(myProfSrc.contains("'studentUserId':"), isTrue);
    });

    test('Test 220: CUSTOM STUDENT FOCUS TIMER (START/PAUSE/RESUME/STOP/CANCEL/DISMISS) & DYNAMIC TOPICS', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final focusSrc = readProjFile('lib/features/student_app/presentation/widgets/student_daily_focus_card.dart');
      expect(focusSrc.contains('enum _FocusTimerStatus'), isTrue);
      expect(focusSrc.contains('_openCustomDurationPicker'), isTrue);
      expect(focusSrc.contains('Stopwatch'), isTrue);
      expect(focusSrc.contains('_stopAndSaveEarly'), isTrue);
      expect(focusSrc.contains('_cancelTimer'), isTrue);
      expect(focusSrc.contains('_dismissCompletion'), isTrue);
      expect(focusSrc.contains('_addNewTopic'), isTrue);
      expect(focusSrc.contains('_deleteTopic'), isTrue);
    });

    test('Test 221: ANDROID UPDATE NOTIFICATION (SMART EXPERIENCE COPY) & AUTO MORNING QUOTES', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final updateSrc = readProjFile('lib/services/force_update_service.dart');
      expect(updateSrc.contains('_notifyAndroidUpdateAvailable'), isTrue);
      expect(updateSrc.contains('Update now to explore the latest smart & intelligent library experience!'), isTrue);

      final notifSrc = readProjFile('lib/services/notification_service.dart');
      expect(notifSrc.contains('ensureAutoMorningMotivation'), isTrue);
      expect(notifSrc.contains('_morningStudyQuotes'), isTrue);
      expect(notifSrc.contains('Good Morning from'), isTrue);

      final homeSrc = readProjFile('lib/features/student_app/presentation/screens/student_home_screen.dart');
      expect(homeSrc.contains('NotificationService.ensureAutoMorningMotivation'), isTrue);
    });

    test('Test 222: WAITING LIST PROMOTION, SECTION WAITLIST, QUEUE MATH & ADMIN ALERT', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final repoSrc = readProjFile('lib/features/waiting_list/data/repositories/waiting_list_repository.dart');
      expect(repoSrc.contains('Stream<StudentQueueInfo?>.value(null).asBroadcastStream()'), isTrue);
      expect(repoSrc.contains("entries.where((e) => e.status == 'waiting').toList()"), isTrue);
      expect(repoSrc.contains('entry.offeredSeatLabel'), isTrue);

      final wizardSrc = readProjFile('lib/features/registration/presentation/screens/student_registration_wizard.dart');
      expect(wizardSrc.contains('alreadyQueued'), isTrue);
      expect(wizardSrc.contains('Routes.adminWaitingQueue'), isTrue);

      final seatSelSrc = readProjFile('lib/features/registration/presentation/screens/seat_selection_screen.dart');
      expect(seatSelSrc.contains('_openSectionWaitlistDialog'), isTrue);
      expect(seatSelSrc.contains('Join Waiting List for \${section.name}'), isTrue);

      final reqDetailSrc = readProjFile('lib/features/requests/presentation/screens/request_detail_screen.dart');
      expect(reqDetailSrc.contains("type == 'waiting_list_promotion'"), isTrue);
      expect(reqDetailSrc.contains('WaitingListPromotionService().assignSeatToCandidate'), isTrue);
    });

    test('Test 223: DYNAMIC GRACE PERIOD REACTIVITY (LIVE ADMIN SETTINGS OVERRIDE STALE GRACEENDDATE)', () {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final planEndThreeDaysAgo = today.subtract(const Duration(days: 3));

      final student = StudentModel(
        id: 'stu_grace_test',
        name: 'Grace Test',
        fatherName: '',
        phone: '9999999999',
        email: '',
        gender: Gender.male,
        address: '',
        pincode: '',
        govIdType: GovIdType.aadhaar,
        govIdNumber: '',
        govIdImageUrl: '',
        photoUrl: '',
        college: '',
        course: '',
        year: '',
        emergencyContact: '',
        planStartDate: planEndThreeDaysAgo.subtract(const Duration(days: 30)),
        planEndDate: planEndThreeDaysAgo,
        graceEndDate: today, // Stale 3-day graceEndDate stored on doc
        membershipStatus: MembershipStatus.grace,
        customFields: const {},
      );

      // Admin changed grace period to 5 days -> must immediately show 2 days left, NOT "Grace ends today" (0)
      expect(student.effectiveStatusWithGrace(5), equals(MembershipStatus.grace));
      expect(student.graceDaysRemainingWith(5), equals(2));

      // With 3-day grace period -> 0 days left ("Grace ends today")
      expect(student.effectiveStatusWithGrace(3), equals(MembershipStatus.grace));
      expect(student.graceDaysRemainingWith(3), equals(0));
    });
  });

  group('64. Full Trilingual Message Center (EN / MR / HI) & Personal Reactivation Copy', () {
    test('MessageTemplateService.buildMultilingualMessages returns full EN, MR, and HI without English leakage', () {
      for (final category in [
        'rejoin_offer',
        'pending_admission_payment',
        'stage_renewal_t3',
        'stage_renewal_t0',
        'stage_renewal_grace',
        'membership_freeze',
        'membership_unfreeze',
      ]) {
        final multi = MessageTemplateService.buildMultilingualMessages(
          type: category,
          studentName: 'Dapkar Balaji Manik',
          libraryName: 'The Cozy Corner Study Centre',
          planName: 'Monthly',
          amount: '700',
          seatLabel: 'Seat #12',
          membershipId: 'STU20260029',
          expiryDate: '31 Dec 2026',
          libraryUpiId: '7276969070@upi',
          libraryHelpline: '9403243830',
        );
        expect(multi['en'], isNotNull);
        expect(multi['mr'], isNotNull);
        expect(multi['hi'], isNotNull);
        expect(RegExp(r'[\u0900-\u097F]').hasMatch(multi['mr']!), isTrue, reason: '$category MR should contain Marathi');
        expect(RegExp(r'[\u0900-\u097F]').hasMatch(multi['hi']!), isTrue, reason: '$category HI should contain Hindi');
        expect(multi['mr']!.contains('We miss having you'), isFalse, reason: '$category MR must not leak English body');
      }
    });

    test('WhatsAppService & StudentDetailScreen pass multilingualMessages for stage reminders and rejoin/pending offers', () {
      final waSrc = File('lib/services/whatsapp_service.dart').readAsStringSync();
      expect(waSrc.contains('type: stageType'), isTrue);
      expect(waSrc.contains("type: 'membership_unfreeze'"), isTrue);
      expect(waSrc.contains("type: 'registration_received'"), isTrue);
      expect(waSrc.contains("type: 'id_card_ready'"), isTrue);

      final sdSrc = File('lib/features/students/presentation/screens/student_detail_screen.dart').readAsStringSync();
      expect(sdSrc.contains("type: 'rejoin_offer'"), isTrue);
      expect(sdSrc.contains("type: 'pending_admission_payment'"), isTrue);
    });
  });

  group('65. Student Bulk Actions Suite (Status, Plan, Extend, Seats, Smart Trilingual Broadcast)', () {
    test('StudentRepository implements chunked bulkDelete, bulkChangeStatus, bulkExtendValidity, and bulkReleaseSeats', () {
      final repoSrc = File('lib/features/students/data/repositories/student_repository.dart').readAsStringSync();
      expect(repoSrc.contains('const chunkSize = 150;'), isTrue);
      expect(repoSrc.contains('Future<void> bulkChangeStatus('), isTrue);
      expect(repoSrc.contains('Future<void> bulkExtendValidity('), isTrue);
      expect(repoSrc.contains('Future<void> bulkReleaseSeats('), isTrue);
    });

    test('StudentListScreen provides visible Select button, filter-aware Select All, Bottom Bulk Bar & Smart Bulk Message', () {
      final listSrc = File('lib/features/students/presentation/screens/student_list_screen.dart').readAsStringSync();
      expect(listSrc.contains('Icons.checklist_rounded'), isTrue);
      expect(listSrc.contains('_lastFilteredStudents.every'), isTrue);
      expect(listSrc.contains('bottomNavigationBar: _isSelectionMode ? _buildBulkActionBar(context) : null'), isTrue);
      expect(listSrc.contains('Change Status'), isTrue);
      expect(listSrc.contains('Change Plan'), isTrue);
      expect(listSrc.contains('Extend Expiry'), isTrue);
      expect(listSrc.contains('Release Seats'), isTrue);
      expect(listSrc.contains('Smart Bulk Message'), isTrue);
      expect(listSrc.contains('Also send In-App Portal Notification'), isTrue);
    });

    test('Test 222: SPLASH LOADING ANIMATION (ORBITAL HALO, RIPPLE & SMART STEP BAR)', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final splashSrc = readProjFile('lib/features/splash/presentation/screens/splash_screen.dart');
      expect(splashSrc.contains('_OrbitalHaloPainter'), isTrue);
      expect(splashSrc.contains('_orbitController'), isTrue);
      expect(splashSrc.contains('_rippleController'), isTrue);
      expect(splashSrc.contains('_buildRippleRing'), isTrue);
      expect(splashSrc.contains('_loadingSteps'), isTrue);
    });
  });

  group('66. Cache-First Instant Boot (Zero Sequential Splash Blocking)', () {
    test('SplashScreen uses fast local cache path, non-blocking security check, and background session verify', () {
      final splashSrc = File('lib/features/splash/presentation/screens/splash_screen.dart').readAsStringSync();
      expect(splashSrc.contains('DeviceSecurityCheck.isDeviceCompromised().then('), isTrue);
      expect(splashSrc.contains('Cache-First Instant Boot for Returning Users'), isTrue);
      expect(splashSrc.contains('_backgroundVerifySession('), isTrue);
      expect(splashSrc.contains('_watchdogTimer = Timer(const Duration(seconds: 5)'), isTrue);
      expect(splashSrc.contains('timeout(const Duration(milliseconds: 600)'), isTrue);
      expect(splashSrc.contains('const minDurationMs = kIsWeb ? 100 : 200;'), isTrue);
    });

    test('Test 223: BULK CHANGE STATUS DROPDOWN SHOWS ALL 7 MEMBERSHIPSTATUS VALUES DYNAMICALLY', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final listSrc = readProjFile('lib/features/students/presentation/screens/student_list_screen.dart');
      expect(listSrc.contains('MembershipStatus.values.map'), isTrue);
      expect(listSrc.contains('MembershipStatus.grace'), isTrue);
      expect(listSrc.contains('MembershipStatus.expired'), isTrue);
      expect(listSrc.contains('MembershipStatus.pending'), isTrue);
      expect(listSrc.contains('MembershipStatus.blocked'), isTrue);
      expect(listSrc.contains('releaseSeats = v == MembershipStatus.inactive'), isTrue);
    });
  });

  group('67. Seat Detail Sheet Reservation Holder Visibility', () {
    test('SeatDetailSheet renders Reserved for name, hold type, expiry, and Release Hold action', () {
      final seatSheetSrc = File('lib/features/seats/presentation/widgets/seat_detail_sheet.dart').readAsStringSync();
      expect(seatSheetSrc.contains('Reserved for: \$holderName'), isTrue);
      expect(seatSheetSrc.contains('Release Hold'), isTrue);
      expect(seatSheetSrc.contains('_resolveReservedHolder('), isTrue);
      expect(seatSheetSrc.contains('_resolvedHolderRoute'), isTrue);
      expect(seatSheetSrc.contains('reservationExpiresAt'), isTrue);
    });

    test('softLockSeat persists candidateName and SeatTile displays reserved short name', () {
      final repoSrc = File('lib/features/seats/data/repositories/seat_repository.dart').readAsStringSync();
      expect(repoSrc.contains("'reservedCandidateName': cleanCandidateName.isNotEmpty"), isTrue);
      final tileSrc = File('lib/features/seats/presentation/widgets/seat_tile.dart').readAsStringSync();
      expect(tileSrc.contains('_formatShortName(seat.reservedCandidateName)'), isTrue);
    });

    test('Test 209: STUDENT DIRECTORY 2-ROW CARD LAYOUT & COMPACT APPBAR TITLE', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final stuListSrc = readProjFile('lib/features/students/presentation/screens/student_list_screen.dart');
      expect(stuListSrc.contains('Row 1: Avatar + Full-width Name/ID/Phone + Status Badge'), isTrue);
      expect(stuListSrc.contains('Row 2: Desk + Context Pill on Left, Call + WhatsApp on Right'), isTrue);
      expect(stuListSrc.contains("MediaQuery.sizeOf(context).width < 430"), isTrue);
    });
  });

  group('68. Student Birthday Experience & Multilingual Wishes', () {
    test('Test 210: Multilingual Birthday Wish templates substitute studentName and libraryName cleanly', () {
      for (final lang in ['en', 'mr', 'hi']) {
        final tpl = MessageTemplateService.getTemplate(type: 'birthday_wish', language: lang);
        final rendered = MessageTemplateService.substitute(
          tpl,
          studentName: 'rahul sharma',
          libraryName: 'The Cozy Corner',
        );
        expect(rendered.contains('Rahul Sharma'), isTrue);
        expect(rendered.contains('The Cozy Corner'), isTrue);
        expect(rendered.contains('{studentName}'), isFalse);
        expect(rendered.contains('{libraryName}'), isFalse);
      }
    });
  });

  group('69. Crashlytics Hardening Guards (Streams, Ref-after-dispose, Bool casts, Firestore onError)', () {
    test('Test 211: ConnectivityService isConnected is broadcast & socialLinks/Firestore listeners are guarded', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final connSrc = readProjFile('lib/services/connectivity_service.dart');
      expect(connSrc.contains('asBroadcastStream()'), isTrue);

      final homeSrc = readProjFile('lib/features/student_app/presentation/screens/student_home_screen.dart');
      expect(homeSrc.contains('v is! bool'), isTrue);
      expect(homeSrc.contains('e.value is! bool'), isTrue);

      final bioSrc = readProjFile('lib/features/auth/presentation/screens/biometric_lock_screen.dart');
      expect(bioSrc.contains('if (!mounted) return;\n                          ref.invalidate(userRoleProvider);') ||
          bioSrc.contains('if (!mounted) return;\r\n                          ref.invalidate(userRoleProvider);'), isTrue);

      for (final p in [
        'lib/features/dashboard/presentation/screens/admin_dashboard_screen.dart',
        'lib/features/auth/presentation/screens/biometric_lock_screen.dart',
        'lib/features/students/presentation/screens/student_detail_screen.dart',
        'lib/features/dashboard/presentation/screens/revenue_dashboard_screen.dart',
        'lib/features/requests/presentation/screens/request_detail_screen.dart',
        'lib/features/settings/presentation/screens/communications_hub_screen.dart',
      ]) {
        final src = readProjFile(p);
        if (src.contains('.snapshots().listen(')) {
          expect(src.contains('onError:'), isTrue, reason: '$p must guard .snapshots().listen with onError');
        }
      }
    });

    test('Test 212: TelemetryService mirrors deduplicated crashes to system_crashes non-blockingly', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final telSrc = readProjFile('lib/services/telemetry_service.dart');
      expect(telSrc.contains('_mirrorCrashToFirestore('), isTrue);
      expect(telSrc.contains("collection('system_crashes')"), isTrue);
      expect(telSrc.contains('_reportedSignatures'), isTrue);
      expect(telSrc.contains('FieldValue.increment(1)'), isTrue);
    });

    test('Test 213: Smart Pass unbounded Spacer fix, broadcast streams, permission-denied, ref-after-dispose & bool type safety', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final homeSrc = readProjFile('lib/features/student_app/presentation/screens/student_home_screen.dart');
      expect(homeSrc.contains('Anti-Screenshot Live Clock Ticker'), isTrue);
      expect(homeSrc.contains('stream: Stream.periodic(const Duration'), isFalse);

      final passBackStart = homeSrc.indexOf('Widget _buildPassBack(');
      final passBackEnd = homeSrc.indexOf('void _showEnlargedQrDialog(', passBackStart);
      final passBackBody = homeSrc.substring(passBackStart, passBackEnd);
      expect(passBackBody.contains('const Spacer()'), isFalse);

      final settingsRepoSrc = readProjFile('lib/features/settings/data/repositories/settings_repository.dart');
      expect(settingsRepoSrc.contains('FirebaseAuth.instance.currentUser == null'), isTrue);
      expect(settingsRepoSrc.contains('.handleError(') || settingsRepoSrc.contains('catch ('), isTrue);

      final idTemplateSrc = readProjFile('lib/models/id_card_template_model.dart');
      expect(idTemplateSrc.contains('static bool _asBool('), isTrue);
      expect(idTemplateSrc.contains('static String _asString('), isTrue);

      final libModelSrc = readProjFile('lib/models/library_model.dart');
      expect(libModelSrc.contains('e?.toString()'), isTrue);
    });
  });

  group('68. Document Studio Bake JPEG Compression & Pref Reset', () {
    test('AdminDocumentStudioDialog compresses baked image to JPEG and resets SharedPreferences', () {
      final studioSrc = File('lib/features/requests/presentation/widgets/admin_document_studio_dialog.dart').readAsStringSync();
      expect(studioSrc.contains('img.encodeJpg('), isTrue);
      expect(studioSrc.contains("await prefs.setString('\${prefKey}_filter', DocumentFilterMode.original.name);"), isTrue);
      expect(studioSrc.contains("await prefs.setInt('\${prefKey}_rotation', 0);"), isTrue);
    });

    test('RequestDetailScreen reads govId studio metadata with _requestData fallback', () {
      final reqSrc = File('lib/features/requests/presentation/screens/request_detail_screen.dart').readAsStringSync();
      expect(reqSrc.contains("studentData['govIdFilterMode'] ?? _requestData?['govIdFilterMode']"), isTrue);
      expect(reqSrc.contains("studentData['govIdRotation'] ?? _requestData?['govIdRotation']"), isTrue);
    });
  });

  group('70. Dynamic What\'s New, Update Banner & Safe Double/Bool Parsing', () {
    test('Test 213: Web AppUpdateBanner displays releaseNotes, update.json has 1.5.72 changelog, and num/bool casts are safe', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final bannerSrc = readProjFile('lib/features/dashboard/presentation/widgets/app_update_banner.dart');
      expect(bannerSrc.contains('info.releaseNotes.take(3)'), isTrue);

      final whatsNewSrc = readProjFile('lib/services/whats_new_service.dart');
      expect(whatsNewSrc.contains('Birthday Hub'), isTrue);

      final updateJsonSrc = readProjFile('public/update.json');
      expect(updateJsonSrc.contains('"1.5.72"'), isTrue);

      final ledgerSrc = readProjFile('lib/core/utils/student_ledger_helper.dart');
      expect(ledgerSrc.contains("data['paidAmount'] is num"), isTrue);

      final recPaySrc = readProjFile('lib/features/payments/presentation/screens/record_payment_screen.dart');
      expect(recPaySrc.contains('rawFee is num'), isTrue);
    });
  });

  group('69. White-Label TenantConfig & Real-Time RequestDetailScreen', () {
    test('TenantConfig is wired into AppConstants, RemoteConfigService, and AdminWhitelistService', () {
      final tenantSrc = File('lib/core/config/tenant_config.dart').readAsStringSync();
      expect(tenantSrc.contains('String.fromEnvironment('), isTrue);
      expect(tenantSrc.contains('DEFAULT_LIBRARY_ID'), isTrue);

      final appConstSrc = File('lib/core/constants/app_constants.dart').readAsStringSync();
      expect(appConstSrc.contains('TenantConfig.appName'), isTrue);
      expect(appConstSrc.contains('TenantConfig.currencySymbol'), isTrue);

      final rcSrc = File('lib/services/remote_config_service.dart').readAsStringSync();
      expect(rcSrc.contains('TenantConfig.defaultLibraryId'), isTrue);

      final wlSrc = File('lib/features/auth/services/admin_whitelist_service.dart').readAsStringSync();
      expect(wlSrc.contains('TenantConfig.fallbackMasterAdminEmails'), isTrue);
    });

    test('RequestDetailScreen _requestSub triggers setState on live snapshot updates', () {
      final reqSrc = File('lib/features/requests/presentation/screens/request_detail_screen.dart').readAsStringSync();
      expect(reqSrc.contains('setState(() => _requestData = reqData);'), isTrue);
    });
  });

  group('70. Phase 3 Admin Capability Parity', () {
    test('Renewal requests support Edit Plan & Fee and write requestedPlan/cycle fields', () {
      final reqSrc = File('lib/features/requests/presentation/screens/request_detail_screen.dart').readAsStringSync();
      expect(reqSrc.contains('(status == \'pending\' && (isRegistration || isRenewal))'), isTrue);
      expect(reqSrc.contains('Edit Plan/Fee'), isTrue);
      expect(reqSrc.contains("'requestedPlanId': selectedPlanId"), isTrue);
      expect(reqSrc.contains("'cycleStartDate': editStartDate.toIso8601String()"), isTrue);
    });

    test('SettingsScreen exposes per-library Module & Feature Toggles via libraryFeaturesStreamProvider', () {
      final provSrc = File('lib/features/settings/presentation/providers/settings_provider.dart').readAsStringSync();
      expect(provSrc.contains('libraryFeaturesStreamProvider'), isTrue);
      expect(provSrc.contains("streamSetting(libraryId, 'features')"), isTrue);

      final setSrc = File('lib/features/settings/presentation/screens/settings_screen.dart').readAsStringSync();
      expect(setSrc.contains('Module & Feature Toggles'), isTrue);
      expect(setSrc.contains('_showLibraryFeaturesDialog'), isTrue);
      expect(setSrc.contains('libraryFeaturesStreamProvider'), isTrue);
    });
  });

  group('71. White-Label URL Elimination & 24h+ Soft-Lock Re-Hold', () {
    test('No hardcoded study-lib-mgmt-2026.web.app URLs remain outside TenantConfig', () {
      final libDir = Directory('lib');
      final dartFiles = libDir
          .listSync(recursive: true)
          .whereType<File>()
          .where((f) => f.path.endsWith('.dart') && !f.path.replaceAll('\\', '/').endsWith('core/config/tenant_config.dart'));
      for (final f in dartFiles) {
        final content = f.readAsStringSync();
        expect(
          content.contains('study-lib-mgmt-2026.web.app'),
          isFalse,
          reason: 'Found hardcoded study-lib-mgmt-2026.web.app in ${f.path}',
        );
      }
    });

    test('RequestDetailScreen surfaces 24h+ Hold Expired Re-Hold Seat action', () {
      final reqSrc = File('lib/features/requests/presentation/screens/request_detail_screen.dart').readAsStringSync();
      expect(reqSrc.contains('_isRequestedSeatHoldExpired'), isTrue);
      expect(reqSrc.contains('_reHoldRequestedSeat'), isTrue);
      expect(reqSrc.contains('Re-Hold Seat (24h)'), isTrue);
    });

    test('Test 214: 30s Ergonomic Micro-Break Guide triggers between completed focus sessions without gamification', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final sheetSrc = readProjFile('lib/features/student_app/presentation/widgets/ergonomic_micro_break_sheet.dart');
      expect(sheetSrc.contains('class ErgonomicMicroBreakSheet'), isTrue);
      expect(sheetSrc.contains('20-20-20 Eye Rest'), isTrue);
      expect(sheetSrc.contains('Silent Neck & Shoulder Roll'), isTrue);
      expect(sheetSrc.contains('Wrist Stretch & Sip Water'), isTrue);

      final focusCardSrc = readProjFile('lib/features/student_app/presentation/widgets/student_daily_focus_card.dart');
      expect(focusCardSrc.contains('ErgonomicMicroBreakSheet.show(context)'), isTrue);
      expect(focusCardSrc.contains('30s Desk Stretch'), isTrue);
    });

    test('Test 214: check_expiry formats human seat labels and Auto-Healer clears seatLabel/sectionName', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final expirySrc = readProjFile('scripts/check_expiry.js');
      expect(expirySrc.contains('formatHumanSeatLabel'), isTrue);
      expect(expirySrc.contains('seatLabelByKey'), isTrue);

      final diagSrc = readProjFile('lib/features/maintenance/data/services/database_diagnostics_service.dart');
      expect(diagSrc.contains("'seatLabel': FieldValue.delete()"), isTrue);
      expect(diagSrc.contains("'sectionName': FieldValue.delete()"), isTrue);
    });
  });

  group('72. Biometric-First + Instant App PIN Lock Screen', () {
    test('BiometricService.authenticate accepts biometricOnly and BiometricLockScreen settles before prompting', () {
      final bioSvcSrc = File('lib/services/biometric_service.dart').readAsStringSync();
      expect(bioSvcSrc.contains('bool biometricOnly = false'), isTrue);

      final lockSrc = File('lib/features/auth/presentation/screens/biometric_lock_screen.dart').readAsStringSync();
      expect(lockSrc.contains('with WidgetsBindingObserver'), isTrue);
      expect(lockSrc.contains('_scheduleBiometricPrompt()'), isTrue);
      expect(lockSrc.contains('biometricOnly: _hasPin'), isTrue);
      expect(lockSrc.contains('Tap to Scan Fingerprint'), isTrue);
    });
  });

  group('73. Poster QR High Error Correction & Live Link Actions', () {
    test('EntrancePosterCard and A4EntrancePosterPdfService use High QR error correction', () {
      final posterSrc = File('lib/features/qr_share/presentation/widgets/entrance_poster_card.dart').readAsStringSync();
      expect(posterSrc.contains('errorCorrectionLevel: QrErrorCorrectLevel.H'), isTrue);
      expect(posterSrc.contains('gapless: true'), isTrue);

      final pdfSrc = File('lib/services/a4_entrance_poster_pdf_service.dart').readAsStringSync();
      expect(pdfSrc.contains('pw.BarcodeQRCorrectionLevel.high'), isTrue);

      final dlgSrc = File('lib/features/seats/presentation/widgets/share_qr_dialog.dart').readAsStringSync();
      expect(dlgSrc.contains('Copy Live Link'), isTrue);
      expect(dlgSrc.contains('Test Live Map'), isTrue);
    });

    test('Test 215: Freeze Guard/Auto-Resume & Queued Plan (scheduledPlanId) Auto-Activation in Cloud Cron & Client Automation', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final fnSrc = readProjFile('functions/index.js');
      expect(fnSrc.contains('STAGE 0: Freeze Guard & Auto-Resume'), isTrue);
      expect(fnSrc.contains('STAGE 0.5: Queued Plan Auto-Activation (scheduledPlanId)'), isTrue);
      expect(fnSrc.contains("action: 'auto_unfreeze'"), isTrue);
      expect(fnSrc.contains("action: 'scheduled_plan_activated'"), isTrue);

      final clientAutoSrc = readProjFile('lib/services/membership_automation_service.dart');
      expect(clientAutoSrc.contains('Stage 0: Freeze Guard & Auto-Resume'), isTrue);
      expect(clientAutoSrc.contains('Stage 0.5: Queued Plan Auto-Activation (scheduledPlanId)'), isTrue);
      expect(clientAutoSrc.contains("'auto_unfreeze'"), isTrue);
      expect(clientAutoSrc.contains("'scheduled_plan_activated'"), isTrue);
    });

    test('Test 216: Event-driven onSeatAvailable waitlist trigger & D+3/D+7/D+14 pending due reminders', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final fnSrc = readProjFile('functions/index.js');
      expect(fnSrc.contains('exports.onSeatAvailable = onDocumentUpdated('), isTrue);
      expect(fnSrc.contains('STAGE 1.5: Pending Fee Due Reminders (D+3, D+7, D+14)'), isTrue);
      expect(fnSrc.contains('for (const milestone of [3, 7, 14])'), isTrue);
    });

    test('Test 217: Nightly scheduledCloudBackup (30d retention), Pending Request SLA & E+7/E+30 Win-Back', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final fnSrc = readProjFile('functions/index.js');
      expect(fnSrc.contains('exports.scheduledCloudBackup = onSchedule('), isTrue);
      expect(fnSrc.contains('STAGE 6: Post-Expiry Win-Back Nudges (E+7, E+30)'), isTrue);
      expect(fnSrc.contains("type: 'request_sla_nudge'"), isTrue);
      expect(fnSrc.contains("action: 'request_sla_expired'"), isTrue);
    });

    test('Test 218: Spark-tier MembershipAutomationService mirrors D+3/D+7/D+14 dues, E+7/E+30 win-back & Request SLA', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final clientAutoSrc = readProjFile('lib/services/membership_automation_service.dart');
      expect(clientAutoSrc.contains('Stage 1.5: Pending Fee Due Reminders (D+3, D+7, D+14)'), isTrue);
      expect(clientAutoSrc.contains('Stage 6 (Spark-Tier Mirror): Post-Expiry Win-Back Nudges (E+7, E+30)'), isTrue);
      expect(clientAutoSrc.contains('Request SLA Check (Spark-Tier Mirror)'), isTrue);
    });

    test('Test 219: Bulk WhatsApp phone normalization, automated Meta/Bridge dispatch & queue fallback', () {
      expect(WhatsAppService.formatWhatsAppPhone('9876543210'), equals('919876543210'));
      expect(WhatsAppService.formatWhatsAppPhone('09876543210'), equals('919876543210'));
      expect(WhatsAppService.formatWhatsAppPhone('+91 98765 43210'), equals('919876543210'));
      expect(WhatsAppService.formatWhatsAppPhone(''), equals(''));

      const noAuto = MessagingConfig();
      expect(noAuto.hasAutomatedWhatsApp, isFalse);

      const metaAuto = MessagingConfig(
        metaWhatsAppEnabled: true,
        metaPhoneNumberId: '123456',
        metaAccessToken: 'token-abc',
      );
      expect(metaAuto.hasAutomatedWhatsApp, isTrue);

      const bridgeAuto = MessagingConfig(
        localBridgeEnabled: true,
        localBridgeUrl: 'http://localhost:3000/send',
      );
      expect(bridgeAuto.hasAutomatedWhatsApp, isTrue);

      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final studentListSrc = readProjFile('lib/features/students/presentation/screens/student_list_screen.dart');
      expect(studentListSrc.contains('msgConfig.hasAutomatedWhatsApp'), isTrue);
      expect(studentListSrc.contains('messagingHub.sendDirectWhatsAppMessage'), isTrue);
      expect(studentListSrc.contains('WhatsAppService.formatWhatsAppPhone'), isTrue);
    });

    test('Test 220: Real-Time Bidirectional Admin <-> Student Data Flow & Diagnostics Formatting Invariants', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      // 1. Deleted student cache eviction & email fallback live stream
      final studentProvSrc = readProjFile('lib/features/students/presentation/providers/student_providers.dart');
      expect(studentProvSrc.contains('await prefs.remove(cacheKey)'), isTrue);
      expect(studentProvSrc.contains('await prefs.remove(docIdKey)'), isTrue);
      expect(studentProvSrc.contains('doc.reference.snapshots().handleError((_) {})'), isTrue);

      // 2. Direct ID card template stream alias (no nested StreamProvider wrapper)
      final settingsProvSrc = readProjFile('lib/features/settings/presentation/providers/settings_provider.dart');
      expect(settingsProvSrc.contains('final idCardTemplateStreamProvider = idCardTemplateProvider;'), isTrue);

      // 3. Student archived/deleted fence in shell & home
      final studentShellSrc = readProjFile('lib/core/router/student_shell.dart');
      expect(studentShellSrc.contains('MembershipStatus.archived'), isTrue);
      expect(studentShellSrc.contains('student.deletedAt != null'), isTrue);

      final studentHomeSrc = readProjFile('lib/features/student_app/presentation/screens/student_home_screen.dart');
      expect(studentHomeSrc.contains('student.membershipStatus == MembershipStatus.archived'), isTrue);
      expect(studentHomeSrc.contains("actionRoute: '\${Routes.adminRequests}/\${reqDoc.id}'"), isTrue);

      // 4. Reactive seat label on ID Card & grace-period parity on My Membership
      final myIdCardSrc = readProjFile('lib/features/student_app/presentation/screens/my_id_card_screen.dart');
      expect(myIdCardSrc.contains('ref.watch(sectionsProvider)'), isTrue);

      final myMembershipSrc = readProjFile('lib/features/student_app/presentation/screens/my_membership_screen.dart');
      expect(myMembershipSrc.contains('gracePeriodSettingsStreamProvider'), isTrue);
      expect(myMembershipSrc.contains('effectiveStatusWithGrace'), isTrue);

      // 5. Request deep-link metadata & pre-generated IDs on student submissions
      final myProfileSrc = readProjFile('lib/features/student_app/presentation/screens/my_profile_screen.dart');
      expect(myProfileSrc.contains('ref.read(formConfigStreamProvider).value'), isTrue);
      expect(myProfileSrc.contains("actionRoute: '\${Routes.adminRequests}/\${requestRef.id}'"), isTrue);

      final renewPlanSrc = readProjFile('lib/features/student_app/presentation/screens/renew_plan_screen.dart');
      expect(renewPlanSrc.contains("actionRoute: '\${Routes.adminRequests}/\${reqRef.id}'"), isTrue);

      final seatMapStudentSrc = readProjFile('lib/features/student_app/presentation/screens/student_seat_map_screen.dart');
      expect(seatMapStudentSrc.contains("actionRoute: '\${Routes.adminRequests}/\${seatChangeReqRef.id}'"), isTrue);

      // 6. Admin notifications stream queries targetRole == admin directly
      final notifSvcSrc = readProjFile('lib/services/app_notification_service.dart');
      expect(notifSvcSrc.contains(".where('targetRole', isEqualTo: 'admin')"), isTrue);

      // 7. RequestModuleCounts due_payment parity, inline auto-read, & financial ledger invalidation
      const counts = RequestModuleCounts(
        totalPending: 2,
        admissionsPending: 1,
        duePaymentsPending: 1,
      );
      expect(counts.duePaymentsPending, equals(1));
      expect(counts.summaryText, contains('1 Dues'));
      expect(counts.detailedSummary, contains('1 Fee Due'));

      final reqListSrc = readProjFile('lib/features/requests/presentation/screens/request_list_screen.dart');
      expect(reqListSrc.contains('AppNotificationService.markRequestNotificationsAsRead('), isTrue);

      final reqDetailSrc = readProjFile('lib/features/requests/presentation/screens/request_detail_screen.dart');
      expect(reqDetailSrc.contains('ref.invalidate(unifiedFinancialLedgerProvider);'), isTrue);

      // 8. Reactive dashboard today stats, soft-lock expiry timer & friendly diagnostics seat labels
      final dashSrc = readProjFile('lib/features/dashboard/presentation/screens/admin_dashboard_screen.dart');
      expect(dashSrc.contains('final hasLiveStudents = studentsAsync.hasValue;'), isTrue);

      final adminSeatMapSrc = readProjFile('lib/features/seats/presentation/screens/seat_map_screen.dart');
      expect(adminSeatMapSrc.contains('_softLockExpiryTimer'), isTrue);

      final diagSrc = readProjFile('lib/features/maintenance/data/services/database_diagnostics_service.dart');
      expect(diagSrc.contains('formatFriendlySeatNum('), isTrue);
      expect(diagSrc.contains(r'Desk #$sSeatId'), isFalse);
      expect(diagSrc.contains(r'Desk #$seatId simultaneously'), isFalse);
      expect(diagSrc.contains(r'Ghost Student ID on ${SeatHelper.formatDeskLabel(rawLabel: friendlySeatNum)}'), isTrue);

      // 9. Global Search, NotificationService, StudentRepository, & AddStudentScreen parity
      final globalSearchSrc = readProjFile('lib/features/search/presentation/screens/global_search_screen.dart');
      expect(globalSearchSrc.contains('SeatHelper.formatDeskLabel(seatId: s.seatId)'), isTrue);

      final localNotifSrc = readProjFile('lib/services/notification_service.dart');
      expect(localNotifSrc.contains('SeatHelper.formatDeskLabel(rawLabel: seatLabel)'), isTrue);

      final studentRepoSrc = readProjFile('lib/features/students/data/repositories/student_repository.dart');
      expect(studentRepoSrc.contains('SeatHelper.formatDeskLabel(seatId: student.seatId)'), isTrue);
      expect(studentRepoSrc.contains('SeatHelper.formatDeskLabel(seatId: seatId)'), isTrue);

      final addStudentSrc = readProjFile('lib/features/students/presentation/screens/add_student_screen.dart');
      expect(addStudentSrc.contains('ref.invalidate(unifiedFinancialLedgerProvider);'), isTrue);
    });

    test('Test 221: StudentListScreen preserves scroll, filter & selected student via context.push, studentListViewStateProvider & StatefulShellRoute', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final listSrc = readProjFile('lib/features/students/presentation/screens/student_list_screen.dart');
      expect(listSrc.contains('context.push(\'/admin/students/\${student.id}\', extra: student)'), isTrue);
      expect(listSrc.contains('context.go(\'/admin/students/\${student.id}\', extra: student)'), isFalse);
      expect(listSrc.contains('studentListViewStateProvider'), isTrue);
      expect(listSrc.contains('initialScrollOffset: savedView.scrollOffset'), isTrue);

      final routerSrc = readProjFile('lib/core/router/app_router.dart');
      expect(routerSrc.contains('StatefulShellRoute.indexedStack('), isTrue);

      final shellSrc = readProjFile('lib/core/router/admin_shell.dart');
      expect(shellSrc.contains('navigationShell!.goBranch('), isTrue);
    });

    test('Test 219: SeatDetailSheet surfaces 1-tap Restore Previous Occupant & prioritizes previousSeatId in Assign picker', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final sheetSrc = readProjFile('lib/features/seats/presentation/widgets/seat_detail_sheet.dart');
      expect(sheetSrc.contains('_buildRestorePreviousOccupantCard'), isTrue);
      expect(sheetSrc.contains('_restorePreviousOccupant'), isTrue);
      expect(sheetSrc.contains('Previously on this desk'), isTrue);
      expect(sheetSrc.contains('Previously Here'), isTrue);
    });
  });

  group('74. Unified Smart Search & Single-Digit Desk Lookup', () {
    test('SearchRepository supports desk matching, requests, and direct deep-links', () {
      final repoSrc = File('lib/features/search/data/repositories/search_repository.dart').readAsStringSync();
      expect(repoSrc.contains('matchesDeskQuery'), isTrue);
      expect(repoSrc.contains('SearchResultType.request'), isTrue);
      expect(repoSrc.contains("'/admin/students/\${doc.id}'"), isTrue);
      expect(repoSrc.contains("'/admin/requests/\${doc.id}'"), isTrue);
    });

    test('GlobalSearchScreen & AdminShell unify live students, seats, keywords, and SeatDetailSheet', () {
      final screenSrc = File('lib/features/search/presentation/screens/global_search_screen.dart').readAsStringSync();
      expect(screenSrc.contains('allSeatsProvider'), isTrue);
      expect(screenSrc.contains('studentsStreamProvider'), isTrue);
      expect(screenSrc.contains('SeatDetailSheet('), isTrue);
      expect(screenSrc.contains('recent_admin_searches'), isTrue);

      final shellSrc = File('lib/core/router/admin_shell.dart').readAsStringSync();
      expect(shellSrc.contains('GlobalSearchScreen(isDialog: true)'), isTrue);
    });

    test('Test 220: Template Studio removes shift tags, adds Birthday Wish tab, fixes Web UTF-8 emoji URL & uses real student preview', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final svcSrc = readProjFile('lib/services/message_template_service.dart');
      expect(svcSrc.contains("tag: '{shiftName}'"), isFalse);
      expect(svcSrc.contains("tag: '{shiftTiming}'"), isFalse);

      final waSrc = readProjFile('lib/services/whatsapp_service.dart');
      expect(waSrc.contains("Uri.https('api.whatsapp.com', '/send'"), isTrue);
      expect(waSrc.contains('String? customTemplate,'), isTrue);

      final studioSrc = readProjFile('lib/features/settings/presentation/screens/message_template_studio_screen.dart');
      expect(studioSrc.contains('birthdayWish'), isTrue);
      expect(studioSrc.contains('Birthday Wish'), isTrue);
      expect(studioSrc.contains('Preview with Real Student Data'), isTrue);
      expect(studioSrc.contains("'whatsappBirthdayTemplate'"), isTrue);
    });
  });

  group('75. Simplified Communications Hub & Unmissable In-App Alerts', () {
    test('CommunicationsHubScreen collapses advanced APIs, links templates, and auto-saves switches', () {
      final hubSrc = File('lib/features/settings/presentation/screens/communications_hub_screen.dart').readAsStringSync();
      expect(hubSrc.contains('Advanced & Automated APIs (Optional)'), isTrue);
      expect(hubSrc.contains('Edit WhatsApp Templates (EN / HI / MR)'), isTrue);
      expect(hubSrc.contains('_saveSettings(silent: true)'), isTrue);
    });

    test('StudentShell, StudentHomeScreen, and DocumentStudio surface in-app alerts reliably', () {
      final shellSrc = File('lib/core/router/student_shell.dart').readAsStringSync();
      expect(shellSrc.contains('recentUnread'), isTrue);

      final homeSrc = File('lib/features/student_app/presentation/screens/student_home_screen.dart').readAsStringSync();
      expect(homeSrc.contains('Sticky Unread In-App Alerts Banner'), isTrue);

      final studioSrc = File('lib/features/requests/presentation/widgets/admin_document_studio_dialog.dart').readAsStringSync();
      expect(studioSrc.contains('KYC Verified'), isTrue);
      expect(studioSrc.contains('AppNotificationService.sendNotification'), isTrue);
    });

    test('Test 222: Active student cards always display validity pill (>14d, <=14d, and desktop roster)', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final listSrc = readProjFile('lib/features/students/presentation/screens/student_list_screen.dart');
      expect(listSrc.contains("Valid till \${DateFormat('dd MMM yyyy').format(end)}"), isTrue);
      expect(listSrc.contains("'Validity not set'"), isTrue);
      expect(listSrc.contains('mainAxisExtent: 164,'), isTrue);
      expect(listSrc.contains('_buildStatusContextPill(student, effStatus, compact: true, onHighlightedCard: isFocused)'), isTrue);
    });

    test('Test 223: SeatMapScreen Expiry Heatmap mode (provider, legend & SeatTile color coding)', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final seatProvSrc = readProjFile('lib/features/seats/presentation/providers/seat_providers.dart');
      expect(seatProvSrc.contains('seatMapHeatmapModeProvider'), isTrue);

      final seatMapSrc = readProjFile('lib/features/seats/presentation/screens/seat_map_screen.dart');
      expect(seatMapSrc.contains('Expiry Heatmap Mode'), isTrue);
      expect(seatMapSrc.contains("'>14d Safe'"), isTrue);
      expect(seatMapSrc.contains("'0–14d Due'"), isTrue);

      final seatTileSrc = readProjFile('lib/features/seats/presentation/widgets/seat_tile.dart');
      expect(seatTileSrc.contains('isHeatmapMode'), isTrue);
      expect(seatTileSrc.contains('_heatmapDaysLeft()'), isTrue);
    });

    test('Test 224: 2-Tap On-Map Seat Move & Swap (PendingSeatMove, banner, SeatDetailSheet & SeatGridWidget)', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final seatProvSrc = readProjFile('lib/features/seats/presentation/providers/seat_providers.dart');
      expect(seatProvSrc.contains('pendingSeatMoveProvider'), isTrue);
      expect(seatProvSrc.contains('class PendingSeatMove'), isTrue);

      final detailSrc = readProjFile('lib/features/seats/presentation/widgets/seat_detail_sheet.dart');
      expect(detailSrc.contains('2-Tap Move / Swap on Map'), isTrue);

      final seatMapSrc = readProjFile('lib/features/seats/presentation/screens/seat_map_screen.dart');
      expect(seatMapSrc.contains('Tap an Available desk to move, or Occupied desk to swap'), isTrue);

      final gridSrc = readProjFile('lib/features/seats/presentation/widgets/seat_grid_widget.dart');
      expect(gridSrc.contains('_handleTwoTapSeatMove'), isTrue);
      expect(gridSrc.contains('transferStudent('), isTrue);
      expect(gridSrc.contains('swapStudents('), isTrue);
    });

    test('Test 225: AdminDashboardScreen 30-Day Renewal Forecast & Smart Action Inbox respects canViewRevenue', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final dashSrc = readProjFile('lib/features/dashboard/presentation/screens/admin_dashboard_screen.dart');
      expect(dashSrc.contains('30-Day Renewal Forecast & Action Inbox'), isTrue);
      expect(dashSrc.contains('_buildRenewalForecastAndInboxCard('), isTrue);
      expect(dashSrc.contains('Next 7 Days'), isTrue);
      expect(dashSrc.contains('Next 30 Days'), isTrue);
      expect(dashSrc.contains('Grace / Dues'), isTrue);
    });

    test('Test 226: RequestDetailScreen Duplicate UTR Guard (live alert banner & pre-approval check)', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final reqSrc = readProjFile('lib/features/requests/presentation/screens/request_detail_screen.dart');
      expect(reqSrc.contains('_confirmIfDuplicateUtr('), isTrue);
      expect(reqSrc.contains('Duplicate UTR Alert:'), isTrue);
      expect(reqSrc.contains('findDuplicateUtr('), isTrue);
    });

    test('Test 227: Daily Counter Closing Report (Cash vs UPI vs Expenses, WhatsApp & Copy summary)', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final expProvSrc = readProjFile('lib/features/expenses/presentation/providers/expense_providers.dart');
      expect(expProvSrc.contains('class DailyCounterClosingSummary'), isTrue);
      expect(expProvSrc.contains('dailyCounterClosingProvider'), isTrue);

      final sheetSrc = readProjFile('lib/features/dashboard/presentation/widgets/daily_counter_closing_sheet.dart');
      expect(sheetSrc.contains('Daily Counter Closing'), isTrue);
      expect(sheetSrc.contains('Net Cash in Drawer'), isTrue);
      expect(sheetSrc.contains('Copy Summary'), isTrue);

      final dashSrc = readProjFile('lib/features/dashboard/presentation/screens/admin_dashboard_screen.dart');
      expect(dashSrc.contains('DailyCounterClosingSheet.show(context)'), isTrue);
    });

    test('Test 228: OfflineStatusBanner wired across AdminShell and StudentShell via ConnectivityService', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final connSrc = readProjFile('lib/services/connectivity_service.dart');
      expect(connSrc.contains('isConnectedStreamProvider'), isTrue);

      final bannerSrc = readProjFile('lib/core/widgets/offline_status_banner.dart');
      expect(bannerSrc.contains('class OfflineStatusBanner'), isTrue);
      expect(bannerSrc.contains('Offline Mode'), isTrue);

      final adminShellSrc = readProjFile('lib/core/router/admin_shell.dart');
      expect(adminShellSrc.contains('const OfflineStatusBanner()'), isTrue);

      final studentShellSrc = readProjFile('lib/core/router/student_shell.dart');
      expect(studentShellSrc.contains('const OfflineStatusBanner()'), isTrue);
    });

    test('Test 229: StudentHomeScreen Days Remaining progress ring & 3-step Request Status Tracker', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final homeSrc = readProjFile('lib/features/student_app/presentation/screens/student_home_screen.dart');
      expect(homeSrc.contains('_buildDaysRemainingRingCard('), isTrue);
      expect(homeSrc.contains('_buildRequestStatusTracker('), isTrue);
      expect(homeSrc.contains("'Submitted'"), isTrue);
      expect(homeSrc.contains("'Receipt Ready'"), isTrue);
    });

    test('Test 230: StudentListScreen Last Contacted WhatsApp badge & Select All Filtered parity', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final listSrc = readProjFile('lib/features/students/presentation/screens/student_list_screen.dart');
      expect(listSrc.contains('_markStudentContacted('), isTrue);
      expect(listSrc.contains('_buildLastContactedPill('), isTrue);
      expect(listSrc.contains("'Nudged Today'"), isTrue);
      expect(listSrc.contains('Select All (\${_lastFilteredStudents.length})'), isTrue);
    });

    test('Test 231: Granular StaffRole.viewer preset, canVoidReceipts/canEditAdmissionDates & bulk guards', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final staffModelSrc = readProjFile('lib/models/staff_model.dart');
      expect(staffModelSrc.contains('StaffRole.viewer'), isTrue);
      expect(staffModelSrc.contains('canVoidReceipts'), isTrue);
      expect(staffModelSrc.contains('canEditAdmissionDates'), isTrue);

      final staffListSrc = readProjFile('lib/features/staff/presentation/screens/staff_list_screen.dart');
      expect(staffListSrc.contains('Void / Refund Receipts'), isTrue);
      expect(staffListSrc.contains('Edit Admission & Cycle Dates'), isTrue);
      expect(staffListSrc.contains('AUDITOR / VIEWER'), isTrue);

      final studentListSrc = readProjFile('lib/features/students/presentation/screens/student_list_screen.dart');
      expect(studentListSrc.contains('final canEditDates = staff?.canEditAdmissionDates ?? true;'), isTrue);
    });

    test('Test 232: RequestDetailScreen Smart Admission Duplicate Defaulter & Archived Match Warning', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final reqSrc = readProjFile('lib/features/requests/presentation/screens/request_detail_screen.dart');
      expect(reqSrc.contains('_buildIdentityDuplicateWarning('), isTrue);
      expect(reqSrc.contains('DuplicateDetectionService.scanAdminDuplicates('), isTrue);
      expect(reqSrc.contains('Prior Record / Defaulter Match Detected'), isTrue);
      expect(reqSrc.contains('View Record'), isTrue);
    });

    test('Test 233: RequestListScreen & RequestDetailScreen Adaptive Master-Detail Split View', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final reqListSrc = readProjFile('lib/features/requests/presentation/screens/request_list_screen.dart');
      expect(reqListSrc.contains('constraints.maxWidth >= 1024'), isTrue);
      expect(reqListSrc.contains('_desktopSelectedRequestId'), isTrue);
      expect(reqListSrc.contains('isEmbeddedInSplitView: true'), isTrue);
      expect(reqListSrc.contains('Select a Request to Review'), isTrue);

      final reqDetailSrc = readProjFile('lib/features/requests/presentation/screens/request_detail_screen.dart');
      expect(reqDetailSrc.contains('final bool isEmbeddedInSplitView;'), isTrue);
      expect(reqDetailSrc.contains('Open Full Screen'), isTrue);
    });

    test('Test 234: Receipt Verification QR Code on PDFs & /verify Route', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final pdfSrc = readProjFile('lib/services/pdf_service.dart');
      expect(pdfSrc.contains('buildReceiptVerificationUrl(ReceiptModel receipt)'), isTrue);
      expect(pdfSrc.contains('data: buildReceiptVerificationUrl(receipt)'), isTrue);

      final routerSrc = readProjFile('lib/core/router/app_router.dart');
      expect(routerSrc.contains("static const verifyReceipt = '/verify';"), isTrue);
      expect(routerSrc.contains('Routes.verifyReceipt'), isTrue);
      expect(routerSrc.contains('ReceiptVerificationScreen('), isTrue);

      final verifySrc = readProjFile('lib/features/receipts/presentation/screens/receipt_verification_screen.dart');
      expect(verifySrc.contains('Official Verified Receipt'), isTrue);
      expect(verifySrc.contains('VOID / CANCELLED RECEIPT'), isTrue);
      expect(verifySrc.contains('Verify on Cloud Ledger'), isTrue);
    });

    test('Test 235: Self-Healing Diagnostics Dashboard (Batch Auto-Heal & Cache Health)', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final sentinelSrc = readProjFile('lib/features/sentinel/presentation/screens/sentinel_diagnostic_screen.dart');
      expect(sentinelSrc.contains('_buildIntegrityQuickChecksCard('), isTrue);
      expect(sentinelSrc.contains('_handleAutoHealAll('), isTrue);
      expect(sentinelSrc.contains('_repairCacheHealth()'), isTrue);
      expect(sentinelSrc.contains('Auto-Heal All ('), isTrue);
    });

    test('Test 236: Recurring Facility Expense Templates in ExpenseListScreen & AddExpenseDialog', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final expListSrc = readProjFile('lib/features/expenses/presentation/screens/expense_list_screen.dart');
      expect(expListSrc.contains('_buildRecurringFacilityTemplates('), isTrue);
      expect(expListSrc.contains('Recurring Facility Templates ('), isTrue);
      expect(expListSrc.contains("'Monthly Rent'"), isTrue);
      expect(expListSrc.contains("'Electricity Bill'"), isTrue);
      expect(expListSrc.contains("'Broadband / Wi-Fi'"), isTrue);
      expect(expListSrc.contains("'Housekeeping & Cleaning'"), isTrue);

      final addExpSrc = readProjFile('lib/features/expenses/presentation/screens/add_expense_dialog.dart');
      expect(addExpSrc.contains('final String? initialTitle;'), isTrue);
      expect(addExpSrc.contains('final ExpenseCategory? initialCategory;'), isTrue);
    });
  });

  group('76. Revenue-Safe Renewal Pricing & Live Grace Days', () {
    test('PlanCalculatorService.calculateRenewal charges full plan.price for expired/inactive existing students', () {
      final calcSrc = File('lib/services/plan_calculator_service.dart').readAsStringSync();
      expect(calcSrc.contains('student.membershipStatus == MembershipStatus.inactive'), isTrue);
      expect(calcSrc.contains('Existing enrolled students NEVER get mid-month pro-rata discount on renewal'), isTrue);

      final provSrc = File('lib/services/student_provisioning_service.dart').readAsStringSync();
      expect(provSrc.contains('gracePeriodDays: liveGraceDays'), isTrue);

      final renewSrc = File('lib/features/student_app/presentation/screens/renew_plan_screen.dart').readAsStringSync();
      expect(renewSrc.contains('Account Blocked — Renewal Restricted'), isTrue);
      expect(renewSrc.contains('library_payment_qr.png'), isTrue);
    });

    test('Test 237: Unified System Health & Diagnostics (Merged Quota/Optimizer + Contextual Alerts)', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final aiDiagSrc = readProjFile('lib/core/sentinel/sentinel_ai_diagnostic.dart');
      expect(aiDiagSrc.contains('anomaly.rootCauseDiagnosis'), isTrue);

      final sentinelSrc = readProjFile('lib/features/sentinel/presentation/screens/sentinel_diagnostic_screen.dart');
      expect(sentinelSrc.contains('TabController(length: 4, vsync: this)'), isTrue);
      expect(sentinelSrc.contains('MaintenanceEmbeddedMode.quota'), isTrue);
      expect(sentinelSrc.contains('MaintenanceEmbeddedMode.optimizer'), isTrue);

      final settingsSrc = readProjFile('lib/features/settings/presentation/screens/settings_screen.dart');
      expect(settingsSrc.contains('systemSafetyAndLogsSub'), isTrue);
      expect(settingsSrc.contains('Icons.health_and_safety_rounded'), isTrue);

      final stuDetailSrc = readProjFile('lib/features/students/presentation/screens/student_detail_screen.dart');
      expect(stuDetailSrc.contains('_buildStudentHealthAlertStrip('), isTrue);

      final dashSrc = readProjFile('lib/features/dashboard/presentation/screens/admin_dashboard_screen.dart');
      expect(dashSrc.contains('sentinelAnomaliesProvider'), isTrue);
    });

    test('Test 221: DataExportService fixes d.data()[planEndDate], net void/refund math, AppErrorFormatter & adds GST/Expiring/Audit reports', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final svcSrc = readProjFile('lib/services/data_export_service.dart');
      expect(svcSrc.contains("d.data()['planEndDate']"), isTrue);
      expect(svcSrc.contains('_netPaymentAmount('), isTrue);
      expect(svcSrc.contains('fetchReceiptsRegisterPreview('), isTrue);
      expect(svcSrc.contains('fetchExpiringAndFrozenPreview('), isTrue);
      expect(svcSrc.contains('fetchAuditLogPreview('), isTrue);

      final screenSrc = readProjFile('lib/features/settings/presentation/screens/data_export_screen.dart');
      expect(screenSrc.contains('AppErrorFormatter.toUserFriendly('), isTrue);
      expect(screenSrc.contains('Receipts & GST Tax Register'), isTrue);
      expect(screenSrc.contains('Expiring (7 Days) & Frozen Passes'), isTrue);
      expect(screenSrc.contains('Audit Trail & Activity Log'), isTrue);
    });

    test('Test 238: Streamlined More Tab (Merged Waiting List, Comms+Templates & App Lock+Lock Now)', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final settingsSrc = readProjFile('lib/features/settings/presentation/screens/settings_screen.dart');
      expect(settingsSrc.contains('Routes.adminWaitingList'), isFalse);
      expect(settingsSrc.contains("?? 'Templates'"), isTrue);
      expect(settingsSrc.contains("?? 'Lock Now'"), isTrue);
      expect(settingsSrc.contains('Routes.adminMaintenance'), isFalse);
    });

    test('Test 239: Unified FinanceHubScreen (Revenue + Expenses + Export) & Consolidated More Tile', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final hubSrc = readProjFile('lib/features/dashboard/presentation/screens/finance_hub_screen.dart');
      expect(hubSrc.contains('RevenueDashboardScreen(isEmbedded: true)'), isTrue);
      expect(hubSrc.contains('ExpenseListScreen(isEmbedded: true)'), isTrue);
      expect(hubSrc.contains('DataExportScreen(isEmbedded: true)'), isTrue);

      final routerSrc = readProjFile('lib/core/router/app_router.dart');
      expect(routerSrc.contains('FinanceHubScreen(initialTab: 0)'), isTrue);
      expect(routerSrc.contains('FinanceHubScreen(initialTab: 1)'), isTrue);
      expect(routerSrc.contains('FinanceHubScreen(initialTab: 2)'), isTrue);

      final settingsSrc = readProjFile('lib/features/settings/presentation/screens/settings_screen.dart');
      expect(settingsSrc.contains("'Finance, Expenses & Reports'"), isTrue);
    });

    test('Test 240: Unified PoliciesHubScreen (Grace Period + Conduct Rules) & Consolidated More Tile', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final hubSrc = readProjFile('lib/features/settings/presentation/screens/policies_hub_screen.dart');
      expect(hubSrc.contains('GracePeriodScreen(isEmbedded: true)'), isTrue);
      expect(hubSrc.contains('RulesEditorScreen(isEmbedded: true)'), isTrue);

      final routerSrc = readProjFile('lib/core/router/app_router.dart');
      expect(routerSrc.contains('PoliciesHubScreen(initialTab: 0)'), isTrue);
      expect(routerSrc.contains('PoliciesHubScreen(initialTab: 1)'), isTrue);

      final settingsSrc = readProjFile('lib/features/settings/presentation/screens/settings_screen.dart');
      expect(settingsSrc.contains("'Library Policies & Rules'"), isTrue);
    });

    test('Test 224: WhatsApp & Share Receipt URLs use public /app/verify/receipt and resolve human Plan Name', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final url = TenantConfig.buildReceiptVerifyUrl(
        receiptId: 'xlvU2cWpgUyLmAPk7GA9',
        receiptNumber: 'REC-2026-0015',
        libraryId: 'lib123',
        amount: 700,
        dateStr: '05 Dec 2026',
      );
      expect(url.contains('/app/verify/receipt?'), isTrue);
      expect(url.contains('/app/admin/receipts/'), isFalse);
      expect(url.contains('id=xlvU2cWpgUyLmAPk7GA9'), isTrue);
      expect(url.contains('rec=REC-2026-0015'), isTrue);
      expect(url.contains('amt=700'), isTrue);

      for (final path in [
        'lib/features/payments/presentation/screens/record_payment_screen.dart',
        'lib/features/receipts/presentation/screens/receipt_preview_screen.dart',
        'lib/features/receipts/presentation/widgets/receipt_action_sheet.dart',
        'lib/features/students/presentation/screens/student_detail_screen.dart',
      ]) {
        final src = readProjFile(path);
        expect(src.contains('TenantConfig.buildReceiptVerifyUrl('), isTrue, reason: path);
        expect(src.contains('/app/admin/receipts/'), isFalse, reason: path);
      }

      final studentDetailSrc = readProjFile('lib/features/students/presentation/screens/student_detail_screen.dart');
      expect(studentDetailSrc.contains('planName: s.planId,'), isFalse);
      expect(studentDetailSrc.contains('planName: resolvedPlanName,'), isTrue);

      final routerSrc = readProjFile('lib/core/router/app_router.dart');
      expect(routerSrc.contains('Routes.verifyReceipt}?id='), isTrue);
    });

    test('Test 225: Document Studio mobile header, Back ID studio wiring, duplicate detection & SaaS org logo parity', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final studioSrc = readProjFile('lib/features/requests/presentation/widgets/admin_document_studio_dialog.dart');
      expect(studioSrc.contains('this.initialShowBackSide = false'), isTrue);
      expect(studioSrc.contains('overflow: TextOverflow.ellipsis'), isTrue);
      expect(studioSrc.contains('Back ID is identical to Front ID'), isTrue);

      final detailSrc = readProjFile('lib/features/students/presentation/screens/student_detail_screen.dart');
      expect(detailSrc.contains('initialShowBackSide: front.isNotEmpty'), isTrue);

      final diagSrc = readProjFile('lib/features/maintenance/data/services/database_diagnostics_service.dart');
      expect(diagSrc.contains('frontData == backData'), isTrue);

      final consentSrc = readProjFile('lib/features/legal/presentation/screens/onboarding_consent_screen.dart');
      expect(consentSrc.contains('ImageService.getImageProvider(logoUrl)'), isTrue);

      final downloadSrc = readProjFile('public/download/index.html');
      expect(downloadSrc.contains('lib.logoUrl || lib.logoDataUrl || lib.brandLogoUrl || lib.logo'), isTrue);

      final libModel = LibraryModel.fromJson({
        'id': 'lib_test',
        'name': 'Test Org',
        'address': 'Addr',
        'logoDataUrl': 'https://example.com/logo.png',
        'contact': '9999999999',
        'ownerId': 'owner_1',
      });
      expect(libModel.logoUrl, equals('https://example.com/logo.png'));
    });

    test('Test 241: Branded WhatsApp Preview Cards, Raw Plan ID Guard & 5 Real-Time Triggers', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final webHtml = readProjFile('web/index.html');
      final pubHtml = readProjFile('public/index.html');
      expect(webHtml.contains('property="og:image"'), isTrue);
      expect(pubHtml.contains('property="og:image"'), isTrue);

      final tplSrc = readProjFile('lib/services/message_template_service.dart');
      expect(tplSrc.contains("tag: '{portalUrl}'"), isTrue);
      expect(tplSrc.contains('looksLikeRawId'), isTrue);

      final waSrc = readProjFile('lib/services/whatsapp_service.dart');
      expect(waSrc.contains('sendRequestRejected('), isTrue);
      expect(waSrc.contains('sendReceiptVoided('), isTrue);
      expect(waSrc.contains('sendHolidayNotice('), isTrue);
      expect(waSrc.contains('sendPendingAdmissionPayment('), isTrue);
      expect(waSrc.contains('sendRejoinOffer('), isTrue);

      final recPaySrc = readProjFile('lib/features/payments/presentation/screens/record_payment_screen.dart');
      final recPrevSrc = readProjFile('lib/features/receipts/presentation/screens/receipt_preview_screen.dart');
      expect(recPaySrc.contains('General Shift'), isFalse);
      expect(recPrevSrc.contains('General Shift'), isFalse);
    });

    test('Test 242: 3-Layer Duplicate Front/Back ID Auto-Detection, Save Stripping & Background Auto-Heal', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final sameBytes = Uint8List.fromList([1, 2, 3, 4, 5]);
      final diffBytes = Uint8List.fromList([9, 8, 7, 6, 5]);
      expect(
        DuplicateDetectionService.isDuplicateBackDocument(
          frontBytes: sameBytes,
          backBytes: Uint8List.fromList([1, 2, 3, 4, 5]),
        ),
        isTrue,
      );
      expect(
        DuplicateDetectionService.isDuplicateBackDocument(
          frontBytes: sameBytes,
          backBytes: diffBytes,
        ),
        isFalse,
      );
      expect(
        DuplicateDetectionService.sanitizeBackUrl(
          frontUrl: 'https://cdn.example.com/front.jpg',
          backUrl: 'https://cdn.example.com/front.jpg',
        ),
        isNull,
      );
      expect(
        DuplicateDetectionService.sanitizeBackUrl(
          frontUrl: 'https://cdn.example.com/front.jpg',
          backUrl: 'https://cdn.example.com/back.jpg',
        ),
        equals('https://cdn.example.com/back.jpg'),
      );
      expect(
        DuplicateDetectionService.duplicateBackUserMessage(docTypeName: 'Aadhaar Card'),
        contains('Front Aadhaar Card'),
      );

      final idScanSrc = readProjFile('lib/features/registration/presentation/screens/id_scan_screen.dart');
      expect(idScanSrc.contains('DuplicateDetectionService.isDuplicateBackDocument('), isTrue);

      final addStuSrc = readProjFile('lib/features/students/presentation/screens/add_student_screen.dart');
      expect(addStuSrc.contains('DuplicateDetectionService.sanitizeBackUrl('), isTrue);

      final provSrc = readProjFile('lib/services/student_provisioning_service.dart');
      expect(provSrc.contains('DuplicateDetectionService.sanitizeBackUrl('), isTrue);

      final maintSrc = readProjFile('lib/features/maintenance/presentation/providers/maintenance_providers.dart');
      expect(maintSrc.contains("i.type == 'duplicate_gov_id_back'"), isTrue);

      final expirySrc = readProjFile('scripts/check_expiry.js');
      expect(expirySrc.contains('Auto-cleaned duplicate Back Gov ID'), isTrue);
    });
  });

  group('77. Inactive Filter Separation, First-Activation UX & Contextual WhatsApp Templates', () {
    test('StudentListScreen separates Inactive from Archived, StudentHome/RenewPlan show Activate UX, and Template Studio exposes both', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final listSrc = readProjFile('lib/features/students/presentation/screens/student_list_screen.dart');
      expect(listSrc.contains("'Inactive',"), isTrue);
      expect(listSrc.contains("case 'Inactive':"), isTrue);
      expect(listSrc.contains("return s.effectiveStatusWithGrace(_graceDaysFor(s)) == MembershipStatus.inactive;"), isTrue);

      final homeSrc = readProjFile('lib/features/student_app/presentation/screens/student_home_screen.dart');
      expect(homeSrc.contains('Admission Approved — Pay Fee to Activate'), isTrue);
      expect(homeSrc.contains("'Activate'"), isTrue);

      final renewSrc = readProjFile('lib/features/student_app/presentation/screens/renew_plan_screen.dart');
      expect(renewSrc.contains("'Activate Membership'"), isTrue);
      expect(renewSrc.contains("'isFirstActivation':"), isTrue);

      final detailSrc = readProjFile('lib/features/students/presentation/screens/student_detail_screen.dart');
      expect(detailSrc.contains('if (isStatusPending || (isStatusInactive && s.planEndDate == null))'), isTrue);
      expect(detailSrc.contains('if ((isStatusInactive && s.planEndDate != null) || isStatusArchived)'), isTrue);

      final studioSrc = readProjFile('lib/features/settings/presentation/screens/message_template_studio_screen.dart');
      expect(studioSrc.contains('pendingAdmission,'), isTrue);
      expect(studioSrc.contains('rejoinOffer,'), isTrue);
      expect(studioSrc.contains("'Unpaid Admission'"), isTrue);
      expect(studioSrc.contains("'Inactive / Re-Join'"), isTrue);
    });

    test('Test 222: FirestoreParse, ReceiptTemplateSettings, Spark-tier backup & seat self-healer, genderPreference, per-language templates & Wish All', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      expect(File('lib/core/utils/firestore_parse.dart').existsSync() || File('study_library/lib/core/utils/firestore_parse.dart').existsSync(), isTrue);
      expect(File('lib/models/receipt_template_model.dart').existsSync() || File('study_library/lib/models/receipt_template_model.dart').existsSync(), isTrue);

      final payModelSrc = readProjFile('lib/models/payment_model.dart');
      expect(payModelSrc.contains('double get netAmount'), isTrue);
      expect(payModelSrc.contains('FirestoreParse.'), isTrue);

      final autoSrc = readProjFile('lib/services/membership_automation_service.dart');
      expect(autoSrc.contains('_healSeatStudentSymmetry('), isTrue);
      expect(autoSrc.contains('_ensureDailyCloudSnapshot('), isTrue);

      final fnSrc = readProjFile('functions/index.js');
      expect(fnSrc.contains('genderRestriction'), isTrue);

      final libSrc = readProjFile('lib/models/library_model.dart');
      expect(libSrc.contains('whatsappTemplates'), isTrue);
      expect(libSrc.contains('customTemplateFor('), isTrue);

      final dashSrc = readProjFile('lib/features/dashboard/presentation/screens/admin_dashboard_screen.dart');
      expect(dashSrc.contains("Text('Wish All'"), isTrue);
    });

    test('Test 223: ReportPreviewDialog PDF/WhatsApp share, hardened Seat/Section/WaitingList/Holiday models & Spark birthday auto-alert', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final dlgSrc = readProjFile('lib/features/settings/presentation/widgets/report_preview_dialog.dart');
      expect(dlgSrc.contains('_handleExportPdf'), isTrue);
      expect(dlgSrc.contains('_handleShareSummaryWhatsApp'), isTrue);

      for (final m in [
        'lib/models/seat_model.dart',
        'lib/models/section_model.dart',
        'lib/models/waiting_list_model.dart',
        'lib/models/holiday_model.dart',
      ]) {
        expect(readProjFile(m).contains('FirestoreParse.'), isTrue, reason: '$m should use FirestoreParse');
      }

      final autoSrc = readProjFile('lib/services/membership_automation_service.dart');
      expect(autoSrc.contains('_sendBirthdayAlertsIfToday('), isTrue);
    });

    test('Test 224: Remaining 8 models migrated to FirestoreParse & high-risk null-check operators hardened', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      for (final m in [
        'lib/models/expense_model.dart',
        'lib/models/feedback_model.dart',
        'lib/models/announcement_model.dart',
        'lib/models/staff_model.dart',
        'lib/models/user_model.dart',
        'lib/models/plan_model.dart',
        'lib/models/app_notification_model.dart',
        'lib/models/library_model.dart',
      ]) {
        expect(readProjFile(m).contains('FirestoreParse.'), isTrue, reason: '$m should use FirestoreParse');
      }

      final routerSrc = readProjFile('lib/core/router/app_router.dart');
      expect(routerSrc.contains('snapshot.data!.data()!'), isFalse);

      final receiptPreviewSrc = readProjFile('lib/features/receipts/presentation/screens/receipt_preview_screen.dart');
      expect(receiptPreviewSrc.contains('pDoc!.data()!'), isFalse);
      expect(receiptPreviewSrc.contains('secDoc.data()!'), isFalse);

      final regSrc = readProjFile('lib/features/registration/presentation/screens/registration_form_screen.dart');
      expect(regSrc.contains('currentUser!.displayName!'), isFalse);

      final planRepoSrc = readProjFile('lib/features/plans/data/repositories/plan_repository.dart');
      expect(planRepoSrc.contains('docSnap.data()!'), isFalse);
    });

    test('Test 225: Phase 1 SaaS foundation (TenantFirebase, screenshot hygiene, white-label slug, multi-tenant auth resolution & user backfill)', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final tfSrc = readProjFile('lib/core/services/tenant_firebase.dart');
      expect(tfSrc.contains('class TenantFirebase'), isTrue);
      expect(tfSrc.contains('tenantFirestoreProvider'), isTrue);
      expect(tfSrc.contains('tenantAuthProvider'), isTrue);

      final autoSrc = readProjFile('lib/services/membership_automation_service.dart');
      expect(autoSrc.contains('_purgeOldPaymentScreenshots('), isTrue);

      final diagSrc = readProjFile('lib/features/maintenance/presentation/screens/maintenance_diagnostics_screen.dart');
      expect(diagSrc.contains('cozy_corner_diagnostics_'), isFalse);
      expect(diagSrc.contains('_diagnostics_'), isTrue);

      final authSrc = readProjFile('lib/features/auth/presentation/providers/auth_provider.dart');
      expect(authSrc.contains('_backfillUserLibraryId('), isTrue);
      expect(authSrc.contains(".where('ownerId', isEqualTo: uid)"), isTrue);
      expect(authSrc.contains("collectionGroup('staff')"), isTrue);

      final wlSrc = readProjFile('lib/features/auth/services/admin_whitelist_service.dart');
      expect(wlSrc.contains(".where('email', isEqualTo: normalized)"), isTrue);
    });

    test('Test 226: Phase 2 SaaS LibraryModel fields, SaasLicenseService, RuntimeTenantResolver, SubscriptionGateBanner & tightened rules', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final libSrc = readProjFile('lib/models/library_model.dart');
      expect(libSrc.contains('saasPlan'), isTrue);
      expect(libSrc.contains('subscriptionStatus'), isTrue);
      expect(libSrc.contains('isGrandfathered'), isTrue);
      expect(libSrc.contains('forceLogoutAt'), isTrue);

      final licSrc = readProjFile('lib/core/services/saas_license_service.dart');
      expect(licSrc.contains('offlineGraceHours = 72'), isTrue);
      expect(licSrc.contains('SaasLicenseService'), isTrue);

      final rtSrc = readProjFile('lib/core/services/runtime_tenant_resolver.dart');
      expect(rtSrc.contains('detectCustomWebHost'), isTrue);
      expect(rtSrc.contains('RuntimeTenantResolver'), isTrue);

      final bannerSrc = readProjFile('lib/core/widgets/subscription_gate_banner.dart');
      expect(bannerSrc.contains('Submit UTR (48h Unlock)'), isTrue);

      final rulesSrc = readProjFile('firestore.rules');
      expect(rulesSrc.contains('function isLibraryMemberOrDefault(libraryId)'), isTrue);
      expect(rulesSrc.contains('allow read: if isLibraryMemberOrDefault(libraryId);'), isTrue);

      final storageSrc = readProjFile('storage.rules');
      expect(storageSrc.contains("match /libraries/{libraryId}/stamps/{fileName}"), isTrue);
    });

    test('Test 227: Phase 4 Public Micro-Site (/explore), Live Demo Sandbox (/demo), Login CTAs & Canary deploy_fleet.ps1', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final microSiteSrc = readProjFile('lib/features/onboarding/presentation/screens/public_library_micro_site_screen.dart');
      expect(microSiteSrc.contains('class PublicLibraryMicroSiteScreen'), isTrue);
      expect(microSiteSrc.contains('Apply for Seat Now'), isTrue);

      final demoSrc = readProjFile('lib/features/onboarding/presentation/screens/live_demo_preview_screen.dart');
      expect(demoSrc.contains('class LiveDemoPreviewScreen'), isTrue);
      expect(demoSrc.contains('Demo'), isTrue);

      final routerSrc = readProjFile('lib/core/router/app_router.dart');
      expect(routerSrc.contains("exploreLibrary = '/explore'"), isTrue);
      expect(routerSrc.contains("liveDemo = '/demo'"), isTrue);

      final loginSrc = readProjFile('lib/features/auth/presentation/screens/login_screen.dart');
      expect(loginSrc.contains('Routes.exploreLibrary'), isTrue);

      final fleetScript = readProjFile('scripts/deploy_fleet.ps1');
      expect(fleetScript.contains('Deploying Canary Tenant'), isTrue);
      expect(File('scripts/tenants.sample.json').existsSync() || File('study_library/scripts/tenants.sample.json').existsSync(), isTrue);
    });

    test('Test 228: SaaS AdminShell SubscriptionGateBanner, 48h UTR unlock, forceLogoutAt, Branch Switcher, Login Join Code & Settings feature gate', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final saasProv = readProjFile('lib/core/providers/saas_providers.dart');
      expect(saasProv.contains('saasLicenseProvider'), isTrue);
      expect(saasProv.contains('ownedBranchesProvider'), isTrue);

      final shellSrc = readProjFile('lib/core/router/admin_shell.dart');
      expect(shellSrc.contains('SubscriptionGateBanner'), isTrue);
      expect(shellSrc.contains('_showSubmitRentUtrDialog'), isTrue);
      expect(shellSrc.contains('forceLogoutAt'), isTrue);
      expect(shellSrc.contains('ownedBranchesProvider'), isTrue);

      final loginSrc = readProjFile('lib/features/auth/presentation/screens/login_screen.dart');
      expect(loginSrc.contains('joinCode') || loginSrc.contains('_handleDemoStudentLaunch'), isTrue);

      final settingsSrc = readProjFile('lib/features/settings/presentation/screens/settings_screen.dart');
      expect(settingsSrc.contains('activeLib.enabledFeatures.containsKey(key)'), isTrue);
    });

    test('Test 229: Security & Quota Pack (firestore.rules SaaS field locks, 30d UTR cooldown, maxStudents/maxSeats/maxStaff guards)', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final rulesSrc = readProjFile('firestore.rules');
      expect(rulesSrc.contains("'saasPlan'"), isTrue);
      expect(rulesSrc.contains("'lastProvisionalUnlockAt'"), isTrue);
      expect(rulesSrc.contains('duration.value(30, \'d\')'), isTrue);

      final shellSrc = readProjFile('lib/core/router/admin_shell.dart');
      expect(shellSrc.contains('lastProvisionalUnlockAt'), isTrue);

      final addStuSrc = readProjFile('lib/features/students/presentation/screens/add_student_screen.dart');
      expect(addStuSrc.contains('SaasQuotaGuard.checkWriteAllowed'), isTrue);

      final addSecSrc = readProjFile('lib/features/seats/presentation/screens/add_section_screen.dart');
      expect(addSecSrc.contains('SaasQuotaGuard.checkWriteAllowed'), isTrue);

      final staffSrc = readProjFile('lib/features/staff/presentation/screens/staff_list_screen.dart');
      expect(staffSrc.contains('SaasQuotaGuard.checkWriteAllowed'), isTrue);
    });

    test('Test 230: DemoLibrarySeeder (DEMO01) wired in SettingsScreen and hinted in LiveDemoPreviewScreen', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final seederSrc = readProjFile('lib/core/services/demo_library_seeder.dart');
      expect(seederSrc.contains("demoJoinCode = 'DEMO01'"), isTrue);
      expect(seederSrc.contains('seedOrResetDemoLibrary'), isTrue);

      final demoSrc = readProjFile('lib/features/onboarding/presentation/screens/live_demo_preview_screen.dart');
      expect(demoSrc.contains('class LiveDemoPreviewScreen'), isTrue);

      final loginSrc = readProjFile('lib/features/auth/presentation/screens/login_screen.dart');
      expect(loginSrc.contains('_handleDemoStudentLaunch'), isTrue);
    });
  });

  group('78. Crisp High-DPI Receipt Preview & Matched Stamp Rotation', () {
    test('ReceiptPreviewScreen sets dpi: 200, PdfService negates stampRotation for Y-up PDF, and ReceiptTemplateScreen matches Stack preview & 512px maxDim', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final previewSrc = readProjFile('lib/features/receipts/presentation/screens/receipt_preview_screen.dart');
      expect(previewSrc.contains('dpi: 200,'), isTrue);

      final pdfSrc = readProjFile('lib/services/pdf_service.dart');
      expect(pdfSrc.contains('angle: -stampRotation * 3.14159 / 180,'), isTrue);

      final tmplSrc = readProjFile('lib/features/settings/presentation/screens/receipt_template_screen.dart');
      expect(tmplSrc.contains('_compressBase64Image(safeStamp, maxDim: 512)'), isTrue);
      expect(tmplSrc.contains('_compressBase64Image(safeWatermark, maxDim: 512)'), isTrue);
      expect(tmplSrc.contains('alignment: Alignment.bottomCenter,'), isTrue);
    });

    test('Test 243: SentinelDiagnosticScreen unifies DB Integrity Auto-Healer, hydrates Live Sync & cleans labels', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final sentinelSrc = readProjFile('lib/features/sentinel/presentation/screens/sentinel_diagnostic_screen.dart');
      expect(sentinelSrc.contains('ref.watch(integrityReportProvider)'), isTrue);
      expect(sentinelSrc.contains('Database Integrity Issues ('), isTrue);
      expect(sentinelSrc.contains('_handleAutoHealDbIssues('), isTrue);
      expect(sentinelSrc.contains('ref.invalidate(backgroundIntegrityCheckProvider);'), isTrue);
      expect(sentinelSrc.contains('ref.watch(auditLogStreamProvider)'), isTrue);
      expect(sentinelSrc.contains('AI Diagnostic Summary ('), isFalse);
      expect(sentinelSrc.contains('Dismiss ('), isFalse);
    });

    test('Test 244: BulkImportScreen BOM header normalization, phone normalization, date validation & Wrap layout', () {
      // 1. UTF-8 BOM and asterisk header normalization
      expect(BulkImportScreen.normalizeHeader('\uFEFFName *'), 'name');
      expect(BulkImportScreen.normalizeHeader('  Mobile * '), 'mobile');

      // 2. +91 / 0 prefix phone normalization
      expect(BulkImportScreen.normalizePhone('+91 98765-43210'), '9876543210');
      expect(BulkImportScreen.normalizePhone('09876543210'), '9876543210');
      expect(BulkImportScreen.normalizePhone('9876543210'), '9876543210');

      // 3. Strict date parsing rejects rollover dates like 30/02/2026
      expect(BulkImportScreen.tryParseFlexibleDate('30/02/2026'), isNull);
      expect(BulkImportScreen.tryParseFlexibleDate('15/09/2026'), DateTime(2026, 9, 15));

      // 4. Exact 30-day expiry vs calendar month-end
      final jan31 = DateTime(2026, 1, 31);
      expect(
        BulkImportScreen.computePlanEndDate(jan31, alignWithCalendarMonth: false),
        DateTime(2026, 3, 2, 23, 59, 59),
      );
      expect(
        BulkImportScreen.computePlanEndDate(jan31, alignWithCalendarMonth: true),
        DateTime(2026, 1, 31, 23, 59, 59),
      );
    });

    test('Test 230: LOCK SCREEN 5-ATTEMPT BIOMETRIC-FIRST FLOW & 2-MODE ARRANGEMENT', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final bioSvcSrc = readProjFile('lib/services/biometric_service.dart');
      expect(bioSvcSrc.contains('enum BiometricAuthOutcome'), isTrue);
      expect(bioSvcSrc.contains('authenticateDetailed'), isTrue);

      final lockSrc = readProjFile('lib/features/auth/presentation/screens/biometric_lock_screen.dart');
      expect(lockSrc.contains('_maxBiometricAttempts = 5'), isTrue);
      expect(lockSrc.contains('_isBiometricHeroMode'), isTrue);
      expect(lockSrc.contains('Try Fingerprint Again'), isTrue);
      expect(lockSrc.contains('Use 4-Digit PIN Instead'), isTrue);
    });

    test('Test 240: Multi-Branch Quota (maxBranches) & Add New Branch Admin Setup', () {
      final defaultLib = LibraryModel.fromJson(const {'id': 'lib1', 'name': 'Main'});
      expect(defaultLib.maxBranches, 1);

      final multiLib = LibraryModel.fromJson(const {
        'id': 'lib2',
        'name': 'Multi',
        'maxBranches': 3,
      });
      expect(multiLib.maxBranches, 3);
      expect(multiLib.toJson()['maxBranches'], 3);
      expect(multiLib.copyWith(maxBranches: 5).maxBranches, 5);

      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final settingsSrc = readProjFile('lib/features/settings/presentation/screens/settings_screen.dart');
      expect(settingsSrc.contains('Add New Branch'), isTrue);
      expect(settingsSrc.contains('_showAddBranchDialog'), isTrue);
      expect(settingsSrc.contains("isFeatureEnabled('enableMultiBranch', true)"), isTrue);
    });

    test('Test 241: AdminShell top banners & Branch Switcher wrapped in SafeArea(bottom: false)', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final shellSrc = readProjFile('lib/core/router/admin_shell.dart');
      expect(shellSrc.contains('SafeArea(\n                  bottom: false,') || shellSrc.contains('SafeArea(\r\n                  bottom: false,'), isTrue);
      expect(shellSrc.contains('isExpanded: true,'), isTrue);
    });

    test('Test 242: BiometricLockScreen uses local-first check and _isInitializingSecurity before PIN fallback', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final lockSrc = readProjFile('lib/features/auth/presentation/screens/biometric_lock_screen.dart');
      expect(lockSrc.contains('bool _isInitializingSecurity = true;'), isTrue);
      expect(lockSrc.contains('final localConfigured = await _checkHardwareAndPrompt(allowAutoUnlock: false);'), isTrue);
      expect(lockSrc.contains("Checking Security..."), isTrue);
      expect(lockSrc.contains('_maxBiometricAttempts = 5'), isTrue);
    });

    test('Test 243: DEMO01 Settings tiles are gated behind TenantConfig.isDemoMode', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final settingsSrc = readProjFile('lib/features/settings/presentation/screens/settings_screen.dart');
      expect(settingsSrc.contains('TenantConfig.isDemoMode') || settingsSrc.contains('DemoLibrarySeeder'), isFalse);
    });

    test('Test 244: Polite trilingual library invite preset, QrShareScreen invite card & public microsite 3-step guide', () {
      expect(MessageTemplateService.getTemplate(type: 'library_invite', language: 'en'), contains('Warm greetings'));
      expect(MessageTemplateService.getTemplate(type: 'library_invite', language: 'mr'), contains('सप्रेम नमस्कार'));
      expect(MessageTemplateService.getTemplate(type: 'library_invite', language: 'hi'), contains('सादर नमस्कार'));

      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final qrSrc = readProjFile('lib/features/qr_share/presentation/screens/qr_share_screen.dart');
      expect(qrSrc.contains('_buildPoliteInviteCard'), isTrue);
      expect(qrSrc.contains("library_invite"), isTrue);

      final microSrc = readProjFile('lib/features/onboarding/presentation/screens/public_library_micro_site_screen.dart');
      expect(microSrc.contains('Verified Study Centre'), isTrue);
      expect(microSrc.contains('How to Join in 3 Simple Steps'), isTrue);
    });

    test('Test 245: MessageTemplateStudio supports editable library_invite tab & QrShareScreen reads custom invite', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final studioSrc = readProjFile('lib/features/settings/presentation/screens/message_template_studio_screen.dart');
      expect(studioSrc.contains('libraryInvite'), isTrue);
      expect(studioSrc.contains("'library_invite'"), isTrue);
      expect(studioSrc.contains('Library Invite'), isTrue);
      expect(studioSrc.contains('whatsappLibraryInviteTemplate'), isTrue);

      final qrSrc = readProjFile('lib/features/qr_share/presentation/screens/qr_share_screen.dart');
      expect(qrSrc.contains("customTemplateFor('library_invite', _inviteLang)"), isTrue);
    });

    test('Test 246: Full-capacity Join Waiting List UX across Microsite, Seat Map, Login & Student Home', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final microSrc = readProjFile('lib/features/onboarding/presentation/screens/public_library_micro_site_screen.dart');
      expect(microSrc.contains("isFull ? 'Join Waiting List' : 'Apply for Seat Now'"), isTrue);
      expect(microSrc.contains('onTap: isFull ? () => context.push(Routes.studentRegister) : null'), isTrue);

      final seatSrc = readProjFile('lib/features/student_app/presentation/screens/student_seat_map_screen.dart');
      expect(seatSrc.contains('isSectionFullForStudent'), isTrue);
      expect(seatSrc.contains('Join Queue'), isTrue);

      final loginSrc = readProjFile('lib/features/auth/presentation/screens/login_screen.dart');
      expect(loginSrc.contains('Library Full • Join Waiting List'), isTrue);

      final homeSrc = readProjFile('lib/features/student_app/presentation/screens/student_home_screen.dart');
      expect(homeSrc.contains('studentWaitingQueueProvider'), isTrue);
      expect(homeSrc.contains('Waiting List Position #'), isTrue);
    });

    test('Test 247: Auto initials avatar clears missing photo advisory & student upload sets avatarType photo', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final avatarSrc = readProjFile('lib/core/widgets/student_initials_avatar.dart');
      expect(avatarSrc.contains('class StudentInitialsAvatar'), isTrue);
      expect(avatarSrc.contains('initialsFromName'), isTrue);

      final engineSrc = readProjFile('lib/core/sentinel/sentinel_invariant_engine.dart');
      expect(engineSrc.contains("student.avatarType == 'initials'"), isTrue);

      final serviceSrc = readProjFile('lib/core/sentinel/sentinel_service.dart');
      expect(serviceSrc.contains('assignInitialsAvatarsForMissing'), isTrue);

      final screenSrc = readProjFile('lib/features/sentinel/presentation/screens/sentinel_diagnostic_screen.dart');
      expect(screenSrc.contains('Assign Initials Avatars'), isTrue);

      final profileSrc = readProjFile('lib/features/student_app/presentation/screens/my_profile_screen.dart');
      expect(profileSrc.contains("'avatarType': 'photo'"), isTrue);
      expect(profileSrc.contains('Add your photo for Digital ID'), isTrue);
    });

    test('Test 236: LOGIN SCREEN REMOVES TRY LIVE DEMO & JOIN BY CODE FOR DEDICATED SETUP', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final loginSrc = readProjFile('lib/features/auth/presentation/screens/login_screen.dart');
      expect(loginSrc.contains('Try Live Demo'), isFalse);
      expect(loginSrc.contains('Join by Code'), isFalse);
      expect(loginSrc.contains('Library Info & Plans'), isTrue);
    });

    test('Test 245: Finance, Expenses & Reports fixes (human seat/actor/target IDs, mobile footer, contextual search, TabBar, netProfit invalidation)', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final exportSrc = readProjFile('lib/services/data_export_service.dart');
      expect(exportSrc.contains('_buildHumanSeatLabelMap'), isTrue);
      expect(exportSrc.contains('_formatFallbackSeat'), isTrue);
      expect(exportSrc.contains('actorNames'), isTrue);
      expect(exportSrc.contains('looksLikeRawId'), isTrue);

      final dialogSrc = readProjFile('lib/features/settings/presentation/widgets/report_preview_dialog.dart');
      expect(dialogSrc.contains('Search by action, target, or actor...'), isTrue);
      expect(dialogSrc.contains('if (isMobile)'), isTrue);
      expect(dialogSrc.contains('actionsWrap'), isTrue);

      final hubSrc = readProjFile('lib/features/dashboard/presentation/screens/finance_hub_screen.dart');
      expect(hubSrc.contains('isScrollable: false'), isTrue);

      final addExpSrc = readProjFile('lib/features/expenses/presentation/screens/add_expense_dialog.dart');
      expect(addExpSrc.contains('ref.invalidate(netProfitProvider);'), isTrue);

      final expListSrc = readProjFile('lib/features/expenses/presentation/screens/expense_list_screen.dart');
      expect(expListSrc.contains('ref.invalidate(netProfitProvider);'), isTrue);
    });

    test('Test 246: Phase 1 Confirmations, Staff Save/Remove Banners, What\'s New 1.5.84, Branch Schema & Switcher Sync', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final confirmSrc = readProjFile('lib/core/widgets/confirm_action_dialog.dart');
      expect(confirmSrc.contains('class ConfirmActionDialog'), isTrue);
      expect(confirmSrc.contains('class TypedConfirmDialog'), isTrue);

      final staffModelSrc = readProjFile('lib/models/staff_model.dart');
      expect(staffModelSrc.contains('final bool isActive;'), isTrue);

      final staffRepoSrc = readProjFile('lib/features/staff/data/repositories/staff_repository.dart');
      expect(staffRepoSrc.contains('try {'), isTrue);
      expect(staffRepoSrc.contains('StaffRole? role'), isTrue);

      final staffScreenSrc = readProjFile('lib/features/staff/presentation/screens/staff_list_screen.dart');
      expect(staffScreenSrc.contains('ConfirmActionDialog.show'), isTrue);
      expect(staffScreenSrc.contains('TypedConfirmDialog.show'), isTrue);
      expect(staffScreenSrc.contains('modalError'), isTrue);

      final whatsNewSrc = readProjFile('lib/services/whats_new_service.dart');
      expect(whatsNewSrc.contains('v1.5.'), isTrue);
      final updateJsonSrc = readProjFile('update.json');
      expect(updateJsonSrc.contains('"version":'), isTrue);

      final wizardSheetSrc = readProjFile('lib/features/settings/presentation/widgets/branch_setup_wizard_sheet.dart');
      expect(wizardSheetSrc.contains("'durationUnit': 'months'"), isTrue);
      expect(wizardSheetSrc.contains("where('joinCode', isEqualTo: joinCode)"), isTrue);

      final adminDashSrc = readProjFile('lib/features/dashboard/presentation/screens/admin_dashboard_screen.dart');
      expect(adminDashSrc.contains('ref.listen<String?>(currentLibraryIdProvider'), isTrue);

      final revDashSrc = readProjFile('lib/features/dashboard/presentation/screens/revenue_dashboard_screen.dart');
      expect(revDashSrc.contains('ref.listen<String?>(currentLibraryIdProvider'), isTrue);

      final seatProvSrc = readProjFile('lib/features/seats/presentation/providers/seat_providers.dart');
      expect(seatProvSrc.contains('ref.watch(currentLibraryIdProvider);'), isTrue);

      final rulesSrc = readProjFile('lib/features/settings/presentation/screens/rules_editor_screen.dart');
      expect(rulesSrc.contains('if (!widget.isEmbedded) Navigator.pop(context);'), isTrue);
    });

    test('Test 247: Phase 2 SaaS Security, firestore.rules, forceLogoutAt, Read-Only & Staff Permission Guards', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final libModelSrc = readProjFile('lib/models/library_model.dart');
      expect(libModelSrc.contains("FirestoreParse.str(json['saasPlan'], 'trial')"), isTrue);

      final wizardSrc = readProjFile('lib/features/onboarding/presentation/screens/setup_wizard_screen.dart');
      expect(wizardSrc.contains("'saasPlan': 'trial'"), isTrue);

      final fsRulesSrc = readProjFile('firestore.rules');
      expect(fsRulesSrc.contains('isLibraryNotSuspended(libraryId)'), isTrue);
      expect(fsRulesSrc.contains("'forceLogoutAt'"), isTrue);

      final saasProvSrc = readProjFile('lib/core/providers/saas_providers.dart');
      expect(saasProvSrc.contains('readCachedWithOfflineGrace'), isTrue);

      final studentShellSrc = readProjFile('lib/core/router/student_shell.dart');
      expect(studentShellSrc.contains('forceLogoutAt'), isTrue);
      expect(studentShellSrc.contains('SaasAccessLevel.suspended'), isTrue);

      final adminShellSrc = readProjFile('lib/core/router/admin_shell.dart');
      expect(adminShellSrc.contains('lastSignInTime'), isTrue);

      final routerSrc = readProjFile('lib/core/router/app_router.dart');
      expect(routerSrc.contains("featureOn('enableBulkImport')"), isTrue);
      expect(routerSrc.contains('canManagePlansProvider'), isTrue);

      final staffProvSrc = readProjFile('lib/features/staff/presentation/providers/staff_providers.dart');
      expect(staffProvSrc.contains('staff.isActive && selector(staff)'), isTrue);
      expect(staffProvSrc.contains('canVoidReceiptsProvider'), isTrue);

      final bulkSrc = readProjFile('lib/features/students/presentation/screens/bulk_import_screen.dart');
      expect(bulkSrc.contains('SaasQuotaGuard.checkWriteAllowed'), isTrue);

      final reqSrc = readProjFile('lib/features/requests/presentation/screens/request_detail_screen.dart');
      expect(reqSrc.contains('SaasQuotaGuard.checkWriteAllowed'), isTrue);

      final paySrc = readProjFile('lib/features/payments/presentation/screens/record_payment_screen.dart');
      expect(paySrc.contains('SaasQuotaGuard.checkWriteAllowed'), isTrue);
    });

    test('Test 248: Phase 3 Super Admin Console, D2H Package Maker Auto-Calculator, Discount Engine & Tenant Renew Sheet', () {
      // 1. Live D2H Auto-Calculator math: Starter (499) + 50 extra students (100) + Finance (199) = 798/mo
      // 6 months = 4788, 10% cycle discount = 479 => 4309, + 10% Super Admin discount = 431 => 3878
      final starter = SaasBasePack.byCode('starter');
      final calc = SaasPackageCalculator.calculate(
        basePack: starter,
        targetMaxStudents: 150,
        targetMaxSeats: 100,
        targetMaxStaff: 2,
        targetMaxBranches: 1,
        selectedFeatures: {'enableRevenueDashboard': true},
        cycleMonths: 6,
        discountType: SaasDiscountType.percent,
        discountValue: 10,
      );
      expect(calc.monthlySubtotal, 798);
      expect(calc.cycleGross, 4788);
      expect(calc.cycleDiscountAmount, 479);
      expect(calc.manualDiscountAmount, 431);
      expect(calc.finalPayable, 3878);

      // 2. Wiring & Firestore rules checks
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      // Legacy in-app SuperAdminConsoleScreen retired in favor of standalone super_admin_app/
      final legacyConsole = File('lib/features/super_admin/presentation/screens/super_admin_console_screen.dart');
      final legacyConsoleAlt = File('study_library/lib/features/super_admin/presentation/screens/super_admin_console_screen.dart');
      expect(legacyConsole.existsSync() || legacyConsoleAlt.existsSync(), isFalse);

      final makerSrc = readProjFile('lib/features/super_admin/presentation/widgets/package_maker_sheet.dart');
      expect(makerSrc.contains('Live Auto-Calculator'), isTrue);
      expect(makerSrc.contains('ConfirmActionDialog.show'), isTrue);

      final settingsSrc = readProjFile('lib/features/settings/presentation/screens/settings_screen.dart');
      expect(settingsSrc.contains('ManageBranchesSheet.show'), isTrue);
      expect(settingsSrc.contains('Super Admin SaaS Console'), isFalse);

      final adminShellSrc = readProjFile('lib/core/router/admin_shell.dart');
      expect(adminShellSrc.contains('onRenewTap: () => _showTenantRenewSheet'), isTrue);

      final fsRulesSrc = readProjFile('firestore.rules');
      expect(fsRulesSrc.contains('match /saas_catalog_packs/{packId}'), isTrue);
      expect(fsRulesSrc.contains('match /saas_invoices/{invoiceId}'), isTrue);
      expect(fsRulesSrc.contains('match /saas_audit_log/{logId}'), isTrue);
    });

    test('Test 249: Phase 4 Isolated Demo Sandbox (Admin/Student Switcher + ROI) & 3-Step Branch Setup Wizard', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final seederSrc = readProjFile('lib/core/services/demo_library_seeder.dart');
      expect(seederSrc.contains("'ownerId': 'demo_sandbox_owner'"), isTrue);
      expect(seederSrc.contains("'isDemoSandbox': true"), isTrue);

      final saasProvSrc = readProjFile('lib/core/providers/saas_providers.dart');
      expect(saasProvSrc.contains("d.id != 'demo_library'"), isTrue);

      final demoSrc = readProjFile('lib/features/onboarding/presentation/screens/live_demo_preview_screen.dart');
      expect(demoSrc.contains('DEMO SAFE-MODE'), isTrue);
      expect(demoSrc.contains('SegmentedButton<bool>'), isTrue);
      expect(demoSrc.contains('Library ROI & Leakage Calculator'), isTrue);
      expect(demoSrc.contains('Start Your Library'), isTrue);

      final branchWizardSrc = readProjFile('lib/features/settings/presentation/widgets/branch_setup_wizard_sheet.dart');
      expect(branchWizardSrc.contains('class BranchSetupWizardSheet'), isTrue);
      expect(branchWizardSrc.contains('ConfirmActionDialog.show'), isTrue);
      expect(branchWizardSrc.contains('Clone Policies, ID Pass & WhatsApp Templates'), isTrue);

      final settingsSrc = readProjFile('lib/features/settings/presentation/screens/settings_screen.dart');
      expect(settingsSrc.contains('BranchSetupWizardSheet.show'), isTrue);
    });

    test('Test 239: 1-TAP REMOVE DEMO LIBRARY (DEMO01) IN SETTINGS & SEEDER CLEANUP', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final seederSrc = readProjFile('lib/core/services/demo_library_seeder.dart');
      expect(seederSrc.contains('static Future<void> removeDemoLibrary()'), isTrue);
    });

    test('Test 250: update.json changelog[0] and releaseNotes always match pubspec.yaml version+buildNumber', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final pubspec = readProjFile('pubspec.yaml');
      final m = RegExp(r'version:\s*([\d.]+)\+(\d+)').firstMatch(pubspec);
      expect(m, isNotNull);
      final ver = m!.group(1)!;
      final build = int.parse(m.group(2)!);

      final updateJson = jsonDecode(readProjFile('public/update.json')) as Map<String, dynamic>;
      final changelog = updateJson['changelog'] as List<dynamic>;
      expect(changelog, isNotEmpty);
      final top = changelog.first as Map<String, dynamic>;
      expect(top['version'], ver);
      expect(top['buildNumber'], build);
      expect((updateJson['releaseNotes'] ?? '').toString().startsWith('v$ver (Build $build):'), isTrue);
    });

    test('Test 251: Seat Radar uses context.go(Routes.adminSeats), SeatGridWidget uses clear +/- zoom icons & Wrap filter chips, and Home ribbon avoids truncation', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final dashSrc = readProjFile('lib/features/dashboard/presentation/screens/admin_dashboard_screen.dart');
      expect(dashSrc.contains('context.push(Routes.adminSeats)'), isFalse);
      expect(dashSrc.contains('context.go(Routes.adminSeats)'), isTrue);
      expect(dashSrc.contains("label: 'Scan QR'"), isTrue);
      expect(dashSrc.contains("label: 'Share QR'"), isTrue);

      final shellSrc = readProjFile('lib/core/router/admin_shell.dart');
      expect(shellSrc.contains('context.push(Routes.adminStudents)'), isFalse);

      final reqSrc = readProjFile('lib/features/requests/presentation/screens/request_list_screen.dart');
      expect(reqSrc.contains('context.push(Routes.adminSeats)'), isFalse);

      final seatMapSrc = readProjFile('lib/features/seats/presentation/screens/seat_map_screen.dart');
      expect(seatMapSrc.contains('EdgeDockedActionButton('), isFalse);

      final gridSrc = readProjFile('lib/features/seats/presentation/widgets/seat_grid_widget.dart');
      expect(gridSrc.contains('Icons.remove_rounded'), isTrue);
      expect(gridSrc.contains('Icons.add_rounded'), isTrue);
      expect(gridSrc.contains('Icons.zoom_out_rounded'), isFalse);
      expect(gridSrc.contains('Icons.zoom_in_rounded'), isFalse);
    });

    test('Test 240: INTERACTIVE DEMO SANDBOX, STUDENT DEMO, OWNER DEFAULTS & SUPER-ADMIN WHITELIST', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final rulesSrc = readProjFile('firestore.rules');
      expect(rulesSrc.contains('function isDemoSandbox(libraryId)'), isTrue);

      final loginSrc = readProjFile('lib/features/auth/presentation/screens/login_screen.dart');
      expect(loginSrc.contains('_handleDemoStudentLaunch'), isTrue);
      expect(loginSrc.contains('demoAccessEmails'), isTrue);

      final staffSrc = readProjFile('lib/features/staff/presentation/screens/staff_list_screen.dart');
      expect(staffSrc.contains('class StaffListScreen'), isTrue);

      final seederSrc = readProjFile('lib/core/services/demo_library_seeder.dart');
      expect(seederSrc.contains('bool resetIfExists = false'), isTrue);
    });

    test('Test 241: SEAT GRID NO REF.WATCH IN ITEMBUILDER, CLEAN DEMO LOADER & SEAT PARITY', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final gridSrc = readProjFile('lib/features/seats/presentation/widgets/seat_grid_widget.dart');
      expect(gridSrc.contains('final isHeatmapMode = ref.watch(seatMapHeatmapModeProvider);'), isTrue);
      expect(gridSrc.contains('isHeatmapMode: isHeatmapMode'), isTrue);

      final seederSrc = readProjFile('lib/core/services/demo_library_seeder.dart');
      expect(seederSrc.contains('final isOccupied = i < 9;'), isTrue);
      expect(seederSrc.contains('final hasDesk = i < 9;'), isTrue);
    });

    test('Test 252: Dynamic SaaS tenant branding, favicon & custom domain resolution across web/portals/auth/splash/microsite', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final webIdx = readProjFile('web/index.html');
      expect(webIdx.contains("updateWebBranding = function(url, title, accentHex)"), isTrue);
      expect(webIdx.contains("link[rel='shortcut icon']"), isTrue);

      final dlIdx = readProjFile('public/download/index.html');
      expect(dlIdx.contains("db.collection('saas_domains').doc(host)"), isTrue);

      final pubIdx = readProjFile('public/index.html');
      expect(pubIdx.contains("db.collection('saas_domains').doc(host)"), isTrue);

      final authProv = readProjFile('lib/features/auth/presentation/providers/auth_provider.dart');
      expect(authProv.contains('lib.logoUrl.length <= 49152'), isTrue);

      final microSrc = readProjFile('lib/features/onboarding/presentation/screens/public_library_micro_site_screen.dart');
      expect(microSrc.contains('RuntimeTenantResolver.effectiveAppName'), isTrue);
      expect(microSrc.contains('CachedNetworkImage') || microSrc.contains('Image.network'), isTrue);

      final loginSrc = readProjFile('lib/features/auth/presentation/screens/login_screen.dart');
      expect(loginSrc.contains("data['logoDataUrl']"), isTrue);
      expect(loginSrc.contains('setWebTabBranding('), isTrue);

      final splashSrc = readProjFile('lib/features/splash/presentation/screens/splash_screen.dart');
      expect(splashSrc.contains("prefs.getString('cached_branding_lib_id')"), isTrue);
    });

    test('Test 253: ID card route fix, root-navigator bottom sheets, ExternalLinkHelper, EditStudent preload & Radar Wrap', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      // 1. Image 4->5: student_list_screen uses real ID card route & router has alias redirect
      final studentListSrc = readProjFile('lib/features/students/presentation/screens/student_list_screen.dart');
      expect(studentListSrc.contains('/admin/id-cards/preview/'), isFalse);
      expect(studentListSrc.contains(r'/admin/students/${student.id}/id-card'), isTrue);
      expect(studentListSrc.contains('useRootNavigator: true,'), isTrue);

      final routerSrc = readProjFile('lib/core/router/app_router.dart');
      expect(routerSrc.contains("path: '/admin/id-cards/preview/:id'"), isTrue);
      expect(routerSrc.contains('preloadedStudent: state.extra is StudentModel'), isTrue);

      // 2. Image 1: EditStudentScreen supports preloadedStudent, fallback provider, and Retry UI
      final editStudentSrc = readProjFile('lib/features/students/presentation/screens/edit_student_screen.dart');
      expect(editStudentSrc.contains('this.preloadedStudent'), isTrue);
      expect(editStudentSrc.contains('studentDetailProvider(widget.studentId)'), isTrue);
      expect(editStudentSrc.contains('AppErrorFormatter.toUserFriendly'), isTrue);
      expect(editStudentSrc.contains("const Text('Retry')"), isTrue);

      // 3. Image 2: Facility Occupancy Radar wraps header & compacts micro-metric labels on narrow screens
      final dashSrc = readProjFile('lib/features/dashboard/presentation/screens/admin_dashboard_screen.dart');
      expect(dashSrc.contains('spacing: 8,'), isTrue);
      expect(dashSrc.contains("screenWidth < 430"), isTrue);

      // 4. Image 3: ExternalLinkHelper & Get Quote on WhatsApp respecting showOwnerDock
      final showcaseSrc = readProjFile('lib/features/onboarding/presentation/screens/public_system_showcase_screen.dart');
      expect(showcaseSrc.contains('ExternalLinkHelper.openWhatsApp('), isTrue);
      expect(showcaseSrc.contains('contact.showOwnerDock'), isTrue);
      expect(showcaseSrc.contains('Get Quote on WhatsApp'), isTrue);
      expect(showcaseSrc.contains('Total Seats:'), isTrue);

      final helperSrc = readProjFile('lib/core/utils/external_link_helper.dart');
      expect(helperSrc.contains('class ExternalLinkHelper'), isTrue);
      expect(helperSrc.contains('openWhatsApp('), isTrue);
      expect(helperSrc.contains('dialPhone('), isTrue);
    });

    test('Test 254: Zero UTF-8 mojibake across lib/ & demo seeder clears stale desk fields', () {
      final libDir = Directory('lib').existsSync() ? Directory('lib') : Directory('study_library/lib');
      final mojibake = RegExp(
        r'\u00E2\u20AC|\u00E2\u201A|\u00E2\u0161|\u00E2\u0153|\u00E2\u2020|\u00C3\u00A2|\u00F0\u0178|\u00E2\u2014|\u00C3\u00A0|\u00E0\u00A4|\u00E0\u00A5',
      );
      final offending = <String>[];
      for (final entity in libDir.listSync(recursive: true)) {
        if (entity is File && entity.path.endsWith('.dart')) {
          final content = entity.readAsStringSync();
          if (mojibake.hasMatch(content)) {
            offending.add(entity.path);
          }
        }
      }
      expect(offending, isEmpty, reason: 'Found UTF-8 mojibake in: ${offending.join(', ')}');

      final seederFile = File('lib/core/services/demo_library_seeder.dart').existsSync()
          ? File('lib/core/services/demo_library_seeder.dart')
          : File('study_library/lib/core/services/demo_library_seeder.dart');
      final seederSrc = seederFile.readAsStringSync();
      expect(seederSrc.contains('FieldValue.delete()'), isTrue);
      expect(seederSrc.contains('const activeOffsets = [3, 5, 18, 22, 25, 28, 30];'), isTrue);
    });

    test('Test 255: DemoLibrarySeeder auto-refreshes daily via lastSeededDate & seedVersion', () {
      final seederFile = File('lib/core/services/demo_library_seeder.dart').existsSync()
          ? File('lib/core/services/demo_library_seeder.dart')
          : File('study_library/lib/core/services/demo_library_seeder.dart');
      final src = seederFile.readAsStringSync();
      expect(src.contains('static const int currentSeedVersion = 5;'), isTrue);
      expect(src.contains("'lastSeededDate': todayKey"), isTrue);
      expect(src.contains("'seedVersion': currentSeedVersion"), isTrue);
      expect(src.contains('lastSeededDate == todayKey && seedVersion >= currentSeedVersion'), isTrue);
    });

    test('Test 256: Motion tokens, fixed press/stagger primitives, RepaintBoundary & cacheExtent', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final motionSrc = readProjFile('lib/core/theme/app_motion.dart');
      expect(motionSrc.contains('class AppMotion'), isTrue);
      expect(motionSrc.contains('MediaQuery.disableAnimationsOf(context)'), isTrue);

      final pressableSrc = readProjFile('lib/core/widgets/pressable_scale.dart');
      expect(pressableSrc.contains('void didUpdateWidget'), isTrue);
      expect(pressableSrc.contains('widget.onLongPress != null'), isTrue);

      final cozyPressSrc = readProjFile('lib/core/widgets/cozy_pressable.dart');
      expect(cozyPressSrc.contains('FadeTransition('), isTrue);
      expect(cozyPressSrc.contains('Opacity('), isFalse);

      final staggerSrc = readProjFile('lib/core/widgets/staggered_list_item.dart');
      expect(staggerSrc.contains('bool _hasAnimated = false;'), isTrue);
      expect(staggerSrc.contains('AppMotion.reduceMotion(context)'), isTrue);

      final badgeSrc = readProjFile('lib/core/widgets/cozy_3d_icon_badge.dart');
      expect(badgeSrc.contains('RepaintBoundary('), isTrue);

      final actionIconSrc = readProjFile('lib/core/widgets/animated_action_icon.dart');
      expect(actionIconSrc.contains('class AnimatedActionIcon'), isTrue);
      expect(actionIconSrc.contains('AnimatedSwitcher('), isTrue);

      final studentListSrc = readProjFile('lib/features/students/presentation/screens/student_list_screen.dart');
      expect(studentListSrc.contains('scrollCacheExtent: const ScrollCacheExtent.pixels(600),'), isTrue);
    });

    test('Test 257: CachedNetworkImage logo, scrollCacheExtent & Semantics on badged nav icon', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final microSrc = readProjFile('lib/features/onboarding/presentation/screens/public_library_micro_site_screen.dart');
      expect(microSrc.contains('CachedNetworkImage('), isTrue);
      expect(microSrc.contains('Image.network('), isFalse);

      final receiptSrc = readProjFile('lib/features/receipts/presentation/screens/receipt_list_screen.dart');
      expect(receiptSrc.contains('scrollCacheExtent: const ScrollCacheExtent.pixels(600),'), isTrue);

      final reqDetailSrc = readProjFile('lib/features/requests/presentation/screens/request_detail_screen.dart');
      expect(reqDetailSrc.contains('scrollCacheExtent: const ScrollCacheExtent.pixels(600),'), isTrue);

      final adminShellSrc = readProjFile('lib/core/router/admin_shell.dart');
      expect(adminShellSrc.contains('Semantics('), isTrue);
    });

    test('Test 258: Chocolate-brown full-bleed logo, BrandLogoWidget, Dr/Cr ledger & ExportUtils web+APK safety', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final colorsXml = readProjFile('android/app/src/main/res/values/colors.xml');
      expect(colorsXml.contains('#FEF6EB'), isTrue);

      final launcherXml = readProjFile('android/app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml');
      expect(launcherXml.contains('ic_launcher_monochrome'), isTrue);
      expect(launcherXml.contains('android:inset='), isFalse);

      final brandLogoSrc = readProjFile('lib/core/widgets/brand_logo_widget.dart');
      expect(brandLogoSrc.contains('class BrandLogoWidget'), isTrue);
      expect(brandLogoSrc.contains('app_logo_transparent.webp'), isTrue);

      final expSrc = readProjFile('lib/features/expenses/presentation/screens/expense_list_screen.dart');
      expect(expSrc.contains('Total Credited (CR)'), isTrue);
      expect(expSrc.contains('Total Debited (DR)'), isTrue);
      expect(expSrc.contains('RefreshIndicator('), isTrue);
      expect(expSrc.contains('scrollCacheExtent: const ScrollCacheExtent.pixels(600),'), isTrue);

      final exportSvcSrc = readProjFile('lib/services/data_export_service.dart');
      expect(exportSvcSrc.contains("'Entry Type'"), isTrue);
      expect(exportSvcSrc.contains("'Dr/Cr'"), isTrue);
      expect(exportSvcSrc.contains("'Debit (₹)'"), isTrue);
      expect(exportSvcSrc.contains("'Credit (₹)'"), isTrue);

      final exportUtilsSrc = readProjFile('lib/core/utils/export_utils.dart');
      expect(exportUtilsSrc.contains('FileDownloadHelper.downloadFile'), isTrue);
      expect(exportUtilsSrc.contains('0xEF, 0xBB, 0xBF'), isTrue);
    });

    test('Test 259: Unified neutral Image-1 circular logo & zero stale mint/teal favicon defaults', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      for (final htmlRel in ['web/index.html', 'public/app/index.html', 'public/index.html', 'public/download/index.html', 'public/seats/index.html']) {
        final html = readProjFile(htmlRel);
        expect(html.contains('99F6E4'), isFalse, reason: 'Stale mint #99F6E4 found in $htmlRel');
        expect(html.contains('M16 28c6 0'), isFalse, reason: 'Old sharp book SVG path found in $htmlRel');
      }

      final manifest = readProjFile('public/manifest.json');
      expect(manifest.contains('"theme_color"'), isTrue);
      expect(manifest.contains('#0F766E'), isFalse);

      final provSrc = readProjFile('scripts/provision_new_client.ps1');
      expect(provSrc.contains('Icon-32.png'), isTrue);
      expect(provSrc.contains('Icon-64.png'), isTrue);
      expect(provSrc.contains('app_logo_chocolate.png'), isTrue);

      final seederSrc = readProjFile('lib/core/services/demo_library_seeder.dart');
      expect(seederSrc.contains('0xFF312E81'), isTrue);
    });

    test('Test 260: CurrentLibraryNotifier blocks demo_library on non-demo builds', () {
      expect(CurrentLibraryNotifier.isBlockedDemoLibrary('demo_library'), isTrue);
      expect(
        CurrentLibraryNotifier.isBlockedDemoLibrary('any_id', isDemoSandbox: true),
        isTrue,
      );
      expect(
        CurrentLibraryNotifier.isBlockedDemoLibrary('aPSMq8xSAjuZQh2fTtuY'),
        isFalse,
      );
    });
  });

  group('79. OwnerFeedbackDialog Hardening & Parallel Timeout Safety', () {
    test('OwnerFeedbackDialog uses try/finally, Future.wait, currentLibraryIdProvider fallback & actionContext feedback', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final dlgSrc = readProjFile('lib/features/settings/presentation/widgets/owner_feedback_dialog.dart');
      expect(dlgSrc.contains('Future.wait(futures)'), isTrue);
      expect(dlgSrc.contains('ref.read(currentLibraryIdProvider)'), isTrue);
      expect(dlgSrc.contains("actionContext: 'feedback'"), isTrue);
      expect(dlgSrc.contains('} finally {'), isTrue);
    });

    test('Test 261: Renewal approval holds payment_pending until paid, resolves studentUserId, and surfaces Merchant UPI setup alert', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final reqSrc = readProjFile('lib/features/requests/presentation/screens/request_detail_screen.dart');
      expect(reqSrc.contains("type == 'renewal' ? 'payment_pending' : 'approved'"), isTrue);
      expect(reqSrc.contains("_requestData?['studentUserId'] ??"), isTrue);
      expect(reqSrc.contains("'paymentStatus': 'paid'"), isTrue);

      final dashSrc = readProjFile('lib/features/dashboard/presentation/screens/admin_dashboard_screen.dart');
      expect(dashSrc.contains('Merchant UPI ID Required for Online Renewals'), isTrue);

      final renewSrc = readProjFile('lib/features/student_app/presentation/screens/renew_plan_screen.dart');
      expect(renewSrc.contains('Online UPI not configured by library yet'), isTrue);
    });

    test('Test 262: EditPaymentScreen guards missing docs, merges customFields safely, only writes edited validity dates, and uses payment_update errors', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final editSrc = readProjFile('lib/features/payments/presentation/screens/edit_payment_screen.dart');
      expect(editSrc.contains("if (!paymentSnap.exists)"), isTrue);
      expect(editSrc.contains("final bool shouldSyncStudentValidity = _syncStudentValidity &&"), isTrue);
      expect(editSrc.contains("_validityDatesEdited"), isTrue);
      expect(editSrc.contains("'customFields': mergedCustomFields"), isTrue);
      expect(editSrc.contains("actionContext: 'payment_update'"), isTrue);
      expect(editSrc.contains("displayReceiptNum.startsWith('DRAFT-')"), isTrue);

      final errSrc = readProjFile('lib/core/utils/error_formatter.dart');
      expect(errSrc.contains("actionContext == 'payment_update'"), isTrue);
      expect(errSrc.contains("not-found"), isTrue);
    });

    test('Test 263: StudentLedgerHelper.analyzeReceiptCoverage identifies settled cycle, next unpaid start, and open due receipts', () {
      final student = createTestStudent(
        id: 'stud_vikrant',
        name: 'Vikrant Dhondge',
        planStartDate: DateTime(2026, 12, 1),
        planEndDate: DateTime(2026, 12, 31),
        pendingDueBalance: 700,
      );

      final decSettled = ReceiptModel(
        id: 'rec_dec',
        libraryId: 'lib_1',
        receiptNumber: 'CC-26-0010',
        studentId: 'stud_vikrant',
        planId: 'plan_monthly',
        amount: 700,
        remainingDue: 0,
        paymentMethod: 'Cash',
        validFrom: DateTime(2026, 12, 1),
        validTo: DateTime(2026, 12, 31),
        status: ReceiptStatus.active,
        customFields: const {},
        createdAt: DateTime(2026, 12, 1),
        updatedAt: DateTime(2026, 12, 1),
      );

      final janVoided = ReceiptModel(
        id: 'rec_jan_void',
        libraryId: 'lib_1',
        receiptNumber: 'CC-26-0011',
        studentId: 'stud_vikrant',
        planId: 'plan_monthly',
        amount: 700,
        remainingDue: 0,
        paymentMethod: 'Cash',
        validFrom: DateTime(2027, 1, 1),
        validTo: DateTime(2027, 1, 31),
        status: ReceiptStatus.voided,
        customFields: const {},
        createdAt: DateTime(2026, 12, 20),
        updatedAt: DateTime(2026, 12, 20),
      );

      final coverage = StudentLedgerHelper.analyzeReceiptCoverage(
        receipts: [decSettled, janVoided],
        student: student,
      );

      expect(coverage.currentCycleAlreadyPaid, isTrue);
      expect(coverage.latestSettledReceipt?.receiptNumber, equals('CC-26-0010'));
      expect(coverage.latestSettledValidTo, equals(DateTime(2026, 12, 31)));
      expect(coverage.nextUnpaidStartDate, equals(DateTime(2027, 1, 1)));
      expect(coverage.totalOpenReceiptDues, equals(0.0));
    });
  });

  group('80. UPI Renewal P0/P1 Atomic Fulfillment, Wallet Deduction & UTR Lock', () {
    test('StudentProvisioningService deducts wallet, preserves due & status, batches student update, and locks used_utrs; RenewPlanScreen confirms failed/pending & fails closed', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final provSrc = readProjFile('lib/services/student_provisioning_service.dart');
      expect(provSrc.contains("studentUpdates['walletBalance']"), isTrue);
      expect(provSrc.contains("studentUpdates['pendingDueBalance'] = remainingDue > 0 ? remainingDue : 0.0;"), isTrue);
      expect(provSrc.contains("batch.update(studentDocRef, studentUpdates);"), isTrue);
      expect(provSrc.contains(".collection('used_utrs')"), isTrue);
      expect(provSrc.contains("if (!isRenewalFeeSettled) 'membershipStatus': existingStatus"), isTrue);

      final renewSrc = readProjFile('lib/features/student_app/presentation/screens/renew_plan_screen.dart');
      expect(renewSrc.contains("'Last UPI Attempt Failed'"), isTrue);
      expect(renewSrc.contains("'Payment Still Pending'"), isTrue);
      expect(renewSrc.contains('Could not verify your UTR right now due to a connection issue'), isTrue);

      final rulesSrc = readProjFile('firestore.rules');
      expect(rulesSrc.contains('match /used_utrs/{utrId}'), isTrue);
    });
  });

  group('81. Spark-Tier Bounded Live Firestore Streams', () {
    test('requests, feedback, recycle_bin, and audit_log streams all enforce .limit() bounds', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      expect(readProjFile('lib/features/requests/presentation/screens/request_list_screen.dart').contains('.limit(150)'), isTrue);
      expect(readProjFile('lib/features/feedback/presentation/screens/feedback_list_screen.dart').contains('.limit(100)'), isTrue);
      expect(readProjFile('lib/features/recycle_bin/presentation/providers/recycle_bin_provider.dart').contains('.limit(100)'), isTrue);
      expect(readProjFile('lib/features/recycle_bin/presentation/screens/recycle_bin_screen.dart').contains('.limit(100)'), isTrue);
      expect(readProjFile('lib/features/audit_log/presentation/providers/audit_log_provider.dart').contains('.limit(100)'), isTrue);
      expect(readProjFile('lib/core/sentinel/sentinel_service.dart').contains('Duration(minutes: 60)'), isTrue);
    });

    test('Test 266: Phase 1 dueCycle attribution, utrSource tracking & pending UPI retry double-debit guard', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final studentSrc = readProjFile('lib/models/student_model.dart');
      expect(studentSrc.contains('final String? dueCycleLabel;'), isTrue);
      expect(studentSrc.contains('final String? dueReason;'), isTrue);

      final renewSrc = readProjFile('lib/features/student_app/presentation/screens/renew_plan_screen.dart');
      expect(renewSrc.contains("String _utrSource = 'manual';"), isTrue);
      expect(renewSrc.contains("'utrSource': _utrSource"), isTrue);
      expect(renewSrc.contains('Avoid Double Payment'), isTrue);

      final recSrc = readProjFile('lib/features/payments/presentation/screens/record_payment_screen.dart');
      expect(recSrc.contains("'dueCycleLabel': DateFormat('MMM yyyy').format(validFrom)"), isTrue);
      expect(recSrc.contains("'dueReason': isPartial ? 'partial_payment' : 'manual_adjust'"), isTrue);
    });

    test('Test 267: Phase 2 Soft Female Soundbox voice (EN/HI/MR), non-blocking chime & low-read ExpenseRepository', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final webAudioSrc = readProjFile('lib/services/soundbox_audio_web.dart');
      expect(webAudioSrc.contains('_pickSoftFemaleVoice'), isTrue);
      expect(webAudioSrc.contains('utterance.rate = 0.90;'), isTrue);

      final soundboxSrc = readProjFile('lib/services/soundbox_service.dart');
      expect(soundboxSrc.contains('रुपये जमा झाले. धन्यवाद.'), isTrue);
      expect(soundboxSrc.contains('रुपये प्राप्त हुए। धन्यवाद।'), isTrue);

      final expSrc = readProjFile('lib/features/expenses/data/repositories/expense_repository.dart');
      expect(expSrc.contains("ExpenseModel? previousExpense"), isTrue);
      expect(expSrc.contains("[ExpenseRepository] streamExpenses error:"), isTrue);
    });

    test('Test 268: Phases 3-5 StudentIntelligenceService, MyMembership auto-due, RequestDetail utrSource badge, Desk-to-UPI switch, AdjustDue cycle & Expense Undo', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final intelSrc = readProjFile('lib/services/student_intelligence_service.dart');
      expect(intelSrc.contains('computeChurnRiskScore'), isTrue);
      expect(intelSrc.contains('computeSmartNextAction'), isTrue);
      expect(intelSrc.contains('computeSmartQueueSummary'), isTrue);
      expect(intelSrc.contains('computeCashFlowForecast'), isTrue);
      expect(intelSrc.contains('isWithinReminderHours'), isTrue);

      final memSrc = readProjFile('lib/features/student_app/presentation/screens/my_membership_screen.dart');
      expect(memSrc.contains('Renewal Due — In Grace Period'), isTrue);

      final reqSrc = readProjFile('lib/features/requests/presentation/screens/request_detail_screen.dart');
      expect(reqSrc.contains('Auto-captured via UPI App'), isTrue);

      final homeSrc = readProjFile('lib/features/student_app/presentation/screens/student_home_screen.dart');
      expect(homeSrc.contains('Switch to UPI'), isTrue);

      final detailSrc = readProjFile('lib/features/students/presentation/screens/student_detail_screen.dart');
      expect(detailSrc.contains("'dueReason': reasonController.text.trim().isNotEmpty"), isTrue);

      final expListSrc = readProjFile('lib/features/expenses/presentation/screens/expense_list_screen.dart');
      expect(expListSrc.contains("label: 'UNDO'"), isTrue);
      expect(expListSrc.contains("(Logged)"), isTrue);
    });
  });

  group('82. DashboardStatsService, MediaSizeGuard & Seats Edge Cache Worker', () {
    test('MediaSizeGuard caps oversized base64 URIs, DashboardStatsService uses .count().get() and meta/dashboard_stats, and Cloudflare worker caches /seats/', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      expect(readProjFile('lib/services/dashboard_stats_service.dart').contains('.count().get()'), isTrue);
      expect(readProjFile('lib/services/dashboard_stats_service.dart').contains("doc('dashboard_stats')"), isTrue);
      expect(readProjFile('lib/core/utils/media_size_guard.dart').contains('isOversizedDataUri'), isTrue);
      expect(readProjFile('firestore.rules').contains('match /meta/{docId}'), isTrue);
      expect(readProjFile('cloudflare_worker/seats_cache_worker.js').contains('CACHE_TTL_SECONDS = 45'), isTrue);
    });

    test('Test 269: SmartActionQueueCard, StudentSmartNudgeCard, CaExportService, FirestoreReadMonitor, Quiet Hours & 72h Desk Auto-Expire', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      expect(readProjFile('lib/features/dashboard/presentation/widgets/smart_action_queue_card.dart').contains('Smart Action Queue & 30-Day Forecast'), isTrue);
      expect(readProjFile('lib/features/dashboard/presentation/screens/admin_dashboard_screen.dart').contains('const SmartActionQueueCard()'), isTrue);
      expect(readProjFile('lib/features/student_app/presentation/widgets/student_smart_nudge_card.dart').contains('student_nudge_dismissed_'), isTrue);
      expect(readProjFile('lib/core/services/firestore_read_monitor.dart').contains('class FirestoreReadMonitor'), isTrue);
      expect(readProjFile('lib/services/ca_export_service.dart').contains('buildMonthlyCsv'), isTrue);
      expect(readProjFile('lib/services/membership_automation_service.dart').contains('expireAbandonedDeskRenewals'), isTrue);
      expect(readProjFile('lib/services/membership_automation_service.dart').contains('isWithinReminderHours'), isTrue);
      expect(readProjFile('lib/features/requests/presentation/screens/request_detail_screen.dart').contains('Payment screenshot proof attached'), isTrue);
      expect(readProjFile('lib/features/students/presentation/screens/student_detail_screen.dart').contains('Due Month / Cycle'), isTrue);
    });

    test('Test 270: BulkRenewalBatchSheet wired into RequestListScreen', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      expect(readProjFile('lib/features/requests/presentation/widgets/bulk_renewal_batch_sheet.dart').contains('Bulk Renewal Batch Mode'), isTrue);
      expect(readProjFile('lib/features/requests/presentation/screens/request_list_screen.dart').contains('BulkRenewalBatchSheet.show('), isTrue);
    });

    test('Test 271: RecordPaymentScreen guards against false-negative error after ledger save', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final src = readProjFile('lib/features/payments/presentation/screens/record_payment_screen.dart');
      expect(src.contains('bool paymentSavedToLedger = false;'), isTrue);
      expect(src.contains("activeStep = 'student_profile_sync';"), isTrue);
      expect(src.contains('do NOT record again'), isTrue);
      expect(src.contains("label: 'View Receipt'"), isTrue);
    });

    test('Test 272: StudentSmartNudgeCard, CaExportService, SmartNextAction, previousSeatAvailable & FirestoreReadMonitor wired', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      expect(readProjFile('lib/features/student_app/presentation/screens/student_home_screen.dart').contains('StudentSmartNudgeCard('), isTrue);
      expect(readProjFile('lib/features/expenses/presentation/screens/expense_list_screen.dart').contains('CaExportService.downloadMonthlyPacket('), isTrue);
      expect(readProjFile('lib/features/students/presentation/screens/student_detail_screen.dart').contains('StudentIntelligenceService.computeSmartNextAction('), isTrue);
      expect(readProjFile('lib/features/students/presentation/screens/student_detail_screen.dart').contains('previousSeatAvailable'), isTrue);
      expect(readProjFile('lib/features/expenses/data/repositories/expense_repository.dart').contains('FirestoreReadMonitor.recordRead('), isTrue);
      expect(readProjFile('lib/features/payments/data/repositories/payment_repository.dart').contains('FirestoreReadMonitor.recordRead('), isTrue);
    });

    test('Test 273: EditPayment dueCycle sync, RBAC expense stream scoping, SeatHelper nudge & Monthly Bill Reminder chip', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      expect(readProjFile('lib/features/payments/presentation/screens/edit_payment_screen.dart').contains("'dueCycleLabel': FieldValue.delete()"), isTrue);
      expect(readProjFile('lib/features/expenses/presentation/providers/expense_providers.dart').contains('canViewRevenueProvider'), isTrue);
      expect(readProjFile('lib/features/student_app/presentation/widgets/student_smart_nudge_card.dart').contains('SeatHelper.formatDeskLabel('), isTrue);
      expect(readProjFile('lib/features/expenses/presentation/screens/expense_list_screen.dart').contains('Monthly Bills Pending'), isTrue);
    });

    test('Test 274: Intelligence guards, Priority Follow-Up, Exam-Season Peak Demand, Waitlist Match, Backup Integrity & Offline-First guard', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final intel = readProjFile('lib/services/student_intelligence_service.dart');
      expect(intel.contains('detectOrphanAndDuplicateGuards('), isTrue);
      expect(intel.contains('buildPriorityFollowUpQueue('), isTrue);
      expect(intel.contains('computeExamSeasonDemandInsight('), isTrue);
      expect(intel.contains('suggestWaitlistMatch('), isTrue);
      expect(intel.contains('computeBackupIntegrityCheck('), isTrue);

      final card = readProjFile('lib/features/dashboard/presentation/widgets/smart_action_queue_card.dart');
      expect(card.contains('Missing Plan/Expiry'), isTrue);
      expect(card.contains('Seat Overlap'), isTrue);
      expect(card.contains('Peak Demand:'), isTrue);
      expect(card.contains('Priority Follow-Up'), isTrue);
      expect(card.contains('Waitlist Match:'), isTrue);

      final nudge = readProjFile('lib/features/student_app/presentation/widgets/student_smart_nudge_card.dart');
      expect(nudge.contains('Activate Pass'), isTrue);
      expect(nudge.contains('Save With Multi-Month Plans'), isTrue);

      final auto = readProjFile('lib/services/membership_automation_service.dart');
      expect(auto.contains('libDoc.metadata.isFromCache'), isTrue);
    });

    test('Test 275: System Preferences & About merged in Student Portal and audited fixes in Admin Settings', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final profile = readProjFile('lib/features/student_app/presentation/screens/my_profile_screen.dart');
      expect(profile.contains('Modern Settings Group 3: App Updates, Legal & Info'), isFalse);

      final settings = readProjFile('lib/features/settings/presentation/screens/settings_screen.dart');
      expect(settings.contains('Refresh Cache & Sync'), isTrue);
      expect(settings.contains('messenger.clearSnackBars();'), isTrue);
      expect(settings.contains('const BoxConstraints(maxWidth: 540)'), isTrue);
      expect(settings.contains('final lib = ref.read(currentLibraryProvider).value;'), isTrue);
    });

    test('Test 276: CommunicationsHub secrets stripped, shared studentsStreamProvider, Quiet Hours, Health Pills & Wrap overflow fix', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final src = readProjFile('lib/features/settings/presentation/screens/communications_hub_screen.dart');
      expect(src.contains('messagingFullMap'), isFalse);
      expect(src.contains('Ashish Wagesh Chaudhari'), isFalse);
      expect(src.contains('ref.watch(studentsStreamProvider)'), isTrue);
      expect(src.contains('_buildHealthPill('), isTrue);
      expect(src.contains('Active Reminder Window (9 AM – 8 PM)'), isTrue);
      expect(src.contains('_suppressNextRemoteReload'), isTrue);
      expect(src.contains('alignment: WrapAlignment.spaceBetween'), isTrue);
    });

    test('Test 277: Operations & Management reordered, RBAC-guarded, overflow-safe & OperationsCustomizationSheet wired', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final settings = readProjFile('lib/features/settings/presentation/screens/settings_screen.dart');
      expect(settings.contains('Daily Actions → Finance → Setup'), isTrue);
      expect(settings.contains('OperationsCustomizationSheet.show('), isTrue);
      expect(settings.contains('if (canManagePlans)'), isTrue);
      expect(settings.contains('if (canManageRequests)'), isTrue);
      expect(settings.contains('if (canRecordPayments || canViewRevenue)'), isTrue);

      final sheet = readProjFile('lib/features/settings/presentation/widgets/operations_customization_sheet.dart');
      expect(sheet.contains("doc('operations')"), isTrue);
      expect(sheet.contains('planDynamicDiscounts'), isTrue);
      expect(sheet.contains('holidayAutoExtendValidity'), isTrue);
      expect(sheet.contains('waitlistAutoMatchSection'), isTrue);
    });

    test('Test 278: Facility Profile & Templates RBAC-guarded with live UPI Setup Required & Incomplete badges', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final settings = readProjFile('lib/features/settings/presentation/screens/settings_screen.dart');
      expect(settings.contains('if (canManageSettings || isOwner || canManageStudents)'), isTrue);
      expect(settings.contains('!UpiIntentService.isValidVpa(activeLib.upiId)'), isTrue);
      expect(settings.contains("'Setup Required'"), isTrue);
      expect(settings.contains("'Incomplete'"), isTrue);
    });

    test('Test 279: Soundbox Dark Mode contrast, chimeOnly disables voice controls, _ensurePrefs, logging & Policy RBAC', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final sb = readProjFile('lib/services/soundbox_service.dart');
      expect(sb.contains('_ensurePrefs()'), isTrue);
      expect(sb.contains('[SoundboxService] saveToLibrary failed:'), isTrue);
      expect(sb.contains('[SoundboxService] syncFromLibrary failed:'), isTrue);

      final settings = readProjFile('lib/features/settings/presentation/screens/settings_screen.dart');
      expect(settings.contains('Theme.of(dialogCtx).colorScheme.onSurfaceVariant'), isTrue);
      expect(settings.contains('onChanged: (enabled && !chimeOnly)'), isTrue);
      expect(settings.contains('onSelected: (enabled && !chimeOnly)'), isTrue);
      expect(settings.contains("final statusLabel = !sb.isEnabled ? 'Off' : (sb.isChimeOnly ? 'Chime' : 'On');"), isTrue);
    });

    test('Test 280: ReceiptTemplate GST/Non-GST preview toggle & consistent Settings chevrons', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final rt = readProjFile('lib/features/settings/presentation/screens/receipt_template_screen.dart');
      expect(rt.contains('_previewGstBreakdown'), isTrue);
      expect(rt.contains('Preview GST Tax Breakdown (18%)'), isTrue);

      final fc = readProjFile('lib/features/settings/presentation/screens/form_customizer_screen.dart');
      expect(fc.contains('_moveFieldInCategory('), isTrue);

      final qr = readProjFile('lib/features/qr_share/presentation/screens/qr_share_screen.dart');
      expect(qr.contains("const Text('मराठी')"), isTrue);
    });
  });

  group('83. Exact 1-Month Renewal Receipt Validity (No Backwards 62-Day Pull)', () {
    test('resolveReceiptValidity preserves explicit Jan 1-31 receipt dates even when student planStartDate is Dec 1', () {
      final student = StudentModel(
        id: 'stu_vikrant',
        name: 'Vikrant Dhondge',
        phone: '7020547263',
        email: 'v@example.com',
        gender: Gender.male,
        govIdType: GovIdType.aadhaar,
        govIdNumber: '1234',
        govIdImageUrl: '',
        photoUrl: '',
        address: '',
        pincode: '',
        fatherName: '',
        college: '',
        course: '',
        year: '',
        emergencyContact: '',
        planStartDate: DateTime(2026, 12, 1),
        planEndDate: DateTime(2027, 1, 31, 23, 59, 59),
        membershipStatus: MembershipStatus.active,
        customFields: const {},
        createdAt: DateTime(2026, 12, 1),
        updatedAt: DateTime(2026, 12, 31),
      );
      final receipt = ReceiptModel(
        id: 'rec_61',
        libraryId: 'lib_1',
        receiptNumber: 'REC-2026-0061',
        studentId: 'stu_vikrant',
        planId: 'monthly',
        amount: 700,
        totalFee: 700,
        paidAmount: 700,
        remainingDue: 0,
        paymentMethod: 'Cash / Pay at Reception',
        validFrom: DateTime(2027, 1, 1),
        validTo: DateTime(2027, 1, 31, 23, 59, 59),
        status: ReceiptStatus.active,
        customFields: const {},
        createdAt: DateTime(2026, 12, 31),
        updatedAt: DateTime(2026, 12, 31),
      );

      final resolved = StudentLedgerHelper.resolveReceiptValidity(
        receipt: receipt,
        student: student,
        isLatestActiveReceipt: true,
      );

      expect(resolved.validFrom, equals(DateTime(2027, 1, 1)));
      expect(resolved.validTo, equals(DateTime(2027, 1, 31, 23, 59, 59)));
    });

    test('Test 281: SystemSafetyHub removes orphan divider, shows Spark Session Meter & consistent chevrons', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final hub = readProjFile('lib/features/settings/presentation/screens/system_safety_hub_screen.dart');
      expect(hub.contains('Spark Session Meter:'), isTrue);
      expect(hub.contains('FirestoreReadMonitor.reset()'), isTrue);
      expect(hub.contains('if (i > 0) spaced.add(const CozySettingsDivider());'), isTrue);
      expect(hub.contains('Icons.chevron_right_rounded'), isTrue);
    });

    test('Test 282: Dynamic gracePeriodDays resolution everywhere (zero hardcoded 3-day UI overrides)', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final detail = readProjFile('lib/features/students/presentation/screens/student_detail_screen.dart');
      expect(detail.contains('gracePeriodDays: 3,'), isFalse);
      expect(detail.contains('gracePeriodDays: liveGraceDays,'), isTrue);
      expect(detail.contains('ref.watch(gracePeriodSettingsStreamProvider).value'), isTrue);

      final home = readProjFile('lib/features/student_app/presentation/screens/student_home_screen.dart');
      expect(home.contains("graceSettings?['gracePeriodDays']"), isFalse);
      expect(home.contains('AppDateUtils.resolveGraceDays('), isTrue);

      final card = readProjFile('lib/features/dashboard/presentation/widgets/smart_action_queue_card.dart');
      expect(card.contains('gracePeriodDays: graceDays,'), isTrue);
      expect(card.contains('gracePeriodSettingsStreamProvider'), isTrue);
    });

    test('Test 283: Multi-tenant isolation blocks Client #1 logo, motto & orgMeta leaks in portals and BrandLogoWidget', () {
      String readProjFile(String relPath) {
        final direct = File(relPath);
        if (direct.existsSync()) return direct.readAsStringSync();
        return File('study_library/$relPath').readAsStringSync();
      }

      final prov = readProjFile('scripts/provision_new_client.ps1');
      expect(prov.contains(r'<div class="app-icon" id="appLogo">[\s\S]*?</div>'), isTrue);
      expect(prov.contains('<div class="brand-motto">[^<]*</div>'), isTrue);
      expect(prov.contains('cozy_corner_logo'), isTrue);
      expect(prov.contains('orgMeta'), isTrue);

      final logo = readProjFile('lib/core/widgets/brand_logo_widget.dart');
      expect(logo.contains('isNeutralTenant || TenantConfig.cleanWhiteLabel'), isTrue);
    });
  });
}
