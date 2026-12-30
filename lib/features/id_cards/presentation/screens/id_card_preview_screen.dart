import 'dart:math' as math;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:study_library/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:study_library/models/student_model.dart';
import 'package:study_library/models/library_model.dart';
import 'package:study_library/models/id_card_template_model.dart';
import 'package:study_library/services/image_service.dart';
import 'package:study_library/services/form_config_service.dart';
import 'package:study_library/services/whatsapp_service.dart';
import 'package:study_library/core/utils/app_haptics.dart';
import 'package:study_library/features/settings/presentation/screens/id_card_customizer_screen.dart';
import 'package:study_library/features/settings/presentation/providers/settings_provider.dart';
import 'package:study_library/core/widgets/brand_color_picker_dialog.dart';
import 'package:study_library/core/widgets/organisational_seal_stamp.dart';
import 'package:study_library/features/auth/presentation/providers/auth_provider.dart';
import 'package:study_library/core/utils/seat_helper.dart';
import 'package:study_library/core/utils/app_date_utils.dart';
import 'package:go_router/go_router.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/core/utils/error_formatter.dart';

class IdCardPreviewScreen extends ConsumerStatefulWidget {
  final StudentModel student;
  final String? seatLabel;
  final String? sectionName;
  final String? planName;
  final bool isStudent;

  const IdCardPreviewScreen({
    super.key,
    required this.student,
    this.seatLabel,
    this.sectionName,
    this.planName,
    this.isStudent = false,
  });

  @override
  ConsumerState<IdCardPreviewScreen> createState() => _IdCardPreviewScreenState();
}

class _IdCardPreviewScreenState extends ConsumerState<IdCardPreviewScreen>
    with SingleTickerProviderStateMixin {
  String? _selectedTheme;
  bool _isSavingTheme = false;

  late AnimationController _flipController;
  late Animation<double> _flipAnimation;
  bool _showBack = false;

  String? _resolveOfficialStampUrl(IdCardTemplateSettings settings) {
    final receiptSettings = ref.watch(receiptTemplateStreamProvider).value;
    final rawReceiptStamp = (receiptSettings?['stampUrl'] as String?)?.trim();
    final receiptStampEnabled = (receiptSettings?['stampEnabled'] as bool?) ??
        (rawReceiptStamp != null && rawReceiptStamp.isNotEmpty);
    if (receiptStampEnabled && rawReceiptStamp != null && rawReceiptStamp.isNotEmpty) {
      return rawReceiptStamp;
    }
    if (settings.stampUrl != null && settings.stampUrl!.trim().isNotEmpty) {
      return settings.stampUrl!.trim();
    }
    return null;
  }

  static const List<Map<String, dynamic>> _themeOptions = [
    {
      'id': 'crimsonExecutive',
      'name': 'Crimson',
      'color': Color(0xFF881337),
    },
    {
      'id': 'royalNavy',
      'name': 'Royal Navy',
      'color': Color(0xFF1E3A8A),
    },
    {
      'id': 'emeraldAcademic',
      'name': 'Emerald',
      'color': Color(0xFF065F46),
    },
    {
      'id': 'darkSlate',
      'name': 'Slate Modern',
      'color': Color(0xFF1E293B),
    },
    {
      'id': 'amberClassic',
      'name': 'Amber Classic',
      'color': Color(0xFF78350F),
    },
    {
      'id': 'amethystPurple',
      'name': 'Amethyst Purple',
      'color': Color(0xFF4C1D95),
    },
    {
      'id': 'customBrand',
      'name': 'Library Brand',
      'color': null,
    },
  ];

  @override
  void initState() {
    super.initState();
    _flipController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );
    _flipAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _flipController, curve: Curves.easeInOutBack),
    )..addListener(() {
        if (_flipAnimation.value >= 0.5 && !_showBack) {
          setState(() => _showBack = true);
        } else if (_flipAnimation.value < 0.5 && _showBack) {
          setState(() => _showBack = false);
        }
      });
  }

  @override
  void dispose() {
    _flipController.dispose();
    super.dispose();
  }

  void _toggleFlip() {
    AppHaptics.medium();
    if (_flipController.isCompleted) {
      _flipController.reverse();
    } else {
      _flipController.forward();
    }
  }

  List<Color> _getThemeGradient(String themeId, Color libraryAccent) {
    final cleanHex = themeId.replaceAll('#', '').trim();
    if (cleanHex.length == 6 || cleanHex.length == 8) {
      final parsed = int.tryParse(cleanHex.length == 6 ? 'FF$cleanHex' : cleanHex, radix: 16);
      if (parsed != null) {
        final c = Color(parsed);
        return [c, Color.lerp(c, Colors.black, 0.45) ?? Colors.black];
      }
    }
    switch (themeId) {
      case 'royalNavy':
        return const [Color(0xFF1E3A8A), Color(0xFF0F172A)];
      case 'emeraldAcademic':
        return const [Color(0xFF065F46), Color(0xFF022C22)];
      case 'darkSlate':
        return const [Color(0xFF1E293B), Color(0xFF0F172A)];
      case 'amberClassic':
        return const [Color(0xFF78350F), Color(0xFF451A03)];
      case 'amethystPurple':
        return const [Color(0xFF4C1D95), Color(0xFF1E1B4B)];
      case 'customBrand':
        return [libraryAccent, Color.lerp(libraryAccent, Colors.black, 0.45) ?? Colors.black];
      case 'crimsonExecutive':
      default:
        return const [Color(0xFF881337), Color(0xFF4C0519)];
    }
  }

  Future<void> _saveAsDefault(String themeId, String themeName) async {
    final libraryId = ref.read(currentLibraryIdProvider);
    if (libraryId == null || libraryId.isEmpty) return;

    setState(() => _isSavingTheme = true);
    try {
      await FirebaseFirestore.instance
          .collection('libraries')
          .doc(libraryId)
          .collection('settings')
          .doc('id_card_template')
          .set({
        'cardTheme': themeId,
        'customColorHex': themeId.startsWith('#') ? themeId : FieldValue.delete(),
      }, SetOptions(merge: true));

      ref.invalidate(idCardTemplateProvider);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle_rounded, color: Colors.white, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text('"$themeName" is now the default ID Card style for this library!'),
                ),
              ],
            ),
            backgroundColor: Colors.green.shade700,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'announcement');
      }
    } finally {
      if (mounted) setState(() => _isSavingTheme = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final libraryAsync = ref.watch(currentLibraryProvider);
    final templateAsync = ref.watch(idCardTemplateProvider);

    final library = libraryAsync.value;
    final savedSettings = templateAsync.value ?? const IdCardTemplateSettings();

    if (library == null) {
      return Scaffold(
        appBar: AppBar(title: Text(AppLocalizations.of(context)?.digitalIdCardTitle ?? 'Digital Student ID Card')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    final isStudentRole = ref.watch(userRoleProvider) == AppUserRole.student;
    final isStudentMode = widget.isStudent || isStudentRole;

    // Student strictly views the saved library default; Admin can preview & customize themes
    final activeTheme = isStudentMode
        ? (savedSettings.customColorHex ?? savedSettings.cardTheme)
        : (_selectedTheme ?? (savedSettings.customColorHex ?? savedSettings.cardTheme));

    final activeThemeInfo = _themeOptions.firstWhere(
      (t) => t['id'] == activeTheme,
      orElse: () => {
        'id': activeTheme,
        'name': activeTheme.startsWith('#') ? 'Custom ($activeTheme)' : activeTheme,
        'color': activeTheme.startsWith('#')
            ? Color(int.parse('FF${activeTheme.replaceAll('#', '')}', radix: 16))
            : null,
      },
    );

    final isDifferentFromDefault = !isStudentMode && activeTheme != (savedSettings.customColorHex ?? savedSettings.cardTheme);

    final effectiveStatus = widget.student.effectiveMembershipStatus;
    final isExpired = effectiveStatus == MembershipStatus.expired;
    final isGrace = effectiveStatus == MembershipStatus.grace;
    final isBlocked = effectiveStatus == MembershipStatus.blocked;
    final isInactive = effectiveStatus == MembershipStatus.inactive ||
        effectiveStatus == MembershipStatus.archived;
    final isPaymentPending = !isInactive &&
        !isExpired &&
        !isGrace &&
        !isBlocked &&
        (effectiveStatus == MembershipStatus.pending ||
            (widget.student.planEndDate == null && effectiveStatus != MembershipStatus.active));

    final hasActiveSeat = widget.student.seatId != null && widget.student.seatId!.isNotEmpty;
    final seatText = hasActiveSeat
        ? SeatHelper.formatSeatLabel(
            seatId: widget.student.seatId,
            rawLabel: widget.seatLabel,
            includePrefix: false,
          )
        : 'Unassigned';

    final prefix = library.membershipPrefix.isNotEmpty ? library.membershipPrefix : 'CC';
    final dynamicId = widget.student.membershipNumber?.isNotEmpty == true
        ? widget.student.membershipNumber!
        : '$prefix${widget.student.id.length > 8 ? widget.student.id.substring(0, 8).toUpperCase() : widget.student.id.toUpperCase()}';

    final dateFormat = DateFormat('dd MMM yyyy');
    final formFields = ref.watch(formConfigStreamProvider).value ?? FormConfigService.defaultBuiltinFields;

    return PopScope(
      canPop: context.canPop(),
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          if (isStudentMode) {
            context.go(Routes.studentHome);
          } else {
            context.go(Routes.adminHome);
          }
        }
      },
      child: Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: 'Back',
          onPressed: () => context.canPop() ? context.pop() : (isStudentMode ? context.go(Routes.studentHome) : context.go(Routes.adminHome)),
        ),
        title: Text(isStudentMode ? 'Digital Student Pass' : '${widget.student.name} — Digital ID Card'),
        actions: [
          if (!isStudentMode) ...[
            IconButton(
              icon: const Icon(Icons.tune_rounded),
              tooltip: 'Customize Card Elements',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const IdCardCustomizerScreen()),
                );
              },
            ),
          ],
          IconButton(
            icon: const Icon(Icons.share_rounded),
            tooltip: isStudentMode ? 'Share My Digital Pass (WhatsApp)' : 'Share via WhatsApp',
            onPressed: () async {
              final whatsapp = ref.read(whatsappServiceProvider);
              final message = isStudentMode
                  ? 'Hello, here is my official Digital Student Pass for ${library.name} (Seat: $seatText, ID: $dynamicId).'
                  : 'Hello ${widget.student.name}, here is your official Digital Student Pass for ${library.name} (Seat: $seatText, ID: $dynamicId). Please keep this pass accessible for library entry and seat verification.';
              await whatsapp.sendMessage(widget.student.phone, message);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // ── Admin Theme Customization Bar (Strictly hidden for Student) ──
          if (!isStudentMode)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
                border: Border(
                  bottom: BorderSide(
                    color: Theme.of(context).colorScheme.outlineVariant.withValues(alpha: 0.5),
                  ),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          const Text(
                            'Design Theme: ',
                            style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(width: 4),
                          ..._themeOptions.map((opt) {
                            final themeId = opt['id'] as String;
                            final isSelected = themeId == activeTheme;
                            final chipColor = (opt['color'] as Color?) ?? Theme.of(context).colorScheme.primary;

                            return Padding(
                              padding: const EdgeInsets.only(right: 6),
                              child: ChoiceChip(
                                avatar: CircleAvatar(
                                  radius: 6,
                                  backgroundColor: chipColor,
                                ),
                                label: Text(
                                  opt['name'] as String,
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                  ),
                                ),
                                selected: isSelected,
                                visualDensity: VisualDensity.compact,
                                onSelected: (val) {
                                  if (val) {
                                    setState(() => _selectedTheme = themeId);
                                  }
                                },
                              ),
                            );
                          }),
                          // Custom Brand Color Picker Chip
                          Padding(
                            padding: const EdgeInsets.only(right: 6),
                            child: ActionChip(
                              avatar: Icon(
                                Icons.colorize_rounded,
                                size: 14,
                                color: activeTheme.startsWith('#')
                                    ? Color(int.parse('FF${activeTheme.replaceAll('#', '')}', radix: 16))
                                    : Theme.of(context).colorScheme.primary,
                              ),
                              label: Text(
                                activeTheme.startsWith('#') ? activeTheme : 'Color Picker',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: activeTheme.startsWith('#') ? FontWeight.bold : FontWeight.normal,
                                ),
                              ),
                              visualDensity: VisualDensity.compact,
                              onPressed: () async {
                                final initialCol = activeTheme.startsWith('#')
                                    ? Color(int.parse('FF${activeTheme.replaceAll('#', '')}', radix: 16))
                                    : const Color(0xFF881337);
                                final chosen = await BrandColorPickerDialog.show(
                                  context,
                                  initialColor: initialCol,
                                  title: 'Pick ID Card Theme Color',
                                );
                                if (chosen != null && mounted) {
                                  final hex = '#${chosen.toARGB32().toRadixString(16).padLeft(8, '0').substring(2).toUpperCase()}';
                                  setState(() => _selectedTheme = hex);
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (isDifferentFromDefault) ...[
                    const SizedBox(width: 8),
                    FilledButton.tonalIcon(
                      onPressed: _isSavingTheme
                          ? null
                          : () => _saveAsDefault(activeTheme, activeThemeInfo['name'] as String),
                      icon: _isSavingTheme
                          ? const SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.bookmark_added_rounded, size: 16),
                      label: Text(
                        _isSavingTheme ? 'Saving...' : 'Set as Default',
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                      ),
                      style: FilledButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
                      ),
                    ),
                  ],
                ],
              ),
            ),

          // ── Main Body: 1 Unified Single Modern 3D ID Card Screen ──
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Interactive Hint
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: Color(0xFF10B981),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Interactive 3D Virtual Card • Tap card to flip',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Theme.of(context).colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),

                      // 3D Perspective Card Container with Flip
                      GestureDetector(
                        onTap: _toggleFlip,
                        child: AnimatedBuilder(
                          animation: _flipAnimation,
                          builder: (context, child) {
                            final angle = _flipAnimation.value * math.pi;
                            final transform = Matrix4.identity()
                              ..setEntry(3, 2, 0.001) // perspective
                              ..rotateY(angle);
                            final isFlipping = _flipController.isAnimating;

                            return Transform(
                              transform: transform,
                              alignment: Alignment.center,
                              child: _showBack
                                  ? Transform(
                                      transform: Matrix4.identity()..rotateY(math.pi),
                                      alignment: Alignment.center,
                                      child: RepaintBoundary(
                                        child: _buildCardBack(
                                          student: widget.student,
                                          library: library,
                                          gradientColors: _getThemeGradient(activeTheme, Color(library.accentColor != 0 ? library.accentColor : 0xFF1E3A8A)),
                                          dynamicId: dynamicId,
                                          seatText: seatText,
                                          dateFormat: dateFormat,
                                          settings: savedSettings,
                                          formFields: formFields,
                                          isFlipping: isFlipping,
                                        ),
                                      ),
                                    )
                                  : RepaintBoundary(
                                      child: _buildCardFront(
                                        student: widget.student,
                                        library: library,
                                        gradientColors: _getThemeGradient(activeTheme, Color(library.accentColor != 0 ? library.accentColor : 0xFF1E3A8A)),
                                        dynamicId: dynamicId,
                                        seatText: seatText,
                                        hasPhoto: widget.student.photoUrl.isNotEmpty,
                                        dateFormat: dateFormat,
                                        settings: savedSettings,
                                        formFields: formFields,
                                        isFlipping: isFlipping,
                                      ),
                                    ),
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 18),

                      // Flip Card Button
                      OutlinedButton.icon(
                        onPressed: _toggleFlip,
                        icon: const Icon(Icons.flip_camera_android_rounded, size: 18),
                        label: Text(
                          _showBack ? 'View Front Side' : 'Flip to View Back Side & QR',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size.fromHeight(46),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      ),

                      const SizedBox(height: 16),
                      const Divider(),
                      const SizedBox(height: 16),

                      // Verified / Inactive Digital Student Pass Status Banner
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: (isInactive || isExpired || isBlocked)
                              ? const Color(0x1AEF4444)
                              : (isPaymentPending
                                  ? const Color(0x1AF59E0B)
                                  : Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.5)),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: (isInactive || isExpired || isBlocked)
                                ? const Color(0x66EF4444)
                                : (isPaymentPending
                                    ? const Color(0x66F59E0B)
                                    : Theme.of(context).colorScheme.outlineVariant.withValues(alpha: 0.5)),
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: (isInactive || isExpired || isBlocked)
                                    ? const Color(0x33EF4444)
                                    : (isPaymentPending
                                        ? const Color(0x33F59E0B)
                                        : Theme.of(context).colorScheme.primaryContainer),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                (isInactive || isExpired || isBlocked)
                                    ? Icons.cancel_rounded
                                    : (isPaymentPending
                                        ? Icons.schedule_rounded
                                        : Icons.verified_user_rounded),
                                color: (isInactive || isExpired || isBlocked)
                                    ? const Color(0xFFEF4444)
                                    : (isPaymentPending
                                        ? const Color(0xFFF59E0B)
                                        : Theme.of(context).colorScheme.primary),
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    isInactive
                                        ? 'Membership Inactive / Pass Suspended'
                                        : (isExpired
                                            ? 'Pass Expired — Renewal Required'
                                            : (isBlocked
                                                ? 'Pass Suspended by Administration'
                                                : (isPaymentPending
                                                    ? 'Admission Approved • Awaiting Payment'
                                                    : 'Verified Digital Student Pass Active'))),
                                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: (isInactive || isExpired || isBlocked)
                                          ? const Color(0xFFDC2626)
                                          : (isPaymentPending
                                              ? const Color(0xFFD97706)
                                              : null),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    isInactive
                                        ? 'This digital student pass is currently inactive and not valid for library entry or desk verification. Renew membership or visit the reception desk to reactivate.'
                                        : (isExpired
                                            ? 'The membership validity period has elapsed. Please renew membership to regain access to study halls and desk reservations.'
                                            : (isBlocked
                                                ? 'This pass has been temporarily blocked by administration. Please visit counter reception for clearance.'
                                                : (isPaymentPending
                                                    ? 'Admission has been approved. Settle pending registration fee at reception to activate official digital pass.'
                                                    : 'Official digital credential with live verification QR. Valid for library entry, desk verification, and member identity authentication.'))),
                                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                                      height: 1.35,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Primary Action: Instant WhatsApp Sharing
                      FilledButton.icon(
                        onPressed: () async {
                          final whatsapp = ref.read(whatsappServiceProvider);
                          final message = isStudentMode
                              ? 'Hello, here is my official Digital Student Pass for ${library.name} (Seat: $seatText, ID: $dynamicId).'
                              : 'Hello ${widget.student.name}, here is your official Digital Student Pass for ${library.name} (Seat: $seatText, ID: $dynamicId). Please keep this pass saved for library entrance and desk verification.';
                          await whatsapp.sendMessage(
                            isStudentMode ? (library.contact.isNotEmpty ? library.contact : library.effectiveHelpline) : widget.student.phone,
                            message,
                            context: context,
                            recipientName: isStudentMode ? library.name : widget.student.name,
                            title: 'Share Digital Pass',
                          );
                        },
                        icon: const Icon(Icons.chat_rounded, color: Colors.white, size: 20),
                        label: Text(
                          isStudentMode ? 'Share Digital Pass (WhatsApp)' : 'Send Digital Pass to Student via WhatsApp',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFF25D366),
                          minimumSize: const Size.fromHeight(50),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                      ),

                      // Admin-Only Customization Shortcut
                      if (!isStudentMode) ...[
                        const SizedBox(height: 10),
                        OutlinedButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const IdCardCustomizerScreen()),
                            );
                          },
                          icon: const Icon(Icons.palette_outlined, size: 18),
                          label: const Text('Customize Digital Pass Theme & Elements', style: TextStyle(fontWeight: FontWeight.w600)),
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size.fromHeight(48),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
    );
  }

  /// Front face of the ultra-modern ID card with Dotted Mesh, 3D Logo Watermark, & verified checks
  Widget _buildCardFront({
    required StudentModel student,
    required LibraryModel library,
    required List<Color> gradientColors,
    required String dynamicId,
    required String seatText,
    required bool hasPhoto,
    required DateFormat dateFormat,
    IdCardTemplateSettings settings = const IdCardTemplateSettings(),
    List<Map<String, dynamic>> formFields = FormConfigService.defaultBuiltinFields,
    bool isFlipping = false,
  }) {
    final graceDays = AppDateUtils.resolveGraceDays(
      ref.watch(gracePeriodSettingsStreamProvider).value,
      planId: student.planId,
    );
    final effectiveStatus = student.effectiveStatusWithGrace(graceDays);
    final isInactive = effectiveStatus == MembershipStatus.inactive ||
        effectiveStatus == MembershipStatus.archived;
    final isExpired = effectiveStatus == MembershipStatus.expired;
    final isGrace = effectiveStatus == MembershipStatus.grace;
    final isBlocked = effectiveStatus == MembershipStatus.blocked;
    final isPaymentPending = !isInactive &&
        !isExpired &&
        !isGrace &&
        !isBlocked &&
        (effectiveStatus == MembershipStatus.pending ||
            (student.planEndDate == null && effectiveStatus != MembershipStatus.active));
    final isPassActive = !isInactive && !isExpired && !isBlocked && !isGrace && !isPaymentPending;

    final validTillText = isInactive
        ? 'Inactive'
        : (isBlocked
            ? 'Suspended'
            : (student.planEndDate != null
                ? (isExpired
                    ? 'Expired (${dateFormat.format(student.planEndDate!)})'
                    : dateFormat.format(student.planEndDate!))
                : (isPaymentPending ? 'Awaiting Payment' : 'Active')));

    final addressParts = library.address.split(',').map((p) => p.trim()).where((p) => p.isNotEmpty).toList();
    final localityName = addressParts.length >= 3
        ? addressParts.last.replaceAll(RegExp(r'-\d+'), '').trim()
        : (addressParts.length == 2 ? addressParts[1] : (addressParts.isNotEmpty ? addressParts.first : ''));
    final cardSubtitle = localityName.isNotEmpty && localityName.length <= 16
        ? '$localityName • Smart Study Center'
        : (addressParts.isNotEmpty && addressParts.first.length <= 18
            ? '${addressParts.first} • Study Center'
            : 'Smart Study Center');

    return Container(
      width: double.infinity,
      height: 256,
      constraints: const BoxConstraints(maxWidth: 440, minHeight: 256, maxHeight: 256),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: gradientColors.first.withValues(alpha: isFlipping ? 0.20 : 0.40),
            blurRadius: isFlipping ? 6 : 24,
            offset: isFlipping ? const Offset(0, 4) : const Offset(0, 10),
          ),
        ],
        border: Border.all(color: Colors.white.withValues(alpha: 0.25), width: 1.2),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            // 1. Dotted Mesh Grid Overlay
            Positioned.fill(
              child: CustomPaint(
                painter: _DottedMeshPainter(
                  dotColor: Colors.white.withValues(alpha: 0.12),
                  spacing: 16.0,
                  dotRadius: 1.1,
                ),
              ),
            ),

            // 2. 3D Organisational Logo Watermark in Background (Perfect Center)
            Positioned.fill(
              child: Center(
                child: Opacity(
                  opacity: 0.12,
                  child: ClipOval(
                    child: library.logoUrl.isNotEmpty && ImageService.getImageProvider(library.logoUrl) != null
                        ? Image(
                            image: ImageService.getImageProvider(library.logoUrl)!,
                            width: 155,
                            height: 155,
                            fit: BoxFit.cover,
                          )
                        : const Icon(
                            Icons.local_library_rounded,
                            size: 150,
                            color: Colors.white,
                          ),
                  ),
                ),
              ),
            ),

            // 3. Official Organisational Rubber Seal Stamp (Laminated Card Overlay, above footer bar)
            Positioned(
              bottom: 44,
              right: 14,
              child: IgnorePointer(
                child: OrganisationalSealStamp(
                  libraryName: library.name,
                  locality: localityName,
                  stampUrl: _resolveOfficialStampUrl(settings),
                  isInactive: !isPassActive,
                  size: 44,
                  rotation: -7,
                ),
              ),
            ),

            // 3. Card Content (Footer pinned to bottom, balanced middle area)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Top Header: Logo + Name + Locality + Badge
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.15),
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
                              ),
                              child: ClipOval(
                                child: library.logoUrl.isNotEmpty && ImageService.getImageProvider(library.logoUrl) != null
                                    ? Image(
                                        image: ImageService.getImageProvider(library.logoUrl)!,
                                        fit: BoxFit.cover,
                                      )
                                    : const Center(
                                        child: Icon(Icons.school_rounded, color: Colors.white, size: 20),
                                      ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  FittedBox(
                                    fit: BoxFit.scaleDown,
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      library.name.toUpperCase(),
                                      maxLines: 1,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w900,
                                        fontSize: 13.5,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    cardSubtitle,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: Colors.white.withValues(alpha: 0.75),
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3.5),
                        decoration: BoxDecoration(
                          color: isInactive || isBlocked
                              ? const Color(0x33EF4444)
                              : (isExpired
                                  ? const Color(0x33F97316)
                                  : (isPaymentPending
                                      ? const Color(0x33F59E0B)
                                      : const Color(0x3310B981))),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isInactive || isBlocked
                                ? const Color(0x88EF4444)
                                : (isExpired
                                    ? const Color(0x88F97316)
                                    : (isPaymentPending
                                        ? const Color(0x88F59E0B)
                                        : const Color(0x8834D399))),
                          ),
                        ),
                        child: Text(
                          isInactive
                              ? 'INACTIVE PASS'
                              : (isBlocked
                                  ? 'SUSPENDED'
                                  : (isExpired
                                      ? 'EXPIRED PASS'
                                      : (isGrace
                                          ? 'GRACE PERIOD'
                                          : (isPaymentPending ? 'PAYMENT DUE' : 'STUDENT PASS')))),
                          style: TextStyle(
                            color: isInactive || isBlocked
                                ? const Color(0xFFFCA5A5)
                                : (isExpired
                                    ? const Color(0xFFFDBA74)
                                    : (isGrace || isPaymentPending ? const Color(0xFFFDE68A) : const Color(0xFF6EE7B7))),
                            fontWeight: FontWeight.bold,
                            fontSize: 8.5,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),
                  Divider(color: Colors.white.withValues(alpha: 0.15), height: 1),
                  const SizedBox(height: 10),

                  // Middle Section: Photo + Full Details (No NFC/Gold Chip)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Photo Container with Verified Badge (Dynamic per admin settings)
                      if (settings.showPhoto) ...[
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            GestureDetector(
                              onTap: hasPhoto
                                  ? () => ImageService.showImageViewer(
                                        context,
                                        imageUrl: student.photoUrl,
                                        title: student.name,
                                      )
                                  : null,
                              child: Builder(
                                builder: (context) {
                                  final photoProvider = ImageService.getImageProvider(student.photoUrl);
                                  return Container(
                                    width: 78,
                                    height: 98,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF1E293B),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(color: Colors.white.withValues(alpha: 0.4), width: 2),
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(10),
                                      child: photoProvider != null
                                          ? Image(
                                              image: photoProvider,
                                              width: 78,
                                              height: 98,
                                              fit: BoxFit.cover,
                                              errorBuilder: (context, error, stackTrace) => Center(
                                                child: Text(
                                                  student.name.isNotEmpty ? student.name[0].toUpperCase() : 'S',
                                                  style: const TextStyle(
                                                    fontSize: 32,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                            )
                                          : Center(
                                              child: Text(
                                                student.name.isNotEmpty ? student.name[0].toUpperCase() : 'S',
                                                style: const TextStyle(
                                                  fontSize: 32,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            Positioned(
                              bottom: -3,
                              right: -3,
                              child: Container(
                                width: 20,
                                height: 20,
                                decoration: BoxDecoration(
                                  color: isInactive || isExpired || isBlocked
                                      ? const Color(0xFFEF4444)
                                      : (isGrace || isPaymentPending
                                          ? const Color(0xFFF59E0B)
                                          : const Color(0xFF10B981)),
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.white, width: 2),
                                ),
                                child: Icon(
                                  isInactive || isExpired || isBlocked
                                      ? Icons.close_rounded
                                      : (isGrace || isPaymentPending
                                          ? Icons.hourglass_top_rounded
                                          : Icons.check_rounded),
                                  color: Colors.white,
                                  size: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 12),
                      ],

                      // Fulfilled Student Details
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Student Name (Bold & Crisp)
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerLeft,
                              child: Text(
                                student.name,
                                maxLines: 1,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 15.5,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 0.2,
                                ),
                              ),
                            ),
                            const SizedBox(height: 2),

                            // Member ID Badge
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                              decoration: BoxDecoration(
                                color: const Color(0x2610B981),
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(color: const Color(0x6610B981)),
                              ),
                              child: Text(
                                'ID: $dynamicId',
                                style: const TextStyle(
                                  color: Color(0xFF6EE7B7),
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'monospace',
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),

                            // Seat & Validity (Dynamic per admin settings)
                            if (settings.showSeat || settings.showValidTill) ...[
                              Row(
                                children: [
                                  if (settings.showSeat)
                                    Expanded(
                                      child: Text.rich(
                                        TextSpan(
                                          text: 'Seat: ',
                                          style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 10.5),
                                          children: [
                                            TextSpan(
                                              text: seatText,
                                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                                            ),
                                          ],
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  if (settings.showSeat && settings.showValidTill)
                                    const SizedBox(width: 4),
                                  if (settings.showValidTill)
                                    Expanded(
                                      child: Text.rich(
                                        TextSpan(
                                          text: 'Valid: ',
                                          style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 10.5),
                                          children: [
                                            TextSpan(
                                              text: validTillText,
                                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                                            ),
                                          ],
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 4),
                            ],

                            // Student Phone
                            if (student.phone.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 2),
                                child: Text(
                                  'Phone: ${student.phone}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontSize: 10.5, fontWeight: FontWeight.w600),
                                ),
                              ),

                            // College / Course / Blood Group / Custom ID Card Tags
                            Builder(
                              builder: (_) {
                                final showBlood = settings.showBloodGroup &&
                                    FormConfigService.isFieldVisibleOnSurface(formFields, 'bloodGroup', idCard: true) &&
                                    student.bloodGroup != null &&
                                    student.bloodGroup!.isNotEmpty;
                                final extraCardTags = FormConfigService.getSurfaceFields(formFields, onIdCard: true)
                                    .where((f) {
                                      final fid = (f['id'] ?? '').toString();
                                      return fid != 'name' &&
                                          fid != 'phone' &&
                                          fid != 'bloodGroup' &&
                                          fid != 'fatherName' &&
                                          fid != 'emergencyContact';
                                    })
                                    .map((f) {
                                      final fid = (f['id'] ?? '').toString();
                                      final val = FormConfigService.resolveStudentFieldValue(student, fid);
                                      if (val.isEmpty) return '';
                                      return '${f['label'] ?? fid}: $val';
                                    })
                                    .where((s) => s.isNotEmpty)
                                    .take(2)
                                    .join(' • ');
                                final showCourseOnCard = FormConfigService.isFieldVisibleOnSurface(formFields, 'course', idCard: true);
                                final showCollegeOnCard = FormConfigService.isFieldVisibleOnSurface(formFields, 'college', idCard: true);
                                final fallbackEdu = (showCourseOnCard && student.course.isNotEmpty)
                                    ? student.course
                                    : (showCollegeOnCard ? student.college : '');
                                final displayLine = extraCardTags.isNotEmpty ? extraCardTags : fallbackEdu;

                                if (displayLine.isEmpty && !showBlood) {
                                  return const SizedBox.shrink();
                                }
                                return Padding(
                                  padding: const EdgeInsets.only(top: 4),
                                  child: Row(
                                    children: [
                                      if (displayLine.isNotEmpty)
                                        Expanded(
                                          child: Text(
                                            displayLine,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(color: Colors.white.withValues(alpha: 0.78), fontSize: 9.0, fontWeight: FontWeight.w500),
                                          ),
                                        ),
                                      if (showBlood) ...[
                                        if (displayLine.isNotEmpty) const SizedBox(width: 4),
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                                          decoration: BoxDecoration(
                                            color: Colors.red.shade900.withValues(alpha: 0.5),
                                            borderRadius: BorderRadius.circular(4),
                                            border: Border.all(color: Colors.red.shade300, width: 0.6),
                                          ),
                                          child: Text(
                                            'Blood: ${student.bloodGroup}',
                                            style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const Spacer(),
                  Divider(color: Colors.white.withValues(alpha: 0.15), height: 1),
                  const SizedBox(height: 6),

                  // Bottom Bar
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Member Since ${DateFormat('MMM yyyy').format(student.effectiveAdmissionDate)}',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.75),
                          fontSize: 8.5,
                          fontFamily: 'monospace',
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.4,
                        ),
                      ),
                      // Anti-Screenshot Live Clock Ticker (strictly active passes only)
                      if (isPassActive)
                        StreamBuilder(
                          stream: Stream.periodic(const Duration(seconds: 1)),
                          builder: (context, _) {
                            final now = DateTime.now();
                            final timeStr = DateFormat('HH:mm:ss').format(now);
                            return Container(
                              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.25),
                                borderRadius: BorderRadius.circular(4),
                                border: Border.all(
                                  color: const Color(0xFF10B981).withValues(alpha: 0.4),
                                  width: 0.6,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 4.5,
                                    height: 4.5,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFF10B981),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 3.5),
                                  Text(
                                    'LIVE $timeStr',
                                    style: const TextStyle(
                                      color: Color(0xFF6EE7B7),
                                      fontSize: 8,
                                      fontFamily: 'monospace',
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 0.3,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        )
                      else
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.25),
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(
                              color: (isGrace || isPaymentPending)
                                  ? const Color(0xFFF59E0B).withValues(alpha: 0.45)
                                  : const Color(0xFFEF4444).withValues(alpha: 0.5),
                              width: 0.6,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 4.5,
                                height: 4.5,
                                decoration: BoxDecoration(
                                  color: (isGrace || isPaymentPending)
                                      ? const Color(0xFFF59E0B)
                                      : const Color(0xFFEF4444),
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 3.5),
                              Text(
                                isGrace
                                    ? 'GRACE PERIOD'
                                    : (isPaymentPending ? 'PAYMENT PENDING' : '● PASS INACTIVE'),
                                style: TextStyle(
                                  color: (isGrace || isPaymentPending)
                                      ? const Color(0xFFFDE68A)
                                      : const Color(0xFFFCA5A5),
                                  fontSize: 8,
                                  fontFamily: 'monospace',
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.3,
                                ),
                              ),
                            ],
                          ),
                        ),
                      Text(
                        student.membershipNumber != null && student.membershipNumber!.isNotEmpty
                            ? 'PASS ID: ${student.membershipNumber}'
                            : (student.id.length >= 8 ? 'PASS ID: ${student.id.substring(0, 8).toUpperCase()}' : 'STUDENT PASS'),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontFamily: 'monospace',
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Resolves up to 3 concise summary rules from template, library settings, or defaults
  List<String> _resolveRules(IdCardTemplateSettings settings, LibraryModel? library) {
    if (!settings.showRules) return [];
    return IdCardTemplateSettings.resolveSummaryRules(
      customRulesText: settings.customRulesText,
      libraryRulesText: library?.rulesText,
      maxRules: 3,
    );
  }

  /// Back face of the ultra-modern ID card with Magnetic stripe, rules, QR, & official seal
  Widget _buildCardBack({
    required StudentModel student,
    required LibraryModel library,
    required List<Color> gradientColors,
    required String dynamicId,
    required String seatText,
    required DateFormat dateFormat,
    IdCardTemplateSettings settings = const IdCardTemplateSettings(),
    List<Map<String, dynamic>> formFields = FormConfigService.defaultBuiltinFields,
    bool isFlipping = false,
  }) {
    final graceDays = AppDateUtils.resolveGraceDays(
      ref.watch(gracePeriodSettingsStreamProvider).value,
      planId: student.planId,
    );
    final effectiveStatus = student.effectiveStatusWithGrace(graceDays);
    final isInactive = effectiveStatus == MembershipStatus.inactive ||
        effectiveStatus == MembershipStatus.archived;
    final isExpired = effectiveStatus == MembershipStatus.expired;
    final isGrace = effectiveStatus == MembershipStatus.grace;
    final isBlocked = effectiveStatus == MembershipStatus.blocked;
    final isPaymentPending = !isInactive &&
        !isExpired &&
        !isGrace &&
        !isBlocked &&
        (effectiveStatus == MembershipStatus.pending ||
            (student.planEndDate == null && effectiveStatus != MembershipStatus.active));
    final isPassActive = !isInactive && !isExpired && !isBlocked && !isGrace && !isPaymentPending;

    final addressParts = library.address.split(',').map((p) => p.trim()).where((p) => p.isNotEmpty).toList();
    final localityName = addressParts.length >= 3
        ? addressParts.last.replaceAll(RegExp(r'-\d+'), '').trim()
        : (addressParts.length == 2 ? addressParts[1] : (addressParts.isNotEmpty ? addressParts.first : ''));

    final effectiveHelpline = library.effectiveHelpline.isNotEmpty
        ? library.effectiveHelpline
        : library.effectiveContact;

    final effectiveReception = library.effectiveContact.isNotEmpty
        ? library.effectiveContact
        : effectiveHelpline;

    return Container(
      width: double.infinity,
      height: 256,
      constraints: const BoxConstraints(maxWidth: 440, minHeight: 256, maxHeight: 256),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: gradientColors.first.withValues(alpha: isFlipping ? 0.25 : 0.45),
            blurRadius: isFlipping ? 6 : 24,
            offset: isFlipping ? const Offset(0, 4) : const Offset(0, 10),
          ),
        ],
        border: Border.all(color: gradientColors.first.withValues(alpha: 0.5), width: 1.2),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            // 1. Dotted Mesh Grid Overlay on Back
            Positioned.fill(
              child: CustomPaint(
                painter: _DottedMeshPainter(
                  dotColor: Colors.white.withValues(alpha: 0.08),
                  spacing: 16.0,
                  dotRadius: 1.1,
                ),
              ),
            ),

            // 2. 3D Organisational Logo Watermark in Center Background (Perfect Center)
            Positioned.fill(
              child: Center(
                child: Opacity(
                  opacity: 0.10,
                  child: ClipOval(
                    child: library.logoUrl.isNotEmpty && ImageService.getImageProvider(library.logoUrl) != null
                        ? Image(
                            image: ImageService.getImageProvider(library.logoUrl)!,
                            width: 155,
                            height: 155,
                            fit: BoxFit.cover,
                          )
                        : const Icon(
                            Icons.local_library_rounded,
                            size: 150,
                            color: Colors.white,
                          ),
                  ),
                ),
              ),
            ),

            // 3. Main Content
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Magnetic Stripe Bar (Compact 18px to prevent bottom helpline clipping)
                Container(
                  height: 18,
                  color: Colors.black.withValues(alpha: 0.55),
                  alignment: Alignment.center,
                  child: Container(
                    height: 4,
                    color: Colors.amber.withValues(alpha: 0.25),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 8, 14, 8),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Back Header: Title
                      const Row(
                        children: [
                          Icon(Icons.gavel_rounded, size: 13, color: Color(0xFFFDE68A)),
                          SizedBox(width: 5),
                          Text(
                            'TERMS OF ACCESS & CONDUCT',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 9.5,
                              letterSpacing: 0.7,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),

                      // Middle Section: Rules & Emergency Contact + QR Code & Seal
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Rules and Contact Details
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (settings.showRules) ...[
                                  ..._resolveRules(settings, library).map(_buildRuleBullet),
                                  const SizedBox(height: 6),
                                ],

                                // Guardian & Emergency Contact Combined Box
                                if (settings.showEmergencyContact)
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                                    decoration: BoxDecoration(
                                      color: Colors.black.withValues(alpha: 0.35),
                                      borderRadius: BorderRadius.circular(6),
                                      border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
                                    ),
                                    child: Row(
                                      children: [
                                        const Icon(Icons.emergency_rounded, size: 14, color: Color(0xFFF87171)),
                                        const SizedBox(width: 6),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                settings.showFatherName && student.fatherName.isNotEmpty
                                                    ? 'GUARDIAN & EMERGENCY CONTACT'
                                                    : 'EMERGENCY CONTACT',
                                                style: const TextStyle(
                                                  color: Color(0xFF94A3B8),
                                                  fontSize: 7.5,
                                                  fontWeight: FontWeight.bold,
                                                  letterSpacing: 0.5,
                                                ),
                                              ),
                                              const SizedBox(height: 2),
                                              Text(
                                                settings.showFatherName && student.fatherName.isNotEmpty
                                                    ? '${student.fatherName} (Guardian) • ${student.emergencyContact.isNotEmpty ? student.emergencyContact : (student.phone.isNotEmpty ? student.phone : effectiveReception)}'
                                                    : 'Emergency: ${student.emergencyContact.isNotEmpty ? student.emergencyContact : (student.phone.isNotEmpty ? student.phone : effectiveReception)}',
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                  color: Color(0xFFE2E8F0),
                                                  fontSize: 9.5,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),

                          // Verification QR Code Column
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: isInactive || isBlocked
                                      ? const Color(0x33EF4444)
                                      : (isExpired
                                          ? const Color(0x33F97316)
                                          : (isPaymentPending
                                              ? const Color(0x33F59E0B)
                                              : const Color(0x3338BDF8))),
                                  borderRadius: BorderRadius.circular(5),
                                  border: Border.all(
                                    color: isInactive || isBlocked
                                        ? const Color(0x66EF4444)
                                        : (isExpired
                                            ? const Color(0x66F97316)
                                            : (isPaymentPending
                                                ? const Color(0x66F59E0B)
                                                : const Color(0x6638BDF8))),
                                  ),
                                ),
                                child: Text(
                                  isInactive
                                      ? 'INACTIVE'
                                      : (isBlocked
                                          ? 'SUSPENDED'
                                          : (isExpired
                                              ? 'EXPIRED'
                                              : (isGrace
                                                  ? 'GRACE'
                                                  : (isPaymentPending ? 'PENDING' : 'MEMBER')))),
                                  style: TextStyle(
                                    fontSize: 8.5,
                                    fontWeight: FontWeight.bold,
                                    color: isInactive || isBlocked
                                        ? const Color(0xFFFCA5A5)
                                        : (isExpired
                                            ? const Color(0xFFFDBA74)
                                            : (isGrace || isPaymentPending ? const Color(0xFFFDE68A) : const Color(0xFF38BDF8))),
                                    letterSpacing: 0.8,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Container(
                                padding: const EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                  boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 4)],
                                ),
                                child: QrImageView(
                                  data: 'STUDENT:${student.id}:${library.id}',
                                  version: QrVersions.auto,
                                  size: 56,
                                  eyeStyle: const QrEyeStyle(
                                    eyeShape: QrEyeShape.square,
                                    color: Color(0xFF0F172A),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 3),
                              const Text(
                                'SCAN TO VERIFY',
                                style: TextStyle(
                                  fontSize: 7,
                                  color: Color(0xFF94A3B8),
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.8,
                                ),
                              ),
                              const SizedBox(height: 3),
                              // Official Seal Stamp graphic
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
                                decoration: BoxDecoration(
                                  color: isPassActive ? const Color(0x2610B981) : const Color(0x26EF4444),
                                  borderRadius: BorderRadius.circular(4),
                                  border: Border.all(
                                    color: isPassActive ? const Color(0x6610B981) : const Color(0x66EF4444),
                                  ),
                                ),
                                child: Text(
                                  isPassActive ? '★ VERIFIED PASS ★' : '✕ INACTIVE PASS',
                                  style: TextStyle(
                                    fontSize: 6.5,
                                    fontWeight: FontWeight.w900,
                                    color: isPassActive ? const Color(0xFF34D399) : const Color(0xFFFCA5A5),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),

                      // Official Rubber Stamp & Authorized Signatory Block
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Authentic Certified Institutional Seal Stamp
                            OrganisationalSealStamp(
                              libraryName: library.name,
                              locality: localityName,
                              stampUrl: _resolveOfficialStampUrl(settings),
                              isInactive: !isPassActive,
                              size: 38,
                              rotation: -6,
                            ),
                            // Authorized Signatory (respects settings.showSignature & signatureTitle)
                            if (settings.showSignature)
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(width: 80, height: 1, color: const Color(0xFF64748B)),
                                  const SizedBox(height: 2),
                                  Text(
                                    settings.signatureTitle.isNotEmpty
                                        ? settings.signatureTitle
                                        : 'Authorized Signatory',
                                    style: const TextStyle(fontSize: 7.5, color: Color(0xFFCBD5E1), fontWeight: FontWeight.w600),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),

                      // Bottom Contact Bar (Gated by admin settings)
                      if (settings.showHelpline)
                        Container(
                          padding: const EdgeInsets.only(top: 6),
                          decoration: const BoxDecoration(
                            border: Border(top: BorderSide(color: Color(0xFF334155))),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.support_agent_rounded, size: 13, color: Color(0xFFFB7185)),
                              const SizedBox(width: 6),
                              Text(
                                effectiveHelpline == effectiveReception || effectiveReception.isEmpty
                                    ? 'Helpline & Reception: $effectiveHelpline'
                                    : 'Helpline: $effectiveHelpline  •  Reception: $effectiveReception',
                                style: const TextStyle(
                                  color: Color(0xFFE2E8F0),
                                  fontSize: 9.5,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.3,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRuleBullet(String rule) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 3.5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(color: Color(0xFF64748B), fontSize: 9)),
          Expanded(
            child: Text(
              rule,
              style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 8.5, height: 1.2),
            ),
          ),
        ],
      ),
    );
  }
}

/// Custom painter for dotted grid background mesh
class _DottedMeshPainter extends CustomPainter {
  final Color dotColor;
  final double spacing;
  final double dotRadius;

  const _DottedMeshPainter({
    required this.dotColor,
    required this.spacing,
    required this.dotRadius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = dotColor
      ..style = PaintingStyle.fill;

    for (double x = spacing / 2; x < size.width; x += spacing) {
      for (double y = spacing / 2; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), dotRadius, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
