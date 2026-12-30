part of 'student_detail_screen.dart';

extension _StudentDetailMembershipDialogs on _StudentDetailScreenState {
  Future<void> _showFreezeMembershipDialog(BuildContext context, StudentModel s) async {
    final libraryId = ref.read(currentLibraryIdProvider);
    if (libraryId == null || libraryId.isEmpty) return;

    if (s.planEndDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Student has no active plan to freeze.')),
      );
      return;
    }

    int minFreezeDays = 10;
    try {
      final doc = await FirebaseFirestore.instance
          .collection('libraries')
          .doc(libraryId)
          .collection('settings')
          .doc('cancellation_policy')
          .get();
      if (doc.exists && doc.data() != null) {
        final configured = (doc.data()!['minFreezeDays'] as num?)?.toInt();
        if (configured != null && configured >= 1) {
          minFreezeDays = configured;
        }
      }
    } catch (_) {}

    if (!context.mounted) return;

    final origEnd = s.planEndDate!;
    final now = DateTime.now();
    DateTime freezeStart = DateTime(now.year, now.month, now.day);
    DateTime freezeEnd = freezeStart.add(Duration(days: minFreezeDays > 1 ? minFreezeDays - 1 : 0));
    final reasonCtrl = TextEditingController(text: 'University semester exams / Study vacation');
    bool sendWhatsApp = true;

    await showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDlgState) {
          final theme = Theme.of(context);
          final freezeCalc = PlanCalculatorService.calculateMembershipFreeze(
            student: s,
            freezeStartDate: freezeStart,
            freezeEndDate: freezeEnd,
            minFreezeDays: minFreezeDays,
          );

          return AlertDialog(
            insetPadding: MediaQuery.of(ctx).size.width < 600
                ? const EdgeInsets.symmetric(horizontal: 10, vertical: 12)
                : const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            contentPadding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            actionsPadding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.blue.shade50,
                  child: const Icon(Icons.ac_unit_rounded, color: Colors.blue),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text('Freeze Membership ($minFreezeDays+ Days)', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            content: SingleChildScrollView(
              child: SizedBox(
                width: math.min(MediaQuery.of(context).size.width - 32, 440),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Approve a study vacation / exam break. Per library policy, freeze is permitted for $minFreezeDays or more consecutive days only.',
                      style: TextStyle(fontSize: 12.5, color: Colors.grey.shade700),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: theme.colorScheme.outlineVariant),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Original Plan Expiry:', style: TextStyle(fontSize: 12, color: Colors.grey)),
                              Text(DateFormat('dd MMM yyyy').format(origEnd), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                            ],
                          ),
                          const Divider(height: 16),
                          Row(
                            children: [
                              Expanded(
                                child: InkWell(
                                  onTap: () async {
                                    final picked = await showDatePicker(
                                      context: context,
                                      initialDate: freezeStart,
                                      firstDate: DateTime(now.year, now.month - 1),
                                      lastDate: origEnd.add(const Duration(days: 365)),
                                    );
                                    if (picked != null) {
                                      setDlgState(() {
                                        freezeStart = picked;
                                        if (freezeEnd.isBefore(freezeStart)) {
                                          freezeEnd = freezeStart.add(const Duration(days: 9));
                                        }
                                      });
                                    }
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.grey.shade400),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Text('Freeze Start', style: TextStyle(fontSize: 10.5, color: Colors.grey)),
                                        Text(DateFormat('dd MMM yyyy').format(freezeStart), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12.5)),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Icon(Icons.arrow_forward_rounded, size: 16, color: Colors.grey),
                              const SizedBox(width: 8),
                              Expanded(
                                child: InkWell(
                                  onTap: () async {
                                    final picked = await showDatePicker(
                                      context: context,
                                      initialDate: freezeEnd,
                                      firstDate: freezeStart,
                                      lastDate: origEnd.add(const Duration(days: 365)),
                                    );
                                    if (picked != null) {
                                      setDlgState(() => freezeEnd = picked);
                                    }
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.grey.shade400),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Text('Freeze End', style: TextStyle(fontSize: 10.5, color: Colors.grey)),
                                        Text(DateFormat('dd MMM yyyy').format(freezeEnd), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12.5)),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Center(
                            child: Chip(
                              label: Text('${freezeCalc.freezeDays} Days Selected'),
                              backgroundColor: freezeCalc.isValid ? Colors.blue.shade50 : Colors.red.shade50,
                              labelStyle: TextStyle(
                                color: freezeCalc.isValid ? Colors.blue.shade900 : Colors.red.shade900,
                                fontWeight: FontWeight.bold,
                                fontSize: 11.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: reasonCtrl,
                      decoration: InputDecoration(
                        labelText: 'Reason / Notes',
                        hintText: 'e.g. University practicals / visiting hometown',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                        isDense: true,
                      ),
                      style: const TextStyle(fontSize: 13),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: freezeCalc.isValid ? Colors.green.shade50 : Colors.red.shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: freezeCalc.isValid ? Colors.green.shade300 : Colors.red.shade300),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            freezeCalc.isValid ? Icons.check_circle_rounded : Icons.warning_amber_rounded,
                            color: freezeCalc.isValid ? Colors.green.shade700 : Colors.red.shade700,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              freezeCalc.message,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: freezeCalc.isValid ? Colors.green.shade900 : Colors.red.shade900,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    CheckboxListTile(
                      value: sendWhatsApp,
                      onChanged: (val) => setDlgState(() => sendWhatsApp = val ?? true),
                      title: const Text('Send WhatsApp freeze confirmation', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold)),
                      subtitle: const Text('Dispatches itemized vacation dates and extended expiry.', style: TextStyle(fontSize: 11)),
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
              FilledButton.icon(
                style: FilledButton.styleFrom(backgroundColor: const Color(0xFF2563EB)),
                icon: const Icon(Icons.ac_unit_rounded, size: 16),
                label: const Text('Confirm Freeze & Extend'),
                onPressed: !freezeCalc.isValid
                    ? null
                    : () async {
                        try {
                          final studentRef = FirebaseFirestore.instance
                              .collection('libraries')
                              .doc(libraryId)
                              .collection('students')
                              .doc(s.id);
                          final seatRef = (s.seatId != null && s.sectionId != null)
                              ? FirebaseFirestore.instance
                                  .collection('libraries')
                                  .doc(libraryId)
                                  .collection('sections')
                                  .doc(s.sectionId!)
                                  .collection('seats')
                                  .doc(s.seatId!)
                              : null;

                          await FirebaseFirestore.instance.runTransaction((tx) async {
                            DocumentSnapshot<Map<String, dynamic>>? seatSnap;
                            if (seatRef != null) {
                              seatSnap = await tx.get(seatRef);
                            }

                            tx.update(studentRef, {
                              'isFrozen': true,
                              'freezeStartDate': Timestamp.fromDate(freezeStart),
                              'freezeEndDate': Timestamp.fromDate(freezeEnd),
                              'freezeReason': reasonCtrl.text.trim(),
                              'planEndDate': Timestamp.fromDate(freezeCalc.newEndDate),
                              'notes': '${(s.notes != null && s.notes!.isNotEmpty) ? "${s.notes}\n" : ""}[Freeze] Study Vacation: ${freezeCalc.freezeDays}d (${DateFormat('dd MMM').format(freezeStart)} - ${DateFormat('dd MMM').format(freezeEnd)}). Expiry extended to ${DateFormat('dd MMM yyyy').format(freezeCalc.newEndDate)}.',
                              'updatedAt': FieldValue.serverTimestamp(),
                            });

                            // Update assigned seat reservationType to 'study_leave' only if still owned by this student
                            if (seatRef != null && seatSnap != null && seatSnap.exists) {
                              final sOwner = (seatSnap.data()?['studentId'] ?? '').toString();
                              if (sOwner.isEmpty || sOwner == s.id) {
                                tx.update(seatRef, {
                                  'reservationType': 'study_leave',
                                  'updatedAt': FieldValue.serverTimestamp(),
                                });
                              }
                            }
                          });

                          if (context.mounted) {
                            Navigator.pop(ctx);
                            final seatLabel = SeatHelper.formatSeatLabel(
                              seatId: s.seatId,
                              rawLabel: s.seatId,
                            );
                            final libName = ref.read(currentLibraryProvider).value?.name ?? 'Study Library';
                            final helpline = ref.read(currentLibraryProvider).value?.helplineNumber;

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Membership freeze applied ✓ Plan extended to ${DateFormat('dd MMM yyyy').format(freezeCalc.newEndDate)}'),
                                backgroundColor: Colors.green,
                                action: SnackBarAction(
                                  label: 'WhatsApp Notice',
                                  textColor: Colors.white,
                                  onPressed: () {
                                    ref.read(whatsappServiceProvider).sendMembershipFreezeNotice(
                                      phone: s.phone,
                                      studentName: s.name,
                                      libraryName: libName,
                                      freezeDays: freezeCalc.freezeDays,
                                      freezeStartDate: freezeStart,
                                      freezeEndDate: freezeEnd,
                                      newExpiryDate: freezeCalc.newEndDate,
                                      seatLabel: seatLabel,
                                      reason: reasonCtrl.text.trim(),
                                      libraryHelpline: helpline,
                                      context: context,
                                    );
                                  },
                                ),
                              ),
                            );

                            if (sendWhatsApp) {
                              ref.read(whatsappServiceProvider).sendMembershipFreezeNotice(
                                phone: s.phone,
                                studentName: s.name,
                                libraryName: libName,
                                freezeDays: freezeCalc.freezeDays,
                                freezeStartDate: freezeStart,
                                freezeEndDate: freezeEnd,
                                newExpiryDate: freezeCalc.newEndDate,
                                seatLabel: seatLabel,
                                reason: reasonCtrl.text.trim(),
                                libraryHelpline: helpline,
                                context: context,
                              );
                            }

                            _loadStudent();
                          }
                        } catch (e) {
                          if (context.mounted) {
                            AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'student');
                          }
                        }
                      },
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _showUnfreezeMembershipDialog(BuildContext context, StudentModel s) async {
    final libraryId = ref.read(currentLibraryIdProvider);
    if (libraryId == null || libraryId.isEmpty) return;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final currentEnd = s.planEndDate ?? today;
    bool sendWhatsApp = true;

    await showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDlgState) {
          final theme = Theme.of(context);
          final seatLabel = SeatHelper.formatSeatLabel(
            seatId: s.seatId,
            rawLabel: s.seatId,
          );

          return AlertDialog(
            insetPadding: MediaQuery.of(ctx).size.width < 600
                ? const EdgeInsets.symmetric(horizontal: 10, vertical: 12)
                : const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            contentPadding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            actionsPadding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.amber.shade50,
                  child: const Icon(Icons.wb_sunny_rounded, color: Colors.amber),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text('Resume Pass / Unfreeze', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            content: SingleChildScrollView(
              child: SizedBox(
                width: math.min(MediaQuery.of(context).size.width - 32, 440),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Reactivate ${s.name}\'s membership pass today. This will restore the desk status from Study Leave back to Active.',
                      style: TextStyle(fontSize: 12.5, color: Colors.grey.shade700),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: theme.colorScheme.outlineVariant),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Reserved Desk:', style: TextStyle(fontSize: 12, color: Colors.grey)),
                              Text(seatLabel, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                            ],
                          ),
                          const Divider(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Current Expiry:', style: TextStyle(fontSize: 12, color: Colors.grey)),
                              Text(DateFormat('dd MMM yyyy').format(currentEnd), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.green)),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    CheckboxListTile(
                      value: sendWhatsApp,
                      onChanged: (val) => setDlgState(() => sendWhatsApp = val ?? true),
                      title: const Text('Send WhatsApp Welcome Back notice', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold)),
                      subtitle: const Text('Sends a confirmation message to student that their pass and desk are active.', style: TextStyle(fontSize: 11)),
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
              FilledButton.icon(
                style: FilledButton.styleFrom(backgroundColor: const Color(0xFFD97706)),
                icon: const Icon(Icons.wb_sunny_rounded, size: 16),
                label: const Text('Confirm & Reactivate Pass'),
                onPressed: () async {
                  try {
                    final studentRef = FirebaseFirestore.instance
                        .collection('libraries')
                        .doc(libraryId)
                        .collection('students')
                        .doc(s.id);
                    final seatRef = (s.seatId != null && s.sectionId != null)
                        ? FirebaseFirestore.instance
                            .collection('libraries')
                            .doc(libraryId)
                            .collection('sections')
                            .doc(s.sectionId!)
                            .collection('seats')
                            .doc(s.seatId!)
                        : null;

                    await FirebaseFirestore.instance.runTransaction((tx) async {
                      DocumentSnapshot<Map<String, dynamic>>? seatSnap;
                      if (seatRef != null) {
                        seatSnap = await tx.get(seatRef);
                      }

                      tx.update(studentRef, {
                        'isFrozen': false,
                        'freezeStartDate': FieldValue.delete(),
                        'freezeEndDate': FieldValue.delete(),
                        'freezeReason': FieldValue.delete(),
                        'notes': '${(s.notes != null && s.notes!.isNotEmpty) ? "${s.notes}\n" : ""}[Unfreeze] Resumed from study leave on ${DateFormat('dd MMM yyyy').format(today)}.',
                        'updatedAt': FieldValue.serverTimestamp(),
                      });

                      if (seatRef != null && seatSnap != null && seatSnap.exists) {
                        final sOwner = (seatSnap.data()?['studentId'] ?? '').toString();
                        if (sOwner.isEmpty || sOwner == s.id) {
                          tx.update(seatRef, {
                            'reservationType': FieldValue.delete(),
                            'updatedAt': FieldValue.serverTimestamp(),
                          });
                        }
                      }
                    });

                    if (context.mounted) {
                      Navigator.pop(ctx);
                      final libName = ref.read(currentLibraryProvider).value?.name ?? 'Study Library';
                      final helpline = ref.read(currentLibraryProvider).value?.helplineNumber;

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Membership reactivated ✓ ${s.name} is now Active.'),
                          backgroundColor: Colors.green,
                          action: SnackBarAction(
                            label: 'WhatsApp',
                            textColor: Colors.white,
                            onPressed: () {
                              ref.read(whatsappServiceProvider).sendMembershipUnfreezeNotice(
                                phone: s.phone,
                                studentName: s.name,
                                libraryName: libName,
                                resumeDate: today,
                                expiryDate: currentEnd,
                                seatLabel: seatLabel,
                                libraryHelpline: helpline,
                                context: context,
                              );
                            },
                          ),
                        ),
                      );

                      if (sendWhatsApp) {
                        ref.read(whatsappServiceProvider).sendMembershipUnfreezeNotice(
                          phone: s.phone,
                          studentName: s.name,
                          libraryName: libName,
                          resumeDate: today,
                          expiryDate: currentEnd,
                          seatLabel: seatLabel,
                          libraryHelpline: helpline,
                          context: context,
                        );
                      }

                      _loadStudent();
                    }
                  } catch (e) {
                    if (context.mounted) {
                      AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'student');
                    }
                  }
                },
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _showEarlyExitDialog(BuildContext context, StudentModel s) async {
    final libraryId = ref.read(currentLibraryIdProvider);
    if (libraryId == null || libraryId.isEmpty) return;

    if (s.planStartDate == null || s.planEndDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No active membership cycle found for early exit.')),
      );
      return;
    }

    // Fetch library-configured cancellation fee
    double defaultCancellationFee = 100.0;
    bool autoReleaseSeat = true;
    try {
      final doc = await FirebaseFirestore.instance
          .collection('libraries')
          .doc(libraryId)
          .collection('settings')
          .doc('cancellation_policy')
          .get();
      if (doc.exists && doc.data() != null) {
        defaultCancellationFee = (doc.data()!['cancellationFee'] as num?)?.toDouble() ?? 100.0;
        autoReleaseSeat = doc.data()!['autoReleaseSeat'] as bool? ?? true;
      }
    } catch (_) {}

    final effectivePlan = PlanModel(
      id: s.planId ?? 'plan',
      libraryId: libraryId,
      name: planName.isNotEmpty ? planName : 'Standard Plan',
      price: planPrice > 0 ? planPrice : (s.customPlanFee ?? 700.0),
      duration: 1,
      durationUnit: DurationUnit.months,
      description: '',
      gracePeriodDays: 0,
      isActive: true,
      isFeatured: false,
      displayOrder: 0,
    );

    final feeCtrl = TextEditingController(text: defaultCancellationFee.toStringAsFixed(0));
    DateTime exitDate = DateTime.now();
    double actualPaidSum = 0.0;
    try {
      final paySnap = await FirebaseFirestore.instance
          .collection('libraries')
          .doc(libraryId)
          .collection('payments')
          .where('studentId', isEqualTo: s.id)
          .get();
      for (final d in paySnap.docs) {
        final pd = d.data();
        final st = (pd['status'] ?? 'paid').toString().toLowerCase();
        final amt = (pd['amount'] as num?)?.toDouble() ?? 0.0;
        if (pd['deletedAt'] == null &&
            amt > 0 &&
            st != 'voided' &&
            st != 'cancelled' &&
            st != 'refunded') {
          actualPaidSum += amt;
        }
      }
    } catch (_) {}
    final double totalPaid = actualPaidSum;
    final bool hasNoPaidPayments = actualPaidSum <= 0;
    final paidCtrl = TextEditingController(text: totalPaid.toStringAsFixed(0));
    final refCtrl = TextEditingController();
    final reasonCtrl = TextEditingController(text: 'Early exit requested by student');
    String refundMethod = 'UPI';
    bool releaseSeat = autoReleaseSeat && s.seatId != null && s.seatId!.isNotEmpty;
    bool sendWhatsApp = true;
    bool isProcessing = false;

    if (!context.mounted) return;

    await showDialog(
      context: context,
      barrierDismissible: !isProcessing,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDlgState) {
          final processingFee = double.tryParse(feeCtrl.text.trim()) ?? defaultCancellationFee;
          final curPaid = double.tryParse(paidCtrl.text.trim()) ?? totalPaid;

          final exitCalc = PlanCalculatorService.calculateExitSettlement(
            startDate: s.planStartDate!,
            originalEndDate: s.planEndDate!,
            exitDate: exitDate,
            totalPaid: curPaid,
            plan: effectivePlan,
            processingFee: processingFee,
          );

          final hasSeat = s.seatId != null && s.seatId!.isNotEmpty;
          final formattedSeatLabel = seatLabel.isNotEmpty ? seatLabel : SeatHelper.formatSeatLabel(seatId: s.seatId);

          return AlertDialog(
            insetPadding: MediaQuery.of(ctx).size.width < 600
                ? const EdgeInsets.symmetric(horizontal: 10, vertical: 12)
                : const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            contentPadding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            actionsPadding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.deepOrange.shade50,
                  child: const Icon(Icons.exit_to_app_rounded, color: Colors.deepOrange),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Early Exit & Refund Wizard', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                      Text('Pro-rata ledger settlement & seat vacate', style: TextStyle(fontSize: 12, color: Colors.grey)),
                    ],
                  ),
                ),
              ],
            ),
            content: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: SizedBox(
                width: math.min(MediaQuery.of(context).size.width - 20, 540),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Student Header Tile
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.person_rounded, size: 18, color: Colors.deepOrange),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              '${s.name} • ${s.phone}',
                              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                            ),
                          ),
                          if (hasSeat)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: Colors.blue.shade50,
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(color: Colors.blue.shade200),
                              ),
                              child: Text(
                                'Desk $formattedSeatLabel',
                                style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.blue.shade800),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Inputs for Total Paid & Processing Fee (compact labels prevent mobile truncation)
                    if (hasNoPaidPayments) ...[
                      Container(
                        width: double.infinity,
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        decoration: BoxDecoration(
                          color: Colors.amber.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.amber.withValues(alpha: 0.45)),
                        ),
                        child: const Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.info_outline_rounded, size: 18, color: Colors.amber),
                            SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'No active paid payments found in ledger (₹0 paid). Enter an amount below only if an offline payment was not recorded.',
                                style: TextStyle(fontSize: 12, height: 1.35),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: paidCtrl,
                            keyboardType: TextInputType.number,
                            enabled: !isProcessing,
                            decoration: const InputDecoration(
                              labelText: 'Paid (₹)',
                              prefixIcon: Icon(Icons.currency_rupee_rounded, size: 18),
                              border: OutlineInputBorder(),
                              isDense: true,
                            ),
                            onChanged: (_) => setDlgState(() {}),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            controller: feeCtrl,
                            keyboardType: TextInputType.number,
                            enabled: !isProcessing,
                            decoration: const InputDecoration(
                              labelText: 'Cancel Fee (₹)',
                              prefixIcon: Icon(Icons.handyman_rounded, size: 18),
                              border: OutlineInputBorder(),
                              isDense: true,
                            ),
                            onChanged: (_) => setDlgState(() {}),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),

                    // Settlement Math Card
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Cycle (${exitCalc.totalCycleDays}d):',
                                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                '${DateFormat('dd MMM').format(s.planStartDate!)} → ${DateFormat('dd MMM yy').format(s.planEndDate!)}',
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          InkWell(
                            borderRadius: BorderRadius.circular(6),
                            onTap: isProcessing
                                ? null
                                : () async {
                                    final picked = await showDatePicker(
                                      context: ctx,
                                      initialDate: exitDate,
                                      firstDate: DateTime(2024),
                                      lastDate: DateTime(2030),
                                    );
                                    if (picked != null) {
                                      setDlgState(() => exitDate = picked);
                                    }
                                  },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 2),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      'Exit Date (Used ${exitCalc.usedDays}d • Left ${exitCalc.unusedDays}d):',
                                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    DateFormat('dd MMM yy').format(exitDate),
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                      color: Theme.of(context).colorScheme.primary,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Icon(Icons.edit_calendar_rounded, size: 14, color: Theme.of(context).colorScheme.primary),
                                ],
                              ),
                            ),
                          ),
                          const Divider(height: 14),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Fair Usage Charge:', style: TextStyle(fontSize: 13)),
                              Text('₹${exitCalc.fairUsageFee.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Gross Refund:', style: TextStyle(fontSize: 13)),
                              Text(exitCalc.formattedGrossRefund, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Less Processing/Seat Fee:', style: TextStyle(fontSize: 13, color: Colors.red)),
                              Text('-₹${processingFee.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: Colors.red)),
                            ],
                          ),
                          const Divider(height: 14),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Expanded(
                                child: Text(
                                  'Net Refund Due to Student:',
                                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                exitCalc.formattedNetRefund,
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 18,
                                  color: exitCalc.netRefund > 0 ? Colors.green : Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Refund Payment Method Selection (if netRefund > 0)
                    if (exitCalc.netRefund > 0) ...[
                      const Text('Refund Payout Method:', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          ChoiceChip(
                            label: const Text('UPI'),
                            avatar: const Icon(Icons.qr_code_rounded, size: 16),
                            selected: refundMethod == 'UPI',
                            onSelected: isProcessing ? null : (_) => setDlgState(() => refundMethod = 'UPI'),
                          ),
                          ChoiceChip(
                            label: const Text('Cash'),
                            avatar: const Icon(Icons.money_rounded, size: 16),
                            selected: refundMethod == 'Cash',
                            onSelected: isProcessing ? null : (_) => setDlgState(() => refundMethod = 'Cash'),
                          ),
                          ChoiceChip(
                            label: const Text('Bank Transfer'),
                            avatar: const Icon(Icons.account_balance_rounded, size: 16),
                            selected: refundMethod == 'Bank Transfer',
                            onSelected: isProcessing ? null : (_) => setDlgState(() => refundMethod = 'Bank Transfer'),
                          ),
                          ChoiceChip(
                            label: const Text('Wallet Credit'),
                            avatar: const Icon(Icons.account_balance_wallet_rounded, size: 16),
                            selected: refundMethod == 'Wallet Credit',
                            onSelected: isProcessing ? null : (_) => setDlgState(() => refundMethod = 'Wallet Credit'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      if (refundMethod != 'Cash' && refundMethod != 'Wallet Credit')
                        TextField(
                          controller: refCtrl,
                          enabled: !isProcessing,
                          decoration: const InputDecoration(
                            labelText: 'UTR / Reference (Optional)',
                            hintText: 'e.g. UPI Ref / Cheque No.',
                            prefixIcon: Icon(Icons.tag_rounded, size: 18),
                            border: OutlineInputBorder(),
                            isDense: true,
                          ),
                        ),
                      const SizedBox(height: 12),
                    ],

                    // Exit Reason field
                    TextField(
                      controller: reasonCtrl,
                      enabled: !isProcessing,
                      decoration: const InputDecoration(
                        labelText: 'Exit Reason / Settlement Note',
                        hintText: 'e.g. Relocating, Exams Over, Personal Reasons',
                        prefixIcon: Icon(Icons.edit_note_rounded, size: 18),
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Desk Vacate & Waiting List Cascade Option
                    if (hasSeat)
                      CheckboxListTile(
                        value: releaseSeat,
                        contentPadding: EdgeInsets.zero,
                        dense: true,
                        title: Text('Vacate Desk $formattedSeatLabel & Alert Waiting List', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                        subtitle: const Text('Releases seat instantly and offers a 2-hour priority hold to candidate #1.', style: TextStyle(fontSize: 11.5)),
                        onChanged: isProcessing ? null : (val) => setDlgState(() => releaseSeat = val ?? true),
                      ),

                    // WhatsApp Settlement Voucher Option
                    CheckboxListTile(
                      value: sendWhatsApp,
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                      title: Text('Send WhatsApp Settlement Voucher to ${s.phone}', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                      subtitle: const Text('Dispatches itemized pro-rata breakdown, refund voucher number, and exit confirmation.', style: TextStyle(fontSize: 11.5)),
                      onChanged: isProcessing ? null : (val) => setDlgState(() => sendWhatsApp = val ?? true),
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: isProcessing ? null : () => Navigator.pop(ctx),
                child: const Text('Cancel'),
              ),
              FilledButton.icon(
                style: FilledButton.styleFrom(backgroundColor: Colors.deepOrange),
                icon: isProcessing
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                      )
                    : const Icon(Icons.exit_to_app_rounded, size: 16),
                label: Text(
                  isProcessing
                      ? 'Processing Settlement...'
                      : (exitCalc.netRefund > 0
                          ? 'Issue ₹${exitCalc.netRefund.toStringAsFixed(0)} Refund & Exit'
                          : 'Confirm Early Exit'),
                ),
                onPressed: isProcessing
                    ? null
                    : () async {
                        setDlgState(() => isProcessing = true);
                        try {
                          WaitingListEntry? cascadedCandidate;

                          // 1. Release allocated seat if releaseSeat is true
                          if (releaseSeat && s.seatId != null && s.seatId!.isNotEmpty) {
                            String? resolvedSectionId = s.sectionId;
                            if (resolvedSectionId == null || resolvedSectionId.isEmpty) {
                              try {
                                final seats = ref.read(allSeatsProvider);
                                final match = seats.where((seat) => seat.id == s.seatId).firstOrNull;
                                resolvedSectionId = match?.sectionId;
                              } catch (_) {}
                            }
                            if (resolvedSectionId != null && resolvedSectionId.isNotEmpty) {
                              try {
                                final seatRepo = ref.read(seatRepositoryProvider);
                                await seatRepo.unassignStudent(
                                  libraryId: libraryId,
                                  sectionId: resolvedSectionId,
                                  seatId: s.seatId!,
                                  studentId: s.id,
                                );

                                // Trigger Waiting List priority cascade
                                final waitlistService = ref.read(waitingListPromotionServiceProvider);
                                final libModel = ref.read(currentLibraryProvider).value;
                                cascadedCandidate = await waitlistService.handleSeatReleaseCascade(
                                  libraryId: libraryId,
                                  sectionId: resolvedSectionId,
                                  seatId: s.seatId!,
                                  seatLabel: formattedSeatLabel,
                                  libraryName: libModel?.name ?? 'Study Centre',
                                );
                              } catch (e) {
                                debugPrint('Could not unassign seat or cascade waitlist: $e');
                              }
                            }
                          }

                          // 2. Generate official Refund Voucher / Settlement Receipt & record negative ledger payment
                          String? voucherNumber;
                          String? settlementReceiptId;
                          if (exitCalc.netRefund > 0) {
                            final receiptRepo = ReceiptRepository();
                            voucherNumber = await receiptRepo.getNextReceiptNumber(libraryId);

                            final receiptDoc = FirebaseFirestore.instance
                                .collection('libraries')
                                .doc(libraryId)
                                .collection('receipts')
                                .doc();
                            settlementReceiptId = receiptDoc.id;

                            final settlementReceipt = ReceiptModel(
                              id: receiptDoc.id,
                              libraryId: libraryId,
                              receiptNumber: voucherNumber,
                              studentId: s.id,
                              studentUserId: s.userId,
                              planId: s.planId ?? 'early_exit',
                              amount: exitCalc.netRefund,
                              paymentMethod: refundMethod,
                              validFrom: s.planStartDate ?? exitDate,
                              validTo: exitDate,
                              status: ReceiptStatus.active,
                              customFields: {
                                'isRefund': true,
                                'isEarlyExitSettlement': true,
                                'usedDays': exitCalc.usedDays,
                                'totalCycleDays': exitCalc.totalCycleDays,
                                'unusedDays': exitCalc.unusedDays,
                                'fairUsageFee': exitCalc.fairUsageFee,
                                'processingFee': processingFee,
                                'totalPaid': curPaid,
                                'netRefund': exitCalc.netRefund,
                                'refundMethod': refundMethod,
                                'exitReason': reasonCtrl.text.trim(),
                                if (refCtrl.text.trim().isNotEmpty) 'referenceNumber': refCtrl.text.trim(),
                                'exitDate': exitDate.toIso8601String(),
                              },
                              createdAt: exitDate,
                            );
                            await receiptDoc.set(settlementReceipt.toJson());

                            // Create matching negative refund payment in ledger
                            final payDoc = FirebaseFirestore.instance
                                .collection('libraries')
                                .doc(libraryId)
                                .collection('payments')
                                .doc();
                            final refundPayment = PaymentModel(
                              id: payDoc.id,
                              studentId: s.id,
                              studentUserId: s.userId,
                              amount: -exitCalc.netRefund,
                              totalPlanFee: curPaid,
                              remainingDue: 0.0,
                              method: refundMethod,
                              referenceNumber: refCtrl.text.trim().isNotEmpty ? refCtrl.text.trim() : null,
                              date: exitDate,
                              receiptId: receiptDoc.id,
                              receiptNumber: voucherNumber,
                              status: PaymentStatus.refunded,
                              aggregateSyncedByClient: true,
                              notes: 'Early Exit Settlement Voucher #$voucherNumber: Used ${exitCalc.usedDays}/${exitCalc.totalCycleDays}d. Fair usage: ₹${exitCalc.fairUsageFee.toStringAsFixed(0)}. Deduction: ₹${processingFee.toStringAsFixed(0)}. Net refund: ₹${exitCalc.netRefund.toStringAsFixed(0)} ($refundMethod). Reason: ${reasonCtrl.text.trim()}',
                              createdAt: exitDate,
                            );
                            await payDoc.set(refundPayment.toJson());

                            // Adjust library revenue aggregate only for cash/UPI/bank payouts (not Wallet Credit)
                            if (refundMethod != 'Wallet Credit') {
                              ReceiptRepository.applyRevenueAggregateDelta(
                                FirebaseFirestore.instance,
                                libraryId,
                                amountDelta: -exitCalc.netRefund,
                                refundsDelta: 1,
                                referenceDate: exitDate,
                              ).ignore();
                            }
                          }

                          // 2b. Void previous active membership receipts so cancelled passes cannot be reused
                          try {
                            final oldReceipts = await FirebaseFirestore.instance
                                .collection('libraries')
                                .doc(libraryId)
                                .collection('receipts')
                                .where('studentId', isEqualTo: s.id)
                                .where('status', isEqualTo: ReceiptStatus.active.name)
                                .get();
                            for (final rDoc in oldReceipts.docs) {
                              if (rDoc.id == settlementReceiptId) continue;
                              final custom = rDoc.data()['customFields'] as Map<String, dynamic>?;
                              if (custom?['isEarlyExitSettlement'] == true) continue;
                              await rDoc.reference.update({
                                'status': ReceiptStatus.voided.name,
                                'voidedReason': 'Early exit settlement${voucherNumber != null ? " ($voucherNumber)" : ""}',
                                'voidedAt': FieldValue.serverTimestamp(),
                              });
                            }
                          } catch (e) {
                            debugPrint('Could not void prior receipts on early exit: $e');
                          }

                          // 3. Mark student as inactive, settle dues to ₹0, credit wallet if chosen, append settlement log
                          final exitSummaryNote = '[Exit Settlement] on ${DateFormat('dd MMM yyyy').format(exitDate)}. '
                              'Cycle: ${exitCalc.usedDays}/${exitCalc.totalCycleDays}d. '
                              'Fair usage: ₹${exitCalc.fairUsageFee.toStringAsFixed(0)}. '
                              'Deduction: ₹${processingFee.toStringAsFixed(0)}. '
                              'Net refund: ₹${exitCalc.netRefund.toStringAsFixed(0)}'
                              '${voucherNumber != null ? " (Voucher: $voucherNumber via $refundMethod)" : ""}. '
                              'Reason: ${reasonCtrl.text.trim().isNotEmpty ? reasonCtrl.text.trim() : "Early exit requested by student"}.';

                          final studentExitUpdate = <String, dynamic>{
                            'membershipStatus': 'inactive',
                            if (refundMethod == 'Wallet Credit' && exitCalc.netRefund > 0)
                              'walletBalance': (s.walletBalance ?? 0.0) + exitCalc.netRefund,
                          };
                          await FirebaseFirestore.instance
                              .collection('libraries')
                              .doc(libraryId)
                              .collection('students')
                              .doc(s.id)
                              .update({
                            ...studentExitUpdate,
                            'previousSeatId': s.seatId,
                            'previousSectionId': s.sectionId,
                            if (releaseSeat) 'seatId': null,
                            if (releaseSeat) 'sectionId': null,
                            'planEndDate': Timestamp.fromDate(exitDate),
                            'pendingDueBalance': 0.0,
                            'notes': (s.notes != null && s.notes!.isNotEmpty) ? '${s.notes}\n$exitSummaryNote' : exitSummaryNote,
                            'updatedAt': FieldValue.serverTimestamp(),
                          });

                          // 4. Record audit entry
                          AuditLogger().log(
                            action: AuditAction.updated,
                            entityType: AuditEntity.student,
                            entityId: s.id,
                            libraryId: libraryId,
                            details: {
                              'action': 'early_exit_settlement',
                              'studentName': s.name,
                              'voucherNumber': voucherNumber,
                              'netRefund': exitCalc.netRefund,
                              'refundMethod': refundMethod,
                              'seatReleased': releaseSeat ? s.seatId : null,
                              if (cascadedCandidate != null) 'waitlistCandidatePromoted': cascadedCandidate.studentName,
                            },
                          );

                          // 5. Send WhatsApp settlement voucher if opted-in
                          if (sendWhatsApp && s.phone.isNotEmpty) {
                            try {
                              final whatsapp = ref.read(whatsappServiceProvider);
                              final libModel = ref.read(currentLibraryProvider).value;
                              await whatsapp.sendEarlyExitSettlement(
                                phone: s.phone,
                                studentName: s.name,
                                libraryName: libModel?.name ?? 'Study Centre',
                                voucherNumber: voucherNumber ?? 'SETTLE-${DateFormat('yyyyMMdd').format(exitDate)}',
                                usedDays: exitCalc.usedDays,
                                totalDays: exitCalc.totalCycleDays,
                                fairUsageFee: exitCalc.fairUsageFee,
                                processingFee: processingFee,
                                netRefund: exitCalc.netRefund,
                                refundMethod: refundMethod,
                                referenceNumber: refCtrl.text.trim().isNotEmpty ? refCtrl.text.trim() : null,
                                seatLabel: formattedSeatLabel,
                                libraryHelpline: libModel?.phone,
                                context: context.mounted ? context : null,
                              );
                            } catch (e) {
                              debugPrint('Error launching WhatsApp settlement confirmation: $e');
                            }
                          }

                          if (context.mounted) {
                            Navigator.pop(ctx);
                            final seatMsg = releaseSeat && s.seatId != null
                                ? ' • Desk $formattedSeatLabel vacated${cascadedCandidate != null ? ' & held for ${cascadedCandidate.studentName}' : ''}'
                                : '';
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Early exit processed ✓ Net refund: ${exitCalc.formattedNetRefund}${voucherNumber != null ? ' (Voucher: $voucherNumber)' : ''}$seatMsg',
                                ),
                                backgroundColor: Colors.green,
                                duration: Duration(seconds: cascadedCandidate != null ? 8 : 4),
                                action: cascadedCandidate != null
                                    ? SnackBarAction(
                                        label: 'WhatsApp Candidate',
                                        textColor: Colors.amberAccent,
                                        onPressed: () {
                                          final libModel = ref.read(currentLibraryProvider).value;
                                          final sectionsList = ref.read(sectionsProvider).value ?? const [];
                                          final matchedSec = sectionsList.where((sec) => sec.id == s.sectionId).firstOrNull;
                                          final resolvedSecName = (matchedSec != null && matchedSec.name.isNotEmpty)
                                              ? matchedSec.name
                                              : 'Main Hall';
                                          ref.read(whatsappServiceProvider).sendWaitingListPromotion(
                                            phone: cascadedCandidate!.studentPhone,
                                            studentName: cascadedCandidate.studentName,
                                            libraryName: libModel?.name ?? 'Study Centre',
                                            seatLabel: formattedSeatLabel,
                                            sectionName: resolvedSecName,
                                            libraryHelpline: libModel?.phone,
                                            libraryAddress: libModel?.address,
                                            adminTemplate: libModel?.waitingListNotificationTemplate,
                                            context: context,
                                          );
                                        },
                                      )
                                    : null,
                              ),
                            );
                            _loadStudent();
                          }
                        } catch (e) {
                          setDlgState(() => isProcessing = false);
                          if (context.mounted) {
                            AppErrorFormatter.showErrorSnackBar(context, e, actionContext: 'student');
                          }
                        }
                      },
              ),
            ],
          );
        },
      ),
    );
  }
}
