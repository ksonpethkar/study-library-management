import 'dart:async';
import 'package:flutter/material.dart';
import 'package:study_library/l10n/app_localizations.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';
import 'package:study_library/core/providers/library_provider.dart';
import 'package:study_library/services/duplicate_detection_service.dart';
import 'package:study_library/services/image_service.dart';
import 'package:study_library/services/ocr_service.dart';
import 'package:study_library/services/document_picker_service.dart';
import '../../data/ocr_parser.dart';
import '../../data/document_layout_classifier.dart';
import 'package:study_library/core/validators/gov_id_validator.dart';
import 'package:study_library/core/utils/app_validators.dart';
import 'package:study_library/core/utils/gov_id_cross_check.dart';
import 'package:study_library/services/form_config_service.dart';
import 'package:go_router/go_router.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/core/widgets/cozy_pressable.dart';
import 'package:study_library/core/widgets/dynamic_form_field_renderer.dart';
import '../providers/registration_provider.dart';

class RegistrationFormScreen extends ConsumerStatefulWidget {
  const RegistrationFormScreen({super.key});

  @override
  ConsumerState<RegistrationFormScreen> createState() =>
      _RegistrationFormScreenState();
}

class _RegistrationFormScreenState
    extends ConsumerState<RegistrationFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _fatherNameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _emailController;
  late final TextEditingController _idNumberController;
  late final TextEditingController _addressController;
  late final TextEditingController _pinCodeController;
  late final TextEditingController _collegeController;
  late final TextEditingController _courseController;
  late final TextEditingController _dobController;
  late final TextEditingController _bloodGroupController;
  late final TextEditingController _rollNumberController;
  late final TextEditingController _emergencyContactController;
  late final TextEditingController _yearController;
  late final TextEditingController _prepController;

  String _gender = 'male';
  GovIdType _selectedGovIdType = GovIdType.aadhaar;
  bool _isScanningId = false;
  bool _isSinglePageCombinedId = false;
  String _scanStatusMessage = '';

  // Tracks which fields were auto-filled from OCR
  final Set<String> _autoFilledKeys = {};
  bool _isQrVerified = false;

  List<Map<String, dynamic>> _customFieldsConfig = [];
  final Map<String, TextEditingController> _customControllers = {};

  @override
  void initState() {
    super.initState();
    final reg = ref.read(registrationNotifierProvider);
    final ocr = ref.read(ocrResultProvider);
    final currentUser = FirebaseAuth.instance.currentUser;
    _isQrVerified = ocr['isQrVerified'] == 'true' || reg['isQrVerified'] == 'true';
    final hasGenuineOcr = ocr.isNotEmpty &&
        ocr.entries.any((e) => e.key != 'confidence' && e.value != null && e.value!.trim().isNotEmpty);

    String pick(String key) => reg[key]?.toString() ?? ocr[key]?.toString() ?? '';

    // Only mark auto-filled if it genuinely was extracted by OCR
    bool isFromOcr(String key) =>
        hasGenuineOcr && (ocr[key]?.trim().isNotEmpty == true || (key == 'govIdNumber' && ocr['idNumber']?.trim().isNotEmpty == true));

    void trackIfFilled(String key, String value) {
      if (value.isNotEmpty && isFromOcr(key)) {
        _autoFilledKeys.add(key);
      }
    }

    final rawNameVal = pick('name');
    final nameVal = GovIdValidator.isValidName(rawNameVal) ? rawNameVal : '';
    final finalName = nameVal.isNotEmpty
        ? nameVal
        : (currentUser?.displayName ?? '');
    _nameController = TextEditingController(text: finalName);
    trackIfFilled('name', nameVal);

    final rawFatherVal = pick('fatherName');
    final fatherVal = (GovIdValidator.isValidName(rawFatherVal) && rawFatherVal != nameVal) ? rawFatherVal : '';
    _fatherNameController = TextEditingController(text: fatherVal);
    trackIfFilled('fatherName', fatherVal);

    final rawDobVal = pick('dob');
    final dobVal = GovIdValidator.isValidDob(rawDobVal) ? rawDobVal : '';
    _dobController = TextEditingController(text: dobVal);
    trackIfFilled('dob', dobVal);

    final phoneVal = pick('phone');
    _phoneController = TextEditingController(text: phoneVal);
    trackIfFilled('phone', phoneVal);

    final initialEmail = pick('email');
    final emailVal = initialEmail.isNotEmpty
        ? initialEmail
        : (currentUser?.email ?? '');
    _emailController = TextEditingController(text: emailVal);

    final rawIdVal = pick('govIdNumber');
    final idVal = GovIdValidator.isValid(_selectedGovIdType, rawIdVal) ? rawIdVal : '';
    _idNumberController = TextEditingController(text: idVal);
    trackIfFilled('govIdNumber', idVal);

    final addrVal = pick('address');
    _addressController = TextEditingController(text: addrVal);
    trackIfFilled('address', addrVal);

    final rawPinVal = pick('pinCode');
    final pinVal = GovIdValidator.isValidPinCode(rawPinVal) ? rawPinVal : '';
    _pinCodeController = TextEditingController(text: pinVal);
    trackIfFilled('pinCode', pinVal);

    final collegeVal = pick('college');
    _collegeController = TextEditingController(text: collegeVal);
    trackIfFilled('college', collegeVal);

    final courseVal = pick('course');
    _courseController = TextEditingController(text: courseVal);
    trackIfFilled('course', courseVal);

    final bloodVal = pick('bloodGroup');
    _bloodGroupController = TextEditingController(text: bloodVal);
    trackIfFilled('bloodGroup', bloodVal);

    final rollVal = pick('rollNumber');
    _rollNumberController = TextEditingController(text: rollVal);
    trackIfFilled('rollNumber', rollVal);

    final rawGender = pick('gender').toLowerCase();
    if (rawGender.contains('female')) {
      _gender = 'female';
    } else if (rawGender.contains('other')) {
      _gender = 'other';
    } else {
      _gender = 'male';
    }

    final rawGovIdType = pick('govIdType').toLowerCase();
    _selectedGovIdType = GovIdType.values.firstWhere(
      (t) => t.name.toLowerCase() == rawGovIdType ||
             (rawGovIdType.contains('dl') && t == GovIdType.drivingLicence) ||
             (rawGovIdType.contains('voter') && t == GovIdType.voterId) ||
             (rawGovIdType.contains('pass') && t == GovIdType.passport),
      orElse: () => GovIdType.aadhaar,
    );

    final emergencyVal = pick('emergencyContact');
    _emergencyContactController = TextEditingController(text: emergencyVal);
    trackIfFilled('emergencyContact', emergencyVal);

    final yearVal = pick('year');
    _yearController = TextEditingController(text: yearVal);
    trackIfFilled('year', yearVal);

    final prepVal = pick('prep');
    _prepController = TextEditingController(text: prepVal);
    trackIfFilled('prep', prepVal);

    _syncControllersWithConfig(FormConfigService.defaultBuiltinFields);
    _phoneController.addListener(_schedulePublicDuplicateScan);
    _emailController.addListener(_schedulePublicDuplicateScan);
    _idNumberController.addListener(_schedulePublicDuplicateScan);
  }

  Timer? _dupDebounce;
  List<DuplicateScanResult> _publicDupMatches = const [];
  bool _isCheckingPublicDup = false;

  void _schedulePublicDuplicateScan() {
    _dupDebounce?.cancel();
    _dupDebounce = Timer(const Duration(milliseconds: 450), () async {
      if (!mounted) return;
      final libId = ref.read(currentLibraryIdProvider) ?? '';
      if (libId.isEmpty) return;
      setState(() => _isCheckingPublicDup = true);
      final matches = await DuplicateDetectionService.checkPublicUniqueIndex(
        libraryId: libId,
        phone: _phoneController.text,
        email: _emailController.text,
        govIdNumber: _idNumberController.text,
      );
      if (mounted) {
        setState(() {
          _publicDupMatches = matches;
          _isCheckingPublicDup = false;
        });
      }
    });
  }

  Widget _buildPublicDuplicateBanner() {
    if (_isCheckingPublicDup && _publicDupMatches.isEmpty) {
      return const Padding(
        padding: EdgeInsets.only(top: 8),
        child: Row(
          children: [
            SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2)),
            SizedBox(width: 8),
            Text('Verifying uniqueness...', style: TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
      );
    }
    if (_publicDupMatches.isEmpty) return const SizedBox.shrink();

    final hasHardBlock = _publicDupMatches.any((m) => m.isHardBlock);
    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: hasHardBlock ? const Color(0xFFFEF2F2) : const Color(0xFFFEF3C7),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: hasHardBlock ? const Color(0xFFEF4444) : const Color(0xFFF59E0B),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: _publicDupMatches.map((m) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              children: [
                Icon(
                  m.isHardBlock ? Icons.error_outline_rounded : Icons.info_outline_rounded,
                  size: 18,
                  color: m.isHardBlock ? const Color(0xFFDC2626) : const Color(0xFFD97706),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    m.message,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.bold,
                      color: m.isHardBlock ? const Color(0xFF991B1B) : const Color(0xFF92400E),
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  void _syncControllersWithConfig(List<Map<String, dynamic>> fields) {
    final reg = ref.read(registrationNotifierProvider);
    _customFieldsConfig = fields;
    syncCustomFieldControllers(
      fields,
      _customControllers,
      initialValues: reg['customFields'] is Map
          ? Map<String, dynamic>.from(reg['customFields'] as Map)
          : null,
    );
  }

  bool _isFieldVisible(String fieldId) {
    return FormConfigService.isFieldVisible(_customFieldsConfig, fieldId);
  }

  /// Returns whether a built-in field is required per admin form_config.
  bool _isFieldRequired(String fieldId) {
    return FormConfigService.isFieldRequired(_customFieldsConfig, fieldId);
  }

  /// Builds a validator that respects the admin `required` flag for a field.
  String? Function(String?)? _requiredValidator(String fieldId, {String? customMessage}) {
    if (!_isFieldRequired(fieldId)) return null; // not required → no validator
    return (v) {
      if (v == null || v.trim().isEmpty) {
        return customMessage ?? 'This field is required';
      }
      return null;
    };
  }

  /// Returns the configured custom label or fallback with required asterisk if mandated
  String _label(String id, String defaultLabel) {
    final l = FormConfigService.getFieldLabel(_customFieldsConfig, id, defaultLabel);
    return _isFieldRequired(id) ? '$l *' : l;
  }

  Widget _buildCategoryCustomFields(String category, {bool showSectionHeader = false, ThemeData? theme}) {
    final customFields = FormConfigService.getCustomFieldsForCategory(_customFieldsConfig, category);
    if (customFields.isEmpty) return const SizedBox.shrink();

    return DynamicCategoryCustomFieldsSection(
      fields: _customFieldsConfig,
      category: category,
      controllers: _customControllers,
      onChanged: () => setState(() {}),
      header: (showSectionHeader && theme != null)
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                _sectionHeader(theme, 'Additional Information'),
                const SizedBox(height: 12),
              ],
            )
          : null,
    );
  }

  @override
  void dispose() {
    _dupDebounce?.cancel();
    _nameController.dispose();
    _fatherNameController.dispose();
    _dobController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _idNumberController.dispose();
    _addressController.dispose();
    _pinCodeController.dispose();
    _collegeController.dispose();
    _courseController.dispose();
    _bloodGroupController.dispose();
    _rollNumberController.dispose();
    _emergencyContactController.dispose();
    _yearController.dispose();
    _prepController.dispose();
    for (final c in _customControllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _pickSourceAndScan({bool isBack = false}) async {
    final source = await showModalBottomSheet<ImageSource>(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 36,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Text(
                isBack
                    ? 'Attach Back Side of ID (Address)'
                    : 'Attach ${_selectedGovIdType.displayName}',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 16),
              ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFE0E7FF),
                  child: Icon(Icons.camera_alt_rounded, color: Color(0xFF4338CA)),
                ),
                title: Text(AppLocalizations.of(context)?.takePhotoWithCamera ?? 'Take Photo with Camera'),
                subtitle: const Text('Ensure bright lighting and readable text'),
                onTap: () => Navigator.pop(ctx, ImageSource.camera),
              ),
              ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFECFDF5),
                  child: Icon(Icons.photo_library_rounded, color: Color(0xFF059669)),
                ),
                title: const Text('Choose from Gallery / Files'),
                subtitle: const Text('Upload clear existing photo or document'),
                onTap: () => Navigator.pop(ctx, ImageSource.gallery),
              ),
            ],
          ),
        ),
      ),
    );

    if (source != null) {
      await _scanOrAttachGovId(source, isBackSide: isBack);
    }
  }

  Future<void> _scanOrAttachGovId(ImageSource source, {bool isBackSide = false}) async {
    final doc = await DocumentPickerService.pickDocument(
      context: context,
      preferredSource: source,
      enableEditor: true,
      govIdType: _selectedGovIdType,
    );
    if (doc == null || !mounted) return;

    final dataUrl = doc.dataUrl;

    if (isBackSide) {
      final reg = ref.read(registrationNotifierProvider);
      final frontUrl = (reg['govIdDataUrl'] ?? reg['govIdImageUrl'] ?? '').toString();
      if (frontUrl.isNotEmpty && dataUrl == frontUrl) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text(
              'Same file already attached as Front ID — no need to upload a duplicate Back copy.',
            ),
            backgroundColor: Colors.amber.shade800,
            behavior: SnackBarBehavior.floating,
          ),
        );
        return;
      }
    }

    setState(() {
      _isScanningId = true;
      _scanStatusMessage = isBackSide
          ? 'Reading address from document...'
          : 'Processing ${_selectedGovIdType.displayName}...';
    });

    try {
      if (doc.isPdf) {
        // Digital PDF Document attached
        final updates = <String, dynamic>{
          if (isBackSide) ...{
            'govIdBackDataUrl': dataUrl,
            'govIdBackImageUrl': dataUrl,
            'govIdBackImagePath': dataUrl,
            'govIdBackFileName': doc.fileName,
          } else ...{
            'govIdType': _selectedGovIdType.name,
            'govIdDataUrl': dataUrl,
            'govIdImageUrl': dataUrl,
            'govIdImagePath': dataUrl,
            'govIdFileName': doc.fileName,
          },
        };

        // Attempt instant digital text extraction from PDF (e.g. e-Aadhaar, DigiLocker certificates)
        final ocrService = OcrService();
        final pdfText = await ocrService.extractPdfText(doc.bytes);

        if (pdfText.trim().isNotEmpty) {
          final detectedType = OcrParser.detectGovIdType(pdfText);
          final finalType = detectedType != GovIdType.other ? detectedType : _selectedGovIdType;
          final result = await OcrParser.parseUnifiedAsync(
            rawText: pdfText,
            preferredType: finalType,
          );

          final clean = result.sanitized(finalType);
          updates['govIdType'] = finalType.name;
          setState(() {
            _selectedGovIdType = finalType;
            if (clean.idNumber != null && clean.idNumber!.trim().isNotEmpty) {
              final formatted = GovIdValidator.format(finalType, clean.idNumber!.trim());
              _idNumberController.text = formatted;
              _autoFilledKeys.add('govIdNumber');
              updates['govIdNumber'] = formatted;
            }
            if (clean.name != null && clean.name!.trim().isNotEmpty) {
              _nameController.text = clean.name!.trim();
              _autoFilledKeys.add('name');
              updates['name'] = clean.name!.trim();
            }
            if (clean.fatherName != null && clean.fatherName!.trim().isNotEmpty) {
              _fatherNameController.text = clean.fatherName!.trim();
              _autoFilledKeys.add('fatherName');
              updates['fatherName'] = clean.fatherName!.trim();
            }
            if (clean.dob != null && clean.dob!.trim().isNotEmpty) {
              _dobController.text = clean.dob!.trim();
              _autoFilledKeys.add('dob');
              updates['dob'] = clean.dob!.trim();
            }
            if (clean.gender != null && clean.gender!.trim().isNotEmpty) {
              _gender = clean.gender!;
              updates['gender'] = _gender;
            }
            if (clean.address != null && clean.address!.trim().isNotEmpty) {
              _addressController.text = clean.address!.trim();
              _autoFilledKeys.add('address');
              updates['address'] = clean.address!.trim();
              updates['govIdBackDataUrl'] = dataUrl;
              updates['govIdBackImageUrl'] = dataUrl;
            }
            if (clean.pinCode != null && clean.pinCode!.trim().isNotEmpty) {
              _pinCodeController.text = result.pinCode!.trim();
              _autoFilledKeys.add('pinCode');
              updates['pinCode'] = result.pinCode!.trim();
            }
          });

          ref.read(registrationNotifierProvider.notifier).updateFields(updates);

          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Row(
                  children: [
                    const Icon(Icons.verified_rounded, color: Colors.greenAccent),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text('✓ Digital PDF (${doc.fileName}) scanned & details auto-filled!'),
                    ),
                  ],
                ),
                backgroundColor: const Color(0xFF1E293B),
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
          return;
        }

        ref.read(registrationNotifierProvider.notifier).updateFields(updates);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  const Icon(Icons.picture_as_pdf_rounded, color: Colors.amberAccent),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text('PDF Document (${doc.fileName}) attached as ID proof!'),
                  ),
                ],
              ),
              backgroundColor: const Color(0xFF1E293B),
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
        return;
      }

      // Image: attempt instant QR decode + OCR
      final ocrService = OcrService();
      final qrString = await ocrService.decodeQrBytes(doc.bytes);
      final rawText = await ocrService.processImageBytes(doc.bytes);

      if (isBackSide) {
        final backResult = OcrParser.parseByType(_selectedGovIdType, rawText);
        final updates = <String, dynamic>{
          'govIdBackDataUrl': dataUrl,
          'govIdBackImageUrl': dataUrl,
          'govIdBackImagePath': dataUrl,
          'govIdBackFileName': doc.fileName,
        };
        if (backResult.address != null && backResult.address!.trim().isNotEmpty) {
          updates['address'] = backResult.address!.trim();
          _addressController.text = backResult.address!.trim();
          _autoFilledKeys.add('address');
        }
        if (backResult.pinCode != null && backResult.pinCode!.trim().isNotEmpty) {
          updates['pinCode'] = backResult.pinCode!.trim();
          _pinCodeController.text = backResult.pinCode!.trim();
          _autoFilledKeys.add('pinCode');
        }
        ref.read(registrationNotifierProvider.notifier).updateFields(updates);
      } else {
        final qrParsed = await QrIdParser.parseQrStringAsync(qrString);
        final detectedType = qrParsed?.type ?? OcrParser.detectGovIdType(rawText);
        final finalType = detectedType != GovIdType.other ? detectedType : _selectedGovIdType;
        final result = await OcrParser.parseUnifiedAsync(
          qrString: qrString,
          rawText: rawText,
          preferredType: finalType,
        );

        final layout = DocumentLayoutClassifier.classify(
          rawText: rawText,
          preferredType: finalType,
        );

        String successFeedback = 'ID details scanned and filled successfully!';
        final mismatchWarning = GovIdCrossCheck.checkMismatch(
          type: finalType,
          typedId: _idNumberController.text,
          ocrDetectedId: result.idNumber,
        );
        if (mismatchWarning != null && mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(mismatchWarning),
              backgroundColor: Colors.amber.shade800,
              behavior: SnackBarBehavior.floating,
              duration: const Duration(seconds: 6),
            ),
          );
        }

        final updates = <String, dynamic>{
          'govIdType': finalType.name,
          'govIdDataUrl': dataUrl,
          'govIdImageUrl': dataUrl,
          'govIdImagePath': dataUrl,
          'govIdFileName': doc.fileName,
        };

        setState(() {
          _selectedGovIdType = finalType;
          if (result.idNumber != null && result.idNumber!.trim().isNotEmpty) {
            final formatted = GovIdValidator.format(finalType, result.idNumber!.trim());
            _idNumberController.text = formatted;
            _autoFilledKeys.add('govIdNumber');
            updates['govIdNumber'] = formatted;
          }
          if (result.name != null && result.name!.trim().isNotEmpty) {
            _nameController.text = result.name!.trim();
            _autoFilledKeys.add('name');
            updates['name'] = result.name!.trim();
          }
          if (result.fatherName != null && result.fatherName!.trim().isNotEmpty) {
            _fatherNameController.text = result.fatherName!.trim();
            _autoFilledKeys.add('fatherName');
            updates['fatherName'] = result.fatherName!.trim();
          }
          if (result.dob != null && result.dob!.trim().isNotEmpty) {
            _dobController.text = result.dob!.trim();
            _autoFilledKeys.add('dob');
            updates['dob'] = result.dob!.trim();
          }
          if (result.gender != null && result.gender!.trim().isNotEmpty) {
            final g = result.gender!.toLowerCase();
            if (g.contains('female')) {
              _gender = 'female';
            } else if (g.contains('male')) {
              _gender = 'male';
            }
            updates['gender'] = _gender;
          }

          // Smart Single-Page Combined Xerox / e-Aadhaar Extraction
          if (layout == DocumentSideClassification.bothSidesCombined) {
            successFeedback = '✓ Full document detected! Both Front & Back details auto-filled.';
            if (result.address != null && result.address!.trim().isNotEmpty) {
              _addressController.text = result.address!.trim();
              _autoFilledKeys.add('address');
              updates['address'] = result.address!.trim();
              updates['govIdBackDataUrl'] = dataUrl;
              updates['govIdBackImageUrl'] = dataUrl;
            }
            if (result.pinCode != null && result.pinCode!.trim().isNotEmpty) {
              _pinCodeController.text = result.pinCode!.trim();
              _autoFilledKeys.add('pinCode');
              updates['pinCode'] = result.pinCode!.trim();
            }
          } else if (layout == DocumentSideClassification.panCard || finalType == GovIdType.pan) {
            successFeedback = '✓ PAN Card detected. Back side is not required!';
          } else if (layout == DocumentSideClassification.backOnly) {
            successFeedback = '✓ Back side detected! Address filled. Attach front side for name & photo.';
            if (result.address != null && result.address!.trim().isNotEmpty) {
              _addressController.text = result.address!.trim();
              _autoFilledKeys.add('address');
              updates['address'] = result.address!.trim();
            }
            if (result.pinCode != null && result.pinCode!.trim().isNotEmpty) {
              _pinCodeController.text = result.pinCode!.trim();
              _autoFilledKeys.add('pinCode');
              updates['pinCode'] = result.pinCode!.trim();
            }
          }
        });

        ref.read(registrationNotifierProvider.notifier).updateFields(updates);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  const Icon(Icons.check_circle_rounded, color: Colors.greenAccent),
                  const SizedBox(width: 8),
                  Expanded(child: Text(successFeedback)),
                ],
              ),
              backgroundColor: const Color(0xFF1E293B),
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
        return;
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle_rounded, color: Colors.greenAccent),
                const SizedBox(width: 8),
                Text(isBackSide
                    ? 'Address captured and pre-filled!'
                    : 'ID details scanned and filled successfully!'),
              ],
            ),
            backgroundColor: const Color(0xFF1E293B),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      // Even if OCR failed to read, the document is STILL validly attached!
      debugPrint('[OCR] _scanOrAttachGovId error: $e');
      final fallbackUpdates = <String, dynamic>{
        if (isBackSide) ...{
          'govIdBackDataUrl': dataUrl,
          'govIdBackImageUrl': dataUrl,
          'govIdBackImagePath': dataUrl,
        } else ...{
          'govIdType': _selectedGovIdType.name,
          'govIdDataUrl': dataUrl,
          'govIdImageUrl': dataUrl,
          'govIdImagePath': dataUrl,
        },
      };
      ref.read(registrationNotifierProvider.notifier).updateFields(fallbackUpdates);

      if (mounted) {
        final hint = _ocrErrorHint(e);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('ID document attached! $hint'),
            backgroundColor: const Color(0xFF1E293B),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isScanningId = false);
      }
    }
  }

  /// Returns a user-friendly hint based on the OCR error type.
  String _ocrErrorHint(Object e) {
    final msg = e.toString().toLowerCase();
    if (msg.contains('permission')) {
      return 'Camera permission was denied — please grant access in device Settings.';
    }
    if (msg.contains('format') || msg.contains('decode') || msg.contains('codec')) {
      return 'Unsupported image format. Try JPG or PNG.';
    }
    if (msg.contains('memory') || msg.contains('oom')) {
      return 'Image is too large — please use a smaller photo.';
    }
    return 'Please manually enter your ID number in the field below.';
  }

  void _handleBack(bool isGovIdVisible) {
    if (isGovIdVisible) {
      ref.read(registrationStepProvider.notifier).goTo(1);
    } else {
      if (context.canPop()) {
        context.pop();
      } else {
        context.go(Routes.login);
      }
    }
  }

  void _onNext() {
    if (!_formKey.currentState!.validate()) return;
    final hardBlock = _publicDupMatches.where((m) => m.isHardBlock).firstOrNull;
    if (hardBlock != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(hardBlock.message),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final customData = <String, String>{};
    for (final entry in _customControllers.entries) {
      customData[entry.key] = entry.value.text.trim();
    }

    ref.read(registrationNotifierProvider.notifier).updateFields({
      'name': _nameController.text.trim(),
      'fatherName': _fatherNameController.text.trim(),
      'dob': _dobController.text.trim(),
      'phone': _phoneController.text.trim(),
      'email': _emailController.text.trim().toLowerCase(),
      'govIdType': _selectedGovIdType.name,           // fixed: was missing
      'govIdNumber': _idNumberController.text.trim(),
      'address': _addressController.text.trim(),
      'pincode': _pinCodeController.text.trim(),
      'college': _collegeController.text.trim(),
      'course': _courseController.text.trim(),
      'bloodGroup': _bloodGroupController.text.trim(),
      'rollNumber': _rollNumberController.text.trim(),
      'emergencyContact': _emergencyContactController.text.trim(),
      'year': _yearController.text.trim(),
      'prep': _prepController.text.trim(),
      'gender': _gender,
      'customFields': customData,
    });

    ref.read(registrationStepProvider.notifier).goTo(3);
  }

  Widget? _buildValidationSuffix(String trackKey, String text) {
    if (text.trim().isEmpty) return null;

    final isAutoFilled = _autoFilledKeys.contains(trackKey);

    // 1. If entire document was verified via official QR Code:
    if (_isQrVerified && isAutoFilled) {
      return const Tooltip(
        message: 'Official ID QR Verified (100% Cryptographic Match) ✓',
        child: Icon(Icons.verified_rounded, color: Color(0xFF16A34A), size: 20),
      );
    }

    // 2. Government ID Number Checksum validation
    if (trackKey == 'govIdNumber') {
      final isValidId = GovIdValidator.isValid(_selectedGovIdType, text);
      if (isValidId) {
        return Tooltip(
          message: '${_selectedGovIdType.displayName} Verified (Checksum Valid) ✓',
          child: const Icon(Icons.verified_rounded, color: Color(0xFF16A34A), size: 20),
        );
      } else if (isAutoFilled) {
        return Tooltip(
          message: '${_selectedGovIdType.displayName} Checksum Mismatch (Please Check Digits)',
          child: Icon(Icons.warning_amber_rounded, color: Colors.amber.shade800, size: 20),
        );
      }
      return null;
    }

    // 3. For OCR auto-filled fields: Honest UI — NEVER show deceptive green checkmark!
    // Show gentle Blue magic-wand badge if plausible, or Amber warning if suspicious.
    if (isAutoFilled) {
      bool isPlausible = false;
      String reviewMessage = 'Auto-filled from ID — please review';

      switch (trackKey) {
        case 'name':
        case 'fatherName':
          isPlausible = GovIdValidator.isValidName(text);
          reviewMessage = isPlausible
              ? 'Auto-filled name (Please verify spelling)'
              : 'Suspicious name extracted — please check & correct';
          break;
        case 'dob':
          isPlausible = GovIdValidator.isValidDob(text);
          reviewMessage = isPlausible
              ? 'Auto-filled Date of Birth (Please review)'
              : 'Invalid Date format (DD/MM/YYYY expected)';
          break;
        case 'pinCode':
          isPlausible = GovIdValidator.isValidPinCode(text);
          reviewMessage = isPlausible
              ? 'Auto-filled PIN Code (Please review)'
              : 'Invalid 6-digit PIN code';
          break;
        case 'address':
          isPlausible = GovIdValidator.isValidAddress(text);
          reviewMessage = isPlausible
              ? 'Auto-filled address (Please review)'
              : 'Address text needs review';
          break;
        default:
          isPlausible = text.trim().isNotEmpty;
          reviewMessage = 'Auto-filled from ID (Please review)';
      }

      if (isPlausible) {
        return Tooltip(
          message: reviewMessage,
          child: const Icon(Icons.auto_fix_high_rounded, color: Color(0xFF2563EB), size: 19),
        );
      } else {
        return Tooltip(
          message: reviewMessage,
          child: Icon(Icons.warning_amber_rounded, color: Colors.amber.shade800, size: 20),
        );
      }
    }

    return null;
  }

  // Builds a field with strict validation status (Green tick if verified, Blue wand if auto-filled, Amber warning if failed)
  Widget _field({
    required TextEditingController controller,
    required String label,
    required String trackKey,
    IconData? icon,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
    int maxLines = 1,
    TextCapitalization capitalization = TextCapitalization.none,
    List<TextInputFormatter>? inputFormatters,
    String? helperText,
    String? hintText,
    TextInputAction? textInputAction,
    Iterable<String>? autofillHints,
  }) {
    final isAutoFilled = _autoFilledKeys.contains(trackKey);
    final text = controller.text;
    final isPlausible = trackKey == 'govIdNumber'
        ? GovIdValidator.isValid(_selectedGovIdType, text)
        : (trackKey == 'name' || trackKey == 'fatherName'
            ? GovIdValidator.isValidName(text)
            : (trackKey == 'pinCode'
                ? GovIdValidator.isValidPinCode(text)
                : (trackKey == 'dob'
                    ? GovIdValidator.isValidDob(text)
                    : (trackKey == 'address'
                        ? GovIdValidator.isValidAddress(text)
                        : text.trim().isNotEmpty))));

    Color? borderColor;
    if (isAutoFilled) {
      if (_isQrVerified || (trackKey == 'govIdNumber' && isPlausible)) {
        borderColor = Colors.green.shade500;
      } else if (isPlausible) {
        borderColor = const Color(0xFF60A5FA); // Gentle Blue for OCR auto-filled
      } else {
        borderColor = Colors.amber.shade600; // Amber warning for suspicious OCR
      }
    }

    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      textInputAction: textInputAction ?? (maxLines > 1 ? TextInputAction.newline : TextInputAction.next),
      autofillHints: autofillHints,
      maxLines: maxLines,
      textCapitalization: capitalization,
      inputFormatters: inputFormatters,
      decoration: InputDecoration(
        labelText: label,
        helperText: helperText,
        hintText: hintText,
        prefixIcon: icon != null ? Icon(icon) : null,
        border: const OutlineInputBorder(),
        suffixIcon: _buildValidationSuffix(trackKey, controller.text),
        enabledBorder: borderColor != null
            ? OutlineInputBorder(
                borderSide: BorderSide(
                  color: borderColor,
                  width: 1.5,
                ),
              )
            : null,
      ),
      validator: validator,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final autoCount = _autoFilledKeys.length;
    final hasOcr = autoCount > 0;

    final formConfigAsync = ref.watch(formConfigStreamProvider);
    final liveFormFields = formConfigAsync.value ?? FormConfigService.defaultBuiltinFields;
    _syncControllersWithConfig(liveFormFields);
    final isGovIdVisible = FormConfigService.isFieldVisible(liveFormFields, 'govId');
    final stepTitle = isGovIdVisible ? 'Step 2 of 6: Personal Details' : 'Step 1 of 5: Personal Details';
    final progressValue = isGovIdVisible ? 2 / 6 : 1 / 5;

    return Scaffold(
      appBar: AppBar(
        title: Text(stepTitle),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => _handleBack(isGovIdVisible),
        ),
      ),
      body: Column(
        children: [
          LinearProgressIndicator(value: progressValue),
          Expanded(
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: EdgeInsets.symmetric(
                horizontal: MediaQuery.of(context).size.width < 380 ? 16.0 : 24.0,
                vertical: 20.0,
              ),
              child: AutofillGroup(
                child: Form(
                  key: _formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Auto-fill banner (Honest UI: green strictly for QR, informative blue for OCR)
                    if (hasOcr) ...[
                      Container(
                        padding: const EdgeInsets.all(12),
                        margin: const EdgeInsets.only(bottom: 20),
                        decoration: BoxDecoration(
                          color: _isQrVerified ? const Color(0xFFECFDF5) : const Color(0xFFEFF6FF),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: _isQrVerified ? const Color(0xFF10B981) : const Color(0xFF93C5FD),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              _isQrVerified ? Icons.verified_rounded : Icons.auto_fix_high_rounded,
                              color: _isQrVerified ? const Color(0xFF10B981) : const Color(0xFF2563EB),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                _isQrVerified
                                    ? '✨ Official ID QR Verified: $autoCount field${autoCount == 1 ? '' : 's'} imported with 100% cryptographic accuracy. Please verify details below.'
                                    : '$autoCount field${autoCount == 1 ? '' : 's'} auto-filled from ID scan (marked with 🪄). Please review each field carefully before continuing.',
                                style: TextStyle(
                                  color: _isQrVerified ? const Color(0xFF065F46) : const Color(0xFF1E40AF),
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],

                    // ── Personal Info ──────────────────────────────────────
                    _sectionHeader(theme, 'Personal Information'),
                    const SizedBox(height: 12),

                    _field(
                      controller: _nameController,
                      label: _label('name', 'Full Name'),
                      hintText: 'e.g. Ashish Wagesh Chaudhari',
                      helperText: 'Full legal name as shown on Government ID',
                      trackKey: 'name',
                      icon: Icons.person_rounded,
                      capitalization: TextCapitalization.words,
                      autofillHints: const [AutofillHints.name],
                      validator: (v) => AppValidators.name(v, label: FormConfigService.getFieldLabel(_customFieldsConfig, 'name', 'Full Name')),
                    ),
                    if (FirebaseAuth.instance.currentUser?.displayName != null &&
                        _nameController.text.trim().isNotEmpty &&
                        _nameController.text.trim().toLowerCase() !=
                            (FirebaseAuth.instance.currentUser?.displayName ?? '').trim().toLowerCase() &&
                        _autoFilledKeys.contains('name')) ...[
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEFF6FF),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: const Color(0xFFBFDBFE)),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.info_outline_rounded, size: 16, color: Color(0xFF1D4ED8)),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'Using legal name from ID for official library pass (Google: ${FirebaseAuth.instance.currentUser?.displayName ?? ''})',
                                style: const TextStyle(fontSize: 11.5, color: Color(0xFF1E40AF), fontWeight: FontWeight.w500),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 14),

                    if (_isFieldVisible('fatherName')) ...[
                      _field(
                        controller: _fatherNameController,
                        label: _label('fatherName', "Father's / Guardian's Name"),
                        hintText: "e.g. Wagesh Chaudhari",
                        helperText: "Father or legal guardian's name",
                        trackKey: 'fatherName',
                        icon: Icons.family_restroom_rounded,
                        capitalization: TextCapitalization.words,
                        validator: (v) => AppValidators.name(
                          v,
                          required: _isFieldRequired('fatherName'),
                          label: "Father's / Guardian's Name",
                        ),
                      ),
                      const SizedBox(height: 14),
                    ],

                    // DOB + Gender (stacked on phone, row on desktop)
                    if (_isFieldVisible('dob') || _isFieldVisible('gender')) ...[
                      if (MediaQuery.of(context).size.width < 600) ...[
                        if (_isFieldVisible('dob')) ...[
                          GestureDetector(
                            onTap: () async {
                              final picked = await showDatePicker(
                                context: context,
                                initialDate: DateTime(2000, 1, 1),
                                firstDate: DateTime(1940),
                                lastDate: DateTime.now().subtract(const Duration(days: 365 * 4)),
                              );
                              if (picked != null && mounted) {
                                setState(() {
                                  _dobController.text = '${picked.day.toString().padLeft(2,'0')}/${picked.month.toString().padLeft(2,'0')}/${picked.year}';
                                  _autoFilledKeys.remove('dob');
                                });
                              }
                            },
                            child: AbsorbPointer(
                              child: TextFormField(
                                controller: _dobController,
                                validator: (v) {
                                  if (_isFieldRequired('dob') && (v == null || v.trim().isEmpty)) {
                                    return '${FormConfigService.getFieldLabel(_customFieldsConfig, 'dob', 'Date of Birth')} is required';
                                  }
                                  if (v != null && v.trim().isNotEmpty) {
                                    if (!GovIdValidator.isValidDob(v.trim())) {
                                      return 'Enter valid date (Age 10-100)';
                                    }
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  labelText: _label('dob', 'Date of Birth'),
                                  prefixIcon: const Icon(Icons.cake_rounded),
                                  border: const OutlineInputBorder(),
                                  suffixIcon: _buildValidationSuffix('dob', _dobController.text) ??
                                      const Icon(Icons.calendar_today_outlined, size: 18),
                                  enabledBorder: _autoFilledKeys.contains('dob')
                                      ? OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: _isQrVerified
                                                ? Colors.green.shade500
                                                : (GovIdValidator.isValidDob(_dobController.text)
                                                    ? const Color(0xFF60A5FA)
                                                    : Colors.amber.shade600),
                                            width: 1.5,
                                          ),
                                        )
                                      : null,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),
                        ],
                        if (_isFieldVisible('gender')) ...[
                          DropdownButtonFormField<String>(
                            initialValue: _gender,
                            decoration: InputDecoration(
                              labelText: _label('gender', 'Gender'),
                              prefixIcon: const Icon(Icons.people_outline_rounded),
                              border: const OutlineInputBorder(),
                            ),
                            items: const [
                              DropdownMenuItem(value: 'male', child: Text('Male')),
                              DropdownMenuItem(value: 'female', child: Text('Female')),
                              DropdownMenuItem(value: 'other', child: Text('Other')),
                            ],
                            onChanged: (v) {
                              if (v != null) setState(() => _gender = v);
                            },
                          ),
                          const SizedBox(height: 14),
                        ],
                      ] else ...[
                        Row(
                          children: [
                            if (_isFieldVisible('dob'))
                              Expanded(
                                child: GestureDetector(
                                  onTap: () async {
                                    final picked = await showDatePicker(
                                      context: context,
                                      initialDate: DateTime(2000, 1, 1),
                                      firstDate: DateTime(1940),
                                      lastDate: DateTime.now().subtract(const Duration(days: 365 * 4)),
                                    );
                                    if (picked != null && mounted) {
                                      setState(() {
                                        _dobController.text = '${picked.day.toString().padLeft(2,'0')}/${picked.month.toString().padLeft(2,'0')}/${picked.year}';
                                        _autoFilledKeys.remove('dob');
                                      });
                                    }
                                  },
                                  child: AbsorbPointer(
                                    child: TextFormField(
                                      controller: _dobController,
                                      validator: (v) {
                                        if (_isFieldRequired('dob') && (v == null || v.trim().isEmpty)) {
                                          return 'Date of birth is required';
                                        }
                                        if (v != null && v.trim().isNotEmpty) {
                                          if (!GovIdValidator.isValidDob(v.trim())) {
                                            return 'Enter valid date (Age 10-100)';
                                          }
                                        }
                                        return null;
                                      },
                                      decoration: InputDecoration(
                                        labelText: _label('dob', 'Date of Birth'),
                                        prefixIcon: const Icon(Icons.cake_rounded),
                                        border: const OutlineInputBorder(),
                                        suffixIcon: _buildValidationSuffix('dob', _dobController.text) ??
                                            const Icon(Icons.calendar_today_outlined, size: 18),
                                        enabledBorder: _autoFilledKeys.contains('dob')
                                            ? OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: _isQrVerified
                                                      ? Colors.green.shade500
                                                      : (GovIdValidator.isValidDob(_dobController.text)
                                                          ? const Color(0xFF60A5FA)
                                                          : Colors.amber.shade600),
                                                  width: 1.5,
                                                ),
                                              )
                                            : null,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            if (_isFieldVisible('dob') && _isFieldVisible('gender'))
                              const SizedBox(width: 12),
                            if (_isFieldVisible('gender'))
                              Expanded(
                                child: DropdownButtonFormField<String>(
                                  initialValue: _gender,
                                  decoration: InputDecoration(
                                    labelText: _label('gender', 'Gender'),
                                    prefixIcon: const Icon(Icons.people_outline_rounded),
                                    border: const OutlineInputBorder(),
                                  ),
                                  items: const [
                                    DropdownMenuItem(
                                        value: 'male', child: Text('Male')),
                                    DropdownMenuItem(
                                        value: 'female', child: Text('Female')),
                                    DropdownMenuItem(
                                        value: 'other', child: Text('Other')),
                                  ],
                                  onChanged: (v) {
                                    if (v != null) setState(() => _gender = v);
                                  },
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 14),
                      ],
                    ],
                    if (_isFieldVisible('gender')) ...[
                      Container(
                        margin: const EdgeInsets.only(bottom: 14),
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                        decoration: BoxDecoration(
                          color: (_gender == 'male' ? const Color(0xFFEFF6FF) : const Color(0xFFFDF2F8)),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: (_gender == 'male' ? const Color(0xFFBFDBFE) : const Color(0xFFFBCFE8)),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              _gender == 'male' ? Icons.male_rounded : Icons.female_rounded,
                              size: 16,
                              color: _gender == 'male' ? const Color(0xFF2563EB) : const Color(0xFFDB2777),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'Desks on the floor map are dynamically filtered according to hall gender rules.',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  color: _gender == 'male' ? const Color(0xFF1E40AF) : const Color(0xFF9D174D),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],

                    // Blood Group
                    if (_isFieldVisible('bloodGroup')) ...[
                      DropdownButtonFormField<String>(
                        initialValue: _bloodGroupController.text.isNotEmpty ? _bloodGroupController.text : null,
                        decoration: InputDecoration(
                          labelText: _label('bloodGroup', 'Blood Group'),
                          prefixIcon: const Icon(Icons.bloodtype_rounded),
                          border: const OutlineInputBorder(),
                        ),
                        hint: const Text('Select Blood Group'),
                        validator: _isFieldRequired('bloodGroup')
                            ? (v) => (v == null || v.trim().isEmpty)
                                ? '${FormConfigService.getFieldLabel(_customFieldsConfig, 'bloodGroup', 'Blood Group')} is required'
                                : null
                            : null,
                        items: const [
                          DropdownMenuItem(value: 'A+', child: Text('A+')),
                          DropdownMenuItem(value: 'A-', child: Text('A-')),
                          DropdownMenuItem(value: 'B+', child: Text('B+')),
                          DropdownMenuItem(value: 'B-', child: Text('B-')),
                          DropdownMenuItem(value: 'AB+', child: Text('AB+')),
                          DropdownMenuItem(value: 'AB-', child: Text('AB-')),
                          DropdownMenuItem(value: 'O+', child: Text('O+')),
                          DropdownMenuItem(value: 'O-', child: Text('O-')),
                        ],
                        onChanged: (v) {
                          if (v != null) setState(() => _bloodGroupController.text = v);
                        },
                      ),
                      const SizedBox(height: 14),
                    ],

                    // Category-aware custom fields for Personal Details
                    _buildCategoryCustomFields(FormFieldCategory.personal),

                    // ── Contact ────────────────────────────────────────────
                    _sectionHeader(theme, 'Contact'),
                    const SizedBox(height: 12),

                    _field(
                      controller: _phoneController,
                      label: _label('phone', 'Mobile Phone'),
                      hintText: 'e.g. 9823456789',
                      helperText: '10-digit number for WhatsApp updates & admission alerts',
                      trackKey: 'phone',
                      icon: Icons.phone_android_rounded,
                      keyboardType: TextInputType.phone,
                      autofillHints: const [AutofillHints.telephoneNumber],
                      inputFormatters: AppValidators.phoneFormatters,
                      validator: (v) => AppValidators.phone(v, label: FormConfigService.getFieldLabel(_customFieldsConfig, 'phone', 'Phone number')),
                    ),
                    if (_isFieldVisible('email')) ...[
                      const SizedBox(height: 14),
                      _field(
                        controller: _emailController,
                        label: _label('email', 'Email Address'),
                        hintText: 'e.g. student@gmail.com',
                        helperText: 'For digital receipts, renewal reminders & approval updates',
                        trackKey: 'email',
                        icon: Icons.email_outlined,
                        keyboardType: TextInputType.emailAddress,
                        autofillHints: const [AutofillHints.email],
                        validator: (v) => AppValidators.email(
                          v,
                          required: _isFieldRequired('email'),
                        ),
                      ),
                    ],
                    if (_isFieldVisible('emergencyContact')) ...[
                      const SizedBox(height: 14),
                      _field(
                        controller: _emergencyContactController,
                        label: _label('emergencyContact', 'Emergency Contact Number'),
                        hintText: 'e.g. 9876543210',
                        helperText: 'Parents or family emergency contact number',
                        trackKey: 'emergencyContact',
                        icon: Icons.emergency_rounded,
                        keyboardType: TextInputType.phone,
                        inputFormatters: AppValidators.phoneFormatters,
                        validator: (v) => AppValidators.emergencyPhone(
                          v,
                          primaryPhone: _phoneController.text,
                          required: _isFieldRequired('emergencyContact'),
                        ),
                      ),
                    ],
                    _buildPublicDuplicateBanner(),
                    const SizedBox(height: 24),

                    // ── ID Details ─────────────────────────────────────────
                    if (_isFieldVisible('govId')) ...[
                      _sectionHeader(theme, 'Government ID Verification'),
                      const SizedBox(height: 12),

                      DropdownButtonFormField<GovIdType>(
                        initialValue: _selectedGovIdType,
                        decoration: const InputDecoration(
                          labelText: 'Government ID Type *',
                          prefixIcon: Icon(Icons.badge_rounded),
                          border: OutlineInputBorder(),
                        ),
                        items: GovIdType.values.map((t) => DropdownMenuItem(
                          value: t,
                          child: Text(t.displayName),
                        )).toList(),
                        onChanged: (v) {
                          if (v != null) {
                            setState(() {
                              _selectedGovIdType = v;
                              _idNumberController.text = GovIdValidator.format(v, _idNumberController.text);
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 14),

                      _field(
                        controller: _idNumberController,
                        label: _isFieldRequired('govId')
                            ? '${_selectedGovIdType.displayName} Number *'
                            : '${_selectedGovIdType.displayName} Number',
                        trackKey: 'govIdNumber',
                        hintText: _selectedGovIdType.placeholder,
                        helperText: _selectedGovIdType.helperText,
                        icon: Icons.credit_card_rounded,
                        capitalization: GovIdValidator.textCapitalization(_selectedGovIdType),
                        keyboardType: GovIdValidator.keyboardType(_selectedGovIdType),
                        inputFormatters: GovIdValidator.inputFormatters(_selectedGovIdType),
                        validator: (v) => GovIdValidator.validate(
                          _selectedGovIdType,
                          v,
                          isRequired: _isFieldRequired('govId'),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Single-Upload Document Attachment Section
                      Builder(
                        builder: (context) {
                          final regData = ref.watch(registrationNotifierProvider);
                          final frontUrl = (regData['govIdImageUrl'] ?? regData['govIdDataUrl'] ?? '').toString();
                          final backUrl = (regData['govIdBackImageUrl'] ?? regData['govIdBackDataUrl'] ?? '').toString();
                          final hasFront = frontUrl.isNotEmpty;
                          final hasBack = backUrl.isNotEmpty;
                          final hasTwoSides = _selectedGovIdType == GovIdType.aadhaar ||
                              _selectedGovIdType == GovIdType.drivingLicence ||
                              _selectedGovIdType == GovIdType.voterId ||
                              _selectedGovIdType == GovIdType.passport;

                          if (_isScanningId) {
                            return Container(
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: theme.colorScheme.primaryContainer.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: theme.colorScheme.primary.withValues(alpha: 0.3)),
                              ),
                              child: Row(
                                children: [
                                  const SizedBox(
                                    width: 24,
                                    height: 24,
                                    child: CircularProgressIndicator(strokeWidth: 2.5),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Text(
                                      _scanStatusMessage.isNotEmpty
                                          ? _scanStatusMessage
                                          : 'Analyzing document...',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: theme.colorScheme.primary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }

                          if (hasFront) {
                            return Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: const Color(0xFFECFDF5),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: const Color(0xFFA7F3D0), width: 1.5),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      const Icon(Icons.verified_rounded, color: Color(0xFF059669), size: 20),
                                      const SizedBox(width: 8),
                                      const Expanded(
                                        child: Text(
                                          'ID Document Attached (Single-Upload Verified)',
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 13.5,
                                            color: Color(0xFF065F46),
                                          ),
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFD1FAE5),
                                          borderRadius: BorderRadius.circular(9999),
                                        ),
                                        child: Text(
                                          _selectedGovIdType.displayName,
                                          style: const TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFF047857),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  const Text(
                                    'Securely encrypted and stored. You do not need to re-upload your ID in any subsequent step.',
                                    style: TextStyle(fontSize: 12, color: Color(0xFF047857), height: 1.3),
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    children: [
                                      // Front thumbnail
                                      GestureDetector(
                                        onTap: () => ImageService.showImageViewer(context, imageUrl: frontUrl, title: 'Front ID Preview'),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(10),
                                          child: Stack(
                                            children: [
                                              DocumentPickerService.isPdf(frontUrl)
                                                   ? Container(
                                                       width: 84,
                                                       height: 56,
                                                       decoration: BoxDecoration(
                                                         color: const Color(0xFFFEF2F2),
                                                         borderRadius: BorderRadius.circular(10),
                                                         border: Border.all(color: const Color(0xFFFECACA)),
                                                       ),
                                                       child: const Center(
                                                         child: Column(
                                                           mainAxisSize: MainAxisSize.min,
                                                           children: [
                                                             Icon(Icons.picture_as_pdf_rounded, color: Colors.red, size: 22),
                                                             Text('PDF', style: TextStyle(color: Colors.red, fontSize: 9, fontWeight: FontWeight.bold)),
                                                           ],
                                                         ),
                                                       ),
                                                     )
                                                   : ImageService.buildImageWidget(frontUrl, width: 84, height: 56),
                                              Positioned(
                                                bottom: 2,
                                                left: 2,
                                                child: Container(
                                                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                                                  decoration: BoxDecoration(
                                                    color: Colors.black.withValues(alpha: 0.65),
                                                    borderRadius: BorderRadius.circular(4),
                                                  ),
                                                  child: const Text(
                                                    'FRONT',
                                                    style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      if (hasBack) ...[
                                        const SizedBox(width: 10),
                                        GestureDetector(
                                          onTap: () => ImageService.showImageViewer(context, imageUrl: backUrl, title: 'Back ID Preview'),
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(10),
                                            child: Stack(
                                              children: [
                                                DocumentPickerService.isPdf(backUrl)
                                                   ? Container(
                                                       width: 84,
                                                       height: 56,
                                                       decoration: BoxDecoration(
                                                         color: const Color(0xFFFEF2F2),
                                                         borderRadius: BorderRadius.circular(10),
                                                         border: Border.all(color: const Color(0xFFFECACA)),
                                                       ),
                                                       child: const Center(
                                                         child: Column(
                                                           mainAxisSize: MainAxisSize.min,
                                                           children: [
                                                             Icon(Icons.picture_as_pdf_rounded, color: Colors.red, size: 22),
                                                             Text('PDF', style: TextStyle(color: Colors.red, fontSize: 9, fontWeight: FontWeight.bold)),
                                                           ],
                                                         ),
                                                       ),
                                                     )
                                                   : ImageService.buildImageWidget(backUrl, width: 84, height: 56),
                                                Positioned(
                                                  bottom: 2,
                                                  left: 2,
                                                  child: Container(
                                                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                                                    decoration: BoxDecoration(
                                                      color: Colors.black.withValues(alpha: 0.65),
                                                      borderRadius: BorderRadius.circular(4),
                                                    ),
                                                    child: const Text(
                                                      'BACK',
                                                      style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                      const Spacer(),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.end,
                                        children: [
                                          OutlinedButton.icon(
                                            style: OutlinedButton.styleFrom(
                                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                              visualDensity: VisualDensity.compact,
                                              foregroundColor: const Color(0xFF047857),
                                              side: const BorderSide(color: Color(0xFF059669)),
                                            ),
                                            onPressed: () => _pickSourceAndScan(isBack: false),
                                            icon: const Icon(Icons.refresh_rounded, size: 16),
                                            label: const Text('Replace ID', style: TextStyle(fontSize: 12)),
                                          ),
                                          if (hasTwoSides && !hasBack && !_isSinglePageCombinedId) ...[
                                            const SizedBox(height: 6),
                                            TextButton.icon(
                                              style: TextButton.styleFrom(
                                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                visualDensity: VisualDensity.compact,
                                                foregroundColor: const Color(0xFF047857),
                                              ),
                                              onPressed: () => _pickSourceAndScan(isBack: true),
                                              icon: const Icon(Icons.add_photo_alternate_outlined, size: 15),
                                              label: const Text('+ Add Back Side', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                                            ),
                                          ],
                                        ],
                                      ),
                                    ],
                                  ),
                                  if (hasTwoSides && !hasBack)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 8),
                                      child: InkWell(
                                        onTap: () => setState(() => _isSinglePageCombinedId = !_isSinglePageCombinedId),
                                        borderRadius: BorderRadius.circular(8),
                                        child: Row(
                                          children: [
                                            SizedBox(
                                              width: 20,
                                              height: 20,
                                              child: Checkbox(
                                                value: _isSinglePageCombinedId,
                                                onChanged: (v) => setState(() => _isSinglePageCombinedId = v ?? false),
                                                visualDensity: VisualDensity.compact,
                                              ),
                                            ),
                                            const SizedBox(width: 8),
                                            const Expanded(
                                              child: Text(
                                                'Front & Back are on one page (e.g. Passport / e-Aadhaar)',
                                                style: TextStyle(fontSize: 11.5),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            );
                          }

                          // Unattached: Show intuitive Scan/Attach box
                          return Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: theme.dividerColor.withValues(alpha: 0.35),
                                width: 1.2,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 18,
                                      backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.12),
                                      child: Icon(Icons.document_scanner_rounded, size: 20, color: theme.colorScheme.primary),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Builder(
                                            builder: (_) {
                                              final typeName = _selectedGovIdType.displayName;
                                              final cleanLabel = typeName.toLowerCase().contains('card') || typeName.toLowerCase().contains('id')
                                                  ? 'Attach $typeName'
                                                  : 'Attach $typeName Card';
                                              return Text(
                                                cleanLabel,
                                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5),
                                              );
                                            },
                                          ),
                                          Text(
                                            'Single upload: Auto-fills details & attaches proof',
                                            style: TextStyle(fontSize: 11.5, color: theme.colorScheme.onSurfaceVariant),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    Expanded(
                                      child: OutlinedButton.icon(
                                        style: OutlinedButton.styleFrom(
                                          padding: const EdgeInsets.symmetric(vertical: 10),
                                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                        ),
                                        onPressed: () => _scanOrAttachGovId(ImageSource.camera),
                                        icon: const Icon(Icons.camera_alt_rounded, size: 18),
                                        label: const Text('Take Photo', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold)),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: OutlinedButton.icon(
                                        style: OutlinedButton.styleFrom(
                                          padding: const EdgeInsets.symmetric(vertical: 10),
                                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                        ),
                                        onPressed: () => _scanOrAttachGovId(ImageSource.gallery),
                                        icon: const Icon(Icons.upload_file_rounded, size: 18),
                                        label: const Text('Upload File', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold)),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 14),
                    ],
                    // Category-aware custom fields for Government ID & KYC (render even if govId built-in is hidden)
                    if (FormConfigService.getCustomFieldsForCategory(_customFieldsConfig, FormFieldCategory.govId).isNotEmpty) ...[
                      if (!_isFieldVisible('govId')) ...[
                        _sectionHeader(theme, 'Identity & KYC Details'),
                        const SizedBox(height: 12),
                      ],
                      _buildCategoryCustomFields(FormFieldCategory.govId),
                      const SizedBox(height: 10),
                    ],

                    // ── Address ────────────────────────────────────────────
                    if (_isFieldVisible('address') || _isFieldVisible('pincode') || _isFieldVisible('pinCode')) ...[
                      _sectionHeader(theme, 'Address Details'),
                      const SizedBox(height: 12),

                      if (_isFieldVisible('address')) ...[
                        _field(
                          controller: _addressController,
                          label: _label('address', 'Address'),
                          hintText: 'e.g. Near Bus Stand, Station Road',
                          helperText: 'Permanent or current hostel/PG residential address',
                          trackKey: 'address',
                          icon: Icons.home_outlined,
                          maxLines: 2,
                          autofillHints: const [AutofillHints.fullStreetAddress],
                          validator: (v) => AppValidators.address(
                            v,
                            required: _isFieldRequired('address'),
                            label: FormConfigService.getFieldLabel(_customFieldsConfig, 'address', 'Address'),
                          ),
                        ),
                      ],
                      if (_isFieldVisible('pincode') || _isFieldVisible('pinCode')) ...[
                        if (_isFieldVisible('address')) const SizedBox(height: 14),
                        _field(
                          controller: _pinCodeController,
                          label: _label('pincode', 'PIN Code'),
                          hintText: 'e.g. 431515',
                          helperText: '6-digit area postal PIN code',
                          trackKey: 'pinCode',
                          icon: Icons.pin_drop_outlined,
                          keyboardType: TextInputType.number,
                          autofillHints: const [AutofillHints.postalCode],
                          inputFormatters: AppValidators.pincodeFormatters,
                          validator: (v) => AppValidators.pinCode(
                            v,
                            required: _isFieldRequired('pincode') || _isFieldRequired('pinCode'),
                            label: FormConfigService.getFieldLabel(_customFieldsConfig, 'pincode', 'PIN code'),
                          ),
                        ),
                      ],
                      const SizedBox(height: 14),
                    ],
                    // Category-aware custom fields for Contact & Residence (independent of address built-in toggle)
                    if (FormConfigService.getCustomFieldsForCategory(_customFieldsConfig, FormFieldCategory.contact).isNotEmpty) ...[
                      _buildCategoryCustomFields(FormFieldCategory.contact),
                      const SizedBox(height: 10),
                    ],

                    // ── Academic & Competitive Goals ─────────────────────────
                    if (_isFieldVisible('prep') ||
                        _isFieldVisible('college') ||
                        _isFieldVisible('course') ||
                        _isFieldVisible('year') ||
                        _isFieldVisible('rollNumber') ||
                        FormConfigService.getCustomFieldsForCategory(_customFieldsConfig, FormFieldCategory.academics).isNotEmpty) ...[
                      _sectionHeader(theme, 'Academic & Competitive Goals'),
                      const SizedBox(height: 12),

                      if (_isFieldVisible('prep')) ...[
                        _field(
                          controller: _prepController,
                          label: _label('prep', 'Exam / Target Course'),
                          hintText: 'e.g. MPSC, UPSC, NEET, JEE, Banking, RTO, CA',
                          helperText: 'Competitive exam or study target',
                          trackKey: 'prep',
                          icon: Icons.military_tech_rounded,
                          validator: _requiredValidator('prep'),
                        ),
                        const SizedBox(height: 14),
                      ],

                      if (_isFieldVisible('college') || _isFieldVisible('course')) ...[
                        if (MediaQuery.of(context).size.width < 600) ...[
                          if (_isFieldVisible('college')) ...[
                            _field(
                              controller: _collegeController,
                              label: _label('college', 'College / Institute'),
                              hintText: 'e.g. Govt Degree College',
                              helperText: 'Current College or University',
                              trackKey: 'college',
                              icon: Icons.school_outlined,
                              validator: _requiredValidator('college'),
                            ),
                            const SizedBox(height: 14),
                          ],
                          if (_isFieldVisible('course')) ...[
                            _field(
                              controller: _courseController,
                              label: _label('course', 'Course / Degree'),
                              hintText: 'e.g. B.Sc, B.Tech, MBA',
                              helperText: 'Current Degree or Branch',
                              trackKey: 'course',
                              icon: Icons.menu_book_outlined,
                              validator: _requiredValidator('course'),
                            ),
                            const SizedBox(height: 14),
                          ],
                        ] else ...[
                          Row(
                            children: [
                              if (_isFieldVisible('college'))
                                Expanded(
                                  child: _field(
                                    controller: _collegeController,
                                    label: _label('college', 'College / Institute'),
                                    hintText: 'e.g. Govt Degree College',
                                    helperText: 'Current College or University',
                                    trackKey: 'college',
                                    icon: Icons.school_outlined,
                                    validator: _requiredValidator('college'),
                                  ),
                                ),
                              if (_isFieldVisible('college') && _isFieldVisible('course'))
                                const SizedBox(width: 12),
                              if (_isFieldVisible('course'))
                                Expanded(
                                  child: _field(
                                    controller: _courseController,
                                    label: _label('course', 'Course / Degree'),
                                    hintText: 'e.g. B.Sc, B.Tech, MBA',
                                    helperText: 'Current Degree or Branch',
                                    trackKey: 'course',
                                    icon: Icons.menu_book_outlined,
                                    validator: _requiredValidator('course'),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 14),
                        ],
                      ],

                      if (_isFieldVisible('year') || _isFieldVisible('rollNumber')) ...[
                        if (MediaQuery.of(context).size.width < 600) ...[
                          if (_isFieldVisible('year')) ...[
                            _field(
                              controller: _yearController,
                              label: _label('year', 'Study Year / Semester'),
                              hintText: 'e.g. 2nd Year / 4th Sem',
                              helperText: 'Academic year of study',
                              trackKey: 'year',
                              icon: Icons.calendar_today_outlined,
                              validator: _requiredValidator('year'),
                            ),
                            const SizedBox(height: 14),
                          ],
                          if (_isFieldVisible('rollNumber')) ...[
                            _field(
                              controller: _rollNumberController,
                              label: _label('rollNumber', 'Roll / Enroll No.'),
                              hintText: 'e.g. 2024-ME-042',
                              helperText: 'College roll / ID',
                              trackKey: 'rollNumber',
                              icon: Icons.badge_outlined,
                              validator: _requiredValidator('rollNumber'),
                            ),
                            const SizedBox(height: 14),
                          ],
                        ] else ...[
                          Row(
                            children: [
                              if (_isFieldVisible('year'))
                                Expanded(
                                  child: _field(
                                    controller: _yearController,
                                    label: _label('year', 'Study Year / Semester'),
                                    hintText: 'e.g. 2nd Year / 4th Sem',
                                    helperText: 'Academic year of study',
                                    trackKey: 'year',
                                    icon: Icons.calendar_today_outlined,
                                    validator: _requiredValidator('year'),
                                  ),
                                ),
                              if (_isFieldVisible('year') && _isFieldVisible('rollNumber'))
                                const SizedBox(width: 12),
                              if (_isFieldVisible('rollNumber'))
                                Expanded(
                                  child: _field(
                                    controller: _rollNumberController,
                                    label: _label('rollNumber', 'Roll / Enroll No.'),
                                    hintText: 'e.g. 2024-ME-042',
                                    helperText: 'College roll / ID',
                                    trackKey: 'rollNumber',
                                    icon: Icons.badge_outlined,
                                    validator: _requiredValidator('rollNumber'),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 14),
                        ],
                      ],
                      // Category-aware custom fields for Academic & Competitive Goals
                      _buildCategoryCustomFields(FormFieldCategory.academics),
                      const SizedBox(height: 10),
                    ],

                    // Custom & Additional Fields (Category: custom)
                    _buildCategoryCustomFields(FormFieldCategory.custom, showSectionHeader: true, theme: theme),

                    const SizedBox(height: 24),

                    // Bilingual Legal Notice & Trust Badge
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: Wrap(
                          alignment: WrapAlignment.center,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: 4,
                          runSpacing: 2,
                          children: [
                            Icon(
                              Icons.verified_user_outlined,
                              size: 13,
                              color: theme.colorScheme.outline,
                            ),
                            Text(
                              'Protected by Study Centre Guidelines •',
                              style: theme.textTheme.bodySmall?.copyWith(
                                fontSize: 11,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                            CozyPressable(
                              onTap: () => context.push(Routes.terms),
                              pressScale: 0.95,
                              child: Text(
                                'Terms (नियम)',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: theme.colorScheme.primary,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ),
                            Text(
                              '•',
                              style: TextStyle(
                                fontSize: 11,
                                color: theme.colorScheme.outlineVariant,
                              ),
                            ),
                            CozyPressable(
                              onTap: () => context.push(Routes.privacyPolicy),
                              pressScale: 0.95,
                              child: Text(
                                'Privacy (गोपनीयता)',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: theme.colorScheme.primary,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Navigation buttons (Responsive layout)
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final screenWidth = MediaQuery.of(context).size.width;
                        final isSmallPhone = constraints.maxWidth < 360 || screenWidth < 380;
                        if (isSmallPhone) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              FilledButton(
                                onPressed: _onNext,
                                style: FilledButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(vertical: 14),
                                ),
                                child: const Text('Next: Profile Photo ➔'),
                              ),
                              const SizedBox(height: 10),
                              OutlinedButton(
                                onPressed: () => _handleBack(isGovIdVisible),
                                style: OutlinedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(vertical: 14),
                                ),
                                child: const Text('Back'),
                              ),
                            ],
                          );
                        }
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            OutlinedButton(
                              onPressed: () => _handleBack(isGovIdVisible),
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 24, vertical: 14),
                              ),
                              child: const Text('Back'),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: FilledButton(
                                onPressed: _onNext,
                                style: FilledButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20, vertical: 14),
                                ),
                                child: const Text(
                                  'Next: Profile Photo ➔',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionHeader(ThemeData theme, String title) {
    return Row(
      children: [
        Container(
          width: 14,
          height: 1,
          color: theme.colorScheme.outlineVariant,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            title,
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Expanded(
          child: Divider(color: theme.colorScheme.outlineVariant, height: 1),
        ),
      ],
    );
  }
}
