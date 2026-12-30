part of 'student_detail_screen.dart';

extension _StudentDetailPlanDialogs on _StudentDetailScreenState {
  Future<void> _showPlanChangeDialog(
    BuildContext context,
    StudentModel s,
    PlanModel targetPlan,
    String libraryId,
    List<PlanModel> allPlans,
  ) async {
    final now = DateTime.now();
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // 1. Resolve student's authentic current plan
    PlanModel? matchedCurrentPlan;
    if (s.planId != null && s.planId != 'custom') {
      matchedCurrentPlan = allPlans.where((p) => p.id == s.planId).firstOrNull;
    }

    final curPlanName = s.customPlanName?.isNotEmpty == true
        ? s.customPlanName!
        : (matchedCurrentPlan?.displayName ?? (planName.isNotEmpty ? planName : 'Current Active Plan'));
    final curPlanPrice = s.customPlanFee ?? (matchedCurrentPlan?.price ?? (planPrice > 0 ? planPrice : 700.0));
    final curStartDate = s.planStartDate ?? now.subtract(const Duration(days: 15));
    final curEndDate = s.planEndDate ?? now.add(const Duration(days: 15));

    final curPlan = matchedCurrentPlan ?? PlanModel(
      id: s.planId ?? 'current',
      libraryId: libraryId,
      name: curPlanName,
      price: curPlanPrice,
      duration: curEndDate.difference(curStartDate).inDays > 0 ? curEndDate.difference(curStartDate).inDays + 1 : 30,
      durationUnit: DurationUnit.days,
      description: '',
      gracePeriodDays: 0,
      isActive: true,
      isFeatured: false,
      displayOrder: 0,
    );

    // 2. Compute pro-rata settlement
    final settlement = PlanCalculatorService.calculatePlanChangeSettlement(
      currentPlan: curPlan,
      targetPlan: targetPlan,
      currentStartDate: curStartDate,
      currentEndDate: curEndDate,
      totalPaidForCurrent: curPlanPrice,
    );

    final todayStart = DateTime(now.year, now.month, now.day);
    final curEndDay = DateTime(curEndDate.year, curEndDate.month, curEndDate.day);
    final canStartAfterExpiry = !curEndDay.isBefore(todayStart);
    final availableWallet = (s.walletBalance ?? 0.0).clamp(0.0, double.infinity);

    // Selected validity mode:
    // 1 = Month-End Aligned according to plan duration (Default for Upgrade & Switch)
    // 2 = Extended Month-End Bundle (+1 Month Extra days preference)
    // 3 = Custom Expiry Date (Student custom preference / exam date)
    // 0 = Schedule on Current Expiry (Default for Downgrade - zero lost days)
    int selectedMode = settlement.transitionType == PlanTransitionType.downgrade ? 0 : 1;
    // Default to Day After Existing End Date when expiring today/active so no day is wasted.
    bool startAfterCurrentExpiry = canStartAfterExpiry;
    DateTime? customStartDate;
    DateTime? customEndDate;
    bool applyWalletCredit = availableWallet > 0;
    String paymentMethod = 'Cash';
    bool recordAsPaid = true;
    final refController = TextEditingController();
    bool isProcessing = false;

    await showDialog(
      context: context,
      barrierDismissible: !isProcessing,
      builder: (dlgContext) {
        return StatefulBuilder(
          builder: (ctx, setDlgState) {
            final int targetMonths = targetPlan.durationUnit == DurationUnit.months
                ? (targetPlan.duration > 0 ? targetPlan.duration : 1)
                : (targetPlan.durationUnit == DurationUnit.weeks
                    ? (targetPlan.duration / 4).round().clamp(1, 12)
                    : (targetPlan.duration / 30).round().clamp(1, 12));

            final DateTime cycleStart = customStartDate ??
                (startAfterCurrentExpiry
                    ? curEndDay.add(const Duration(days: 1))
                    : todayStart);
            final double activeUnusedCredit =
                (startAfterCurrentExpiry || customStartDate != null) ? 0.0 : settlement.unusedCredit;

            final DateTime mode1End = PlanCalculatorService.calculateMonthEndDate(
              startDate: cycleStart,
              durationMonths: targetMonths,
            );
            final int mode1Days = mode1End.difference(cycleStart).inDays + 1;
            final double mode1Gross = PlanCalculatorService.calculateProratedFeeForRange(
              plan: targetPlan,
              startDate: cycleStart,
              endDate: mode1End,
            );

            final DateTime mode2End = PlanCalculatorService.calculateMonthEndDate(
              startDate: cycleStart,
              durationMonths: targetMonths,
              extendExtraMonth: true,
            );
            final int mode2Days = mode2End.difference(cycleStart).inDays + 1;
            final double mode2Gross = PlanCalculatorService.calculateProratedFeeForRange(
              plan: targetPlan,
              startDate: cycleStart,
              endDate: mode2End,
            );

            DateTime effectiveStartDate = cycleStart;
            DateTime effectiveEndDate = mode1End;
            double grossFee = mode1Gross;
            double surplusCredit = 0.0;
            bool isScheduledDowngrade = false;

            if (settlement.transitionType == PlanTransitionType.downgrade && selectedMode == 0) {
              // Mode 0: Scheduled Downgrade on Current Expiry (Zero Lost Days)
              isScheduledDowngrade = true;
              effectiveStartDate = curStartDate;
              effectiveEndDate = curEndDate;
              grossFee = 0.0;
              surplusCredit = 0.0;
            } else if (selectedMode == 1) {
              effectiveStartDate = cycleStart;
              effectiveEndDate = mode1End;
              grossFee = mode1Gross;
              surplusCredit = (activeUnusedCredit - grossFee).clamp(0.0, double.infinity);
            } else if (selectedMode == 2) {
              effectiveStartDate = cycleStart;
              effectiveEndDate = mode2End;
              grossFee = mode2Gross;
              surplusCredit = (activeUnusedCredit - grossFee).clamp(0.0, double.infinity);
            } else if (selectedMode == 3) {
              effectiveStartDate = cycleStart;
              effectiveEndDate = (customEndDate != null && !customEndDate!.isBefore(cycleStart))
                  ? customEndDate!
                  : mode1End;
              grossFee = PlanCalculatorService.calculateProratedFeeForRange(
                plan: targetPlan,
                startDate: effectiveStartDate,
                endDate: effectiveEndDate,
              );
              surplusCredit = (activeUnusedCredit - grossFee).clamp(0.0, double.infinity);
            }

            final double netAfterUnused = isScheduledDowngrade
                ? 0.0
                : (grossFee - activeUnusedCredit).clamp(0.0, double.infinity);
            final double walletApplied = (!isScheduledDowngrade && applyWalletCredit && availableWallet > 0)
                ? availableWallet.clamp(0.0, netAfterUnused)
                : 0.0;
            final double effectiveAmount = (netAfterUnused - walletApplied).clamp(0.0, double.infinity);

            final totalEffectiveDays = effectiveEndDate.difference(effectiveStartDate).inDays + 1;
            final perDayRate = totalEffectiveDays > 0 ? (grossFee / totalEffectiveDays) : 0.0;

            // UI styling based on transition
            IconData headerIcon;
            Color headerColor;
            String titleText;
            String subtitleText;

            if (settlement.transitionType == PlanTransitionType.upgrade) {
              headerIcon = Icons.arrow_circle_up_rounded;
              headerColor = const Color(0xFF10B981);
              titleText = 'Plan Upgrade & Extension';
              subtitleText = 'Month-End Aligned with Fair Pro-Rata Credit';
            } else if (settlement.transitionType == PlanTransitionType.downgrade) {
              headerIcon = Icons.arrow_circle_down_rounded;
              headerColor = const Color(0xFFF59E0B);
              titleText = 'Plan Downgrade & Settlement';
              subtitleText = 'Month-End Protection & Credit Balance Preservation';
            } else {
              headerIcon = Icons.swap_horiz_rounded;
              headerColor = const Color(0xFF3B82F6);
              titleText = 'Shift / Plan Switch';
              subtitleText = 'Zero Surcharge Lateral Transition';
            }

            return AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              titlePadding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
              contentPadding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
              title: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: headerColor.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(headerIcon, color: headerColor, size: 24),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(titleText, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        Text(subtitleText, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                      ],
                    ),
                  ),
                ],
              ),
              content: SizedBox(
                width: math.min(MediaQuery.of(context).size.width - 32, 520),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Overview Comparison Card
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isDark ? const Color(0xFF1E293B) : const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: theme.dividerColor.withValues(alpha: 0.6)),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('CURRENT PLAN', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: theme.colorScheme.outline)),
                                      Text(curPlanName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13), overflow: TextOverflow.ellipsis),
                                      Text('₹${curPlanPrice.toStringAsFixed(0)} • ${settlement.remainingDays}d left', style: const TextStyle(fontSize: 11, color: Colors.grey)),
                                      Text('Till: ${DateFormat('dd MMM yyyy').format(curEndDate)}', style: const TextStyle(fontSize: 10.5, color: Colors.grey)),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: headerColor.withValues(alpha: 0.15),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(Icons.arrow_forward_rounded, size: 16, color: headerColor),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text('TARGET TIER', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: headerColor)),
                                      Text(targetPlan.displayName, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: headerColor), overflow: TextOverflow.ellipsis),
                                      Text('₹${targetPlan.price.toStringAsFixed(0)} catalog rate', style: const TextStyle(fontSize: 11, color: Colors.grey)),
                                      Text('Standard Duration: ${targetPlan.duration} ${targetPlan.durationUnit.name}', style: const TextStyle(fontSize: 10.5, color: Colors.grey)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const Divider(height: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Unused Credit (${settlement.remainingDays} days remaining):', style: const TextStyle(fontSize: 12)),
                                Text('₹${settlement.unusedCredit.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Color(0xFF10B981))),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      Text('Choose Validity & Duration Model:', style: theme.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),

                      // ── DOWNGRADE OPTION 0: SCHEDULE ON CURRENT EXPIRY ──
                      if (settlement.transitionType == PlanTransitionType.downgrade) ...[
                        InkWell(
                          onTap: () => setDlgState(() => selectedMode = 0),
                          borderRadius: BorderRadius.circular(10),
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: selectedMode == 0 ? theme.colorScheme.primaryContainer.withValues(alpha: 0.3) : Colors.transparent,
                              border: Border.all(
                                color: selectedMode == 0 ? theme.colorScheme.primary : theme.dividerColor,
                                width: selectedMode == 0 ? 1.8 : 1.0,
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  selectedMode == 0 ? Icons.radio_button_checked : Icons.radio_button_off,
                                  color: selectedMode == 0 ? theme.colorScheme.primary : Colors.grey,
                                  size: 18,
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Row(
                                        children: [
                                          Text('Schedule on Current Expiry', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                          SizedBox(width: 6),
                                          Text('(Recommended • No Lost Days)', style: TextStyle(color: Color(0xFF10B981), fontSize: 11, fontWeight: FontWeight.bold)),
                                        ],
                                      ),
                                      Text(
                                        'Keep current $curPlanName until ${DateFormat('dd MMM yyyy').format(curEndDate)} (${settlement.remainingDays}d left). Automatically renews as ${targetPlan.displayName} on next cycle with zero lost days.',
                                        style: const TextStyle(fontSize: 11, color: Colors.grey),
                                      ),
                                    ],
                                  ),
                                ),
                                const Text('₹0', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],

                      if (!isScheduledDowngrade) ...[
                        Text(
                          'Start New Cycle From:',
                          style: theme.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            if (canStartAfterExpiry)
                              ChoiceChip(
                                label: Text(
                                  'After Expiry (${DateFormat('dd MMM').format(curEndDay.add(const Duration(days: 1)))})',
                                  style: const TextStyle(fontSize: 11.5),
                                ),
                                selected: startAfterCurrentExpiry && customStartDate == null,
                                onSelected: (_) => setDlgState(() {
                                  startAfterCurrentExpiry = true;
                                  customStartDate = null;
                                }),
                              ),
                            ChoiceChip(
                              label: Text(
                                'Today (${DateFormat('dd MMM').format(todayStart)})',
                                style: const TextStyle(fontSize: 11.5),
                              ),
                              selected: !startAfterCurrentExpiry && customStartDate == null,
                              onSelected: (_) => setDlgState(() {
                                startAfterCurrentExpiry = false;
                                customStartDate = null;
                              }),
                            ),
                            ActionChip(
                              avatar: const Icon(Icons.edit_calendar_rounded, size: 15),
                              label: Text(
                                customStartDate != null
                                    ? 'Start: ${DateFormat('dd MMM yyyy').format(customStartDate!)}'
                                    : 'Custom Start',
                                style: const TextStyle(fontSize: 11.5),
                              ),
                              onPressed: () async {
                                final picked = await showDatePicker(
                                  context: context,
                                  initialDate: cycleStart,
                                  firstDate: todayStart.subtract(const Duration(days: 60)),
                                  lastDate: todayStart.add(const Duration(days: 180)),
                                  helpText: 'SELECT PLAN START DATE',
                                );
                                if (picked != null) {
                                  setDlgState(() {
                                    customStartDate = DateTime(picked.year, picked.month, picked.day);
                                    startAfterCurrentExpiry = false;
                                  });
                                }
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                      ],

                      // ── MODE 1: MONTH-END ALIGNED (STANDARD / RECOMMENDED) ──
                      InkWell(
                        onTap: () => setDlgState(() => selectedMode = 1),
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: selectedMode == 1 ? theme.colorScheme.primaryContainer.withValues(alpha: 0.3) : Colors.transparent,
                            border: Border.all(
                              color: selectedMode == 1 ? theme.colorScheme.primary : theme.dividerColor,
                              width: selectedMode == 1 ? 1.8 : 1.0,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                selectedMode == 1 ? Icons.radio_button_checked : Icons.radio_button_off,
                                color: selectedMode == 1 ? theme.colorScheme.primary : Colors.grey,
                                size: 18,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        const Text('Month-End Aligned', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                        const SizedBox(width: 6),
                                        if (settlement.transitionType != PlanTransitionType.downgrade)
                                          const Text('(Recommended)', style: TextStyle(color: Color(0xFF10B981), fontSize: 11, fontWeight: FontWeight.bold)),
                                      ],
                                    ),
                                    Text(
                                      'New Validity: ${DateFormat('dd MMM yyyy').format(cycleStart)} ➔ ${DateFormat('dd MMM yyyy').format(mode1End)} ($mode1Days days • Month End)',
                                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: theme.colorScheme.primary),
                                    ),
                                    Text(
                                      activeUnusedCredit > 0
                                          ? 'Prorated rate: ₹${mode1Gross.toStringAsFixed(0)} − ₹${activeUnusedCredit.toStringAsFixed(0)} unused credit.'
                                          : 'Cycle fee: ₹${mode1Gross.toStringAsFixed(0)} (zero overlap with current plan).',
                                      style: const TextStyle(fontSize: 10.5, color: Colors.grey),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                '₹${(mode1Gross - activeUnusedCredit).clamp(0.0, double.infinity).toStringAsFixed(0)}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),

                      // ── MODE 2: EXTENDED MONTH-END BUNDLE (EXTRA DAYS PREFERENCE) ──
                      InkWell(
                        onTap: () => setDlgState(() => selectedMode = 2),
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: selectedMode == 2 ? theme.colorScheme.primaryContainer.withValues(alpha: 0.3) : Colors.transparent,
                            border: Border.all(
                              color: selectedMode == 2 ? theme.colorScheme.primary : theme.dividerColor,
                              width: selectedMode == 2 ? 1.8 : 1.0,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                selectedMode == 2 ? Icons.radio_button_checked : Icons.radio_button_off,
                                color: selectedMode == 2 ? theme.colorScheme.primary : Colors.grey,
                                size: 18,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Row(
                                      children: [
                                        Text('Extended Month-End Bundle', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                        SizedBox(width: 6),
                                        Text('(Extra Days Option)', style: TextStyle(color: Colors.blue, fontSize: 11, fontWeight: FontWeight.bold)),
                                      ],
                                    ),
                                    Text(
                                      'New Validity: ${DateFormat('dd MMM yyyy').format(cycleStart)} ➔ ${DateFormat('dd MMM yyyy').format(mode2End)} ($mode2Days days • Next Month End)',
                                      style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
                                    ),
                                    const Text(
                                      'Remainder of current month + full subsequent duration bundled till month-end.',
                                      style: TextStyle(fontSize: 10.5, color: Colors.grey),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                '₹${(mode2Gross - activeUnusedCredit).clamp(0.0, double.infinity).toStringAsFixed(0)}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),

                      // ── MODE 3: CUSTOM EXPIRE DATE (STUDENT PREFERENCE / EXAM DATE) ──
                      InkWell(
                        onTap: () => setDlgState(() => selectedMode = 3),
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: selectedMode == 3 ? theme.colorScheme.primaryContainer.withValues(alpha: 0.3) : Colors.transparent,
                            border: Border.all(
                              color: selectedMode == 3 ? theme.colorScheme.primary : theme.dividerColor,
                              width: selectedMode == 3 ? 1.8 : 1.0,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    selectedMode == 3 ? Icons.radio_button_checked : Icons.radio_button_off,
                                    color: selectedMode == 3 ? theme.colorScheme.primary : Colors.grey,
                                    size: 18,
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Row(
                                          children: [
                                            Text('Custom Expiry / Exam Date', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                            SizedBox(width: 6),
                                            Text('(Student Preference)', style: TextStyle(color: Colors.deepPurple, fontSize: 11, fontWeight: FontWeight.bold)),
                                          ],
                                        ),
                                        Text(
                                          'Custom Days: ${DateFormat('dd MMM yyyy').format(effectiveStartDate)} ➔ ${DateFormat('dd MMM yyyy').format(effectiveEndDate)} ($totalEffectiveDays days)',
                                          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Text(
                                    effectiveAmount > 0
                                        ? '₹${effectiveAmount.toStringAsFixed(0)}'
                                        : (surplusCredit > 0 ? '+₹${surplusCredit.toStringAsFixed(0)} Cr' : '₹0'),
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                      color: surplusCredit > 0 ? const Color(0xFF10B981) : null,
                                    ),
                                  ),
                                ],
                              ),
                              if (selectedMode == 3) ...[
                                const SizedBox(height: 10),
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: [
                                    OutlinedButton.icon(
                                      style: OutlinedButton.styleFrom(
                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                        visualDensity: VisualDensity.compact,
                                      ),
                                      icon: const Icon(Icons.play_arrow_rounded, size: 16),
                                      label: Text(
                                        'Start: ${DateFormat('dd MMM yyyy').format(effectiveStartDate)}',
                                        style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold),
                                      ),
                                      onPressed: () async {
                                        final picked = await showDatePicker(
                                          context: context,
                                          initialDate: effectiveStartDate,
                                          firstDate: todayStart.subtract(const Duration(days: 60)),
                                          lastDate: todayStart.add(const Duration(days: 180)),
                                          helpText: 'SELECT CUSTOM START DATE',
                                        );
                                        if (picked != null) {
                                          setDlgState(() {
                                            customStartDate = DateTime(picked.year, picked.month, picked.day);
                                            startAfterCurrentExpiry = false;
                                          });
                                        }
                                      },
                                    ),
                                    OutlinedButton.icon(
                                      style: OutlinedButton.styleFrom(
                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                        visualDensity: VisualDensity.compact,
                                      ),
                                      icon: const Icon(Icons.calendar_month_rounded, size: 16),
                                      label: Text(
                                        'End: ${DateFormat('dd MMM yyyy').format(effectiveEndDate)}',
                                        style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold),
                                      ),
                                      onPressed: () async {
                                        final picked = await showDatePicker(
                                          context: context,
                                          initialDate: effectiveEndDate,
                                          firstDate: effectiveStartDate.add(const Duration(days: 1)),
                                          lastDate: effectiveStartDate.add(const Duration(days: 400)),
                                          helpText: 'SELECT CUSTOM EXPIRY DATE',
                                        );
                                        if (picked != null) {
                                          setDlgState(() {
                                            customEndDate = DateTime(picked.year, picked.month, picked.day, 23, 59, 59, 999);
                                          });
                                        }
                                      },
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'Live Per-Day Calc: $totalEffectiveDays days × ₹${perDayRate.toStringAsFixed(1)}/day = ₹${grossFee.toStringAsFixed(0)}',
                                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.deepPurple.shade400),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                      if (availableWallet > 0 && !isScheduledDowngrade) ...[
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFF10B981).withValues(alpha: 0.09),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: const Color(0xFF10B981).withValues(alpha: 0.35)),
                          ),
                          child: Column(
                            children: [
                              SwitchListTile.adaptive(
                                contentPadding: EdgeInsets.zero,
                                dense: true,
                                value: applyWalletCredit,
                                title: Text(
                                  'Auto-Apply Wallet Credit (₹${availableWallet.toStringAsFixed(0)})',
                                  style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold, color: Color(0xFF047857)),
                                ),
                                subtitle: Text(
                                  applyWalletCredit
                                      ? 'Applying ₹${walletApplied.toStringAsFixed(0)} • Remaining wallet: ₹${(availableWallet - walletApplied + surplusCredit).toStringAsFixed(0)}'
                                      : 'Wallet balance will remain untouched at ₹${availableWallet.toStringAsFixed(0)}',
                                  style: const TextStyle(fontSize: 11),
                                ),
                                onChanged: (v) => setDlgState(() => applyWalletCredit = v),
                              ),
                              const Divider(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Gross: ₹${grossFee.toStringAsFixed(0)}'
                                    '${activeUnusedCredit > 0 ? " − Plan Cr: ₹${activeUnusedCredit.toStringAsFixed(0)}" : ""}'
                                    '${walletApplied > 0 ? " − Wallet: ₹${walletApplied.toStringAsFixed(0)}" : ""}',
                                    style: const TextStyle(fontSize: 11, color: Colors.grey),
                                  ),
                                  Text(
                                    'Net: ₹${effectiveAmount.toStringAsFixed(0)}',
                                    style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold, color: Color(0xFF047857)),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                      const SizedBox(height: 16),

                      // Payment Details (shown only if money is collected)
                      if (effectiveAmount > 0) ...[
                        Text('Payment & Collection Method:', style: theme.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Row(
                          children: ['Cash', 'UPI', 'Card', 'Bank Transfer'].map((m) {
                            return Padding(
                              padding: const EdgeInsets.only(right: 6),
                              child: ChoiceChip(
                                label: Text(m, style: const TextStyle(fontSize: 12)),
                                selected: paymentMethod == m,
                                onSelected: (val) {
                                  if (val) setDlgState(() => paymentMethod = m);
                                },
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 10),
                        TextField(
                          controller: refController,
                          decoration: const InputDecoration(
                            labelText: 'Reference / UTR / Note (Optional)',
                            hintText: 'e.g. UPI/20261105/982123',
                            border: OutlineInputBorder(),
                            isDense: true,
                          ),
                        ),
                        const SizedBox(height: 8),
                        SwitchListTile.adaptive(
                          contentPadding: EdgeInsets.zero,
                          value: recordAsPaid,
                          title: const Text('Mark Surcharge as Paid Now', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold)),
                          subtitle: const Text('Turn off to add ₹ difference to pending student dues instead', style: TextStyle(fontSize: 11)),
                          onChanged: (v) => setDlgState(() => recordAsPaid = v),
                        ),
                      ],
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
                  style: FilledButton.styleFrom(backgroundColor: headerColor),
                  icon: isProcessing
                      ? const SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                      : const Icon(Icons.check_circle_rounded, size: 18),
                  label: Text(
                    isProcessing
                        ? 'Processing…'
                        : (isScheduledDowngrade
                            ? 'Schedule Downgrade (₹0)'
                            : (effectiveAmount > 0
                                ? 'Confirm Plan Change (₹${effectiveAmount.toStringAsFixed(0)})'
                                : (surplusCredit > 0
                                    ? 'Confirm Plan Change (+₹${surplusCredit.toStringAsFixed(0)} to Wallet)'
                                    : 'Confirm Plan Change (₹0)'))),
                  ),
                  onPressed: isProcessing
                      ? null
                      : () async {
                          setDlgState(() => isProcessing = true);
                          try {
                            String? receiptNumber;

                            // 1. Generate receipt & matching ledger payment atomically if money is collected
                            if (effectiveAmount > 0 && recordAsPaid) {
                              final receiptRepo = ReceiptRepository();
                              receiptNumber = await receiptRepo.getNextReceiptNumber(libraryId);

                              await receiptRepo.generateReceipt(
                                libraryId,
                                ReceiptModel(
                                  id: '',
                                  libraryId: libraryId,
                                  receiptNumber: receiptNumber,
                                  studentId: s.id,
                                  studentUserId: s.userId,
                                  planId: targetPlan.id,
                                  amount: effectiveAmount,
                                  paymentMethod: paymentMethod,
                                  validFrom: effectiveStartDate,
                                  validTo: effectiveEndDate,
                                  customFields: {
                                    'actionType': settlement.transitionType.name,
                                    'previousPlanName': curPlanName,
                                    'unusedCredit': settlement.unusedCredit,
                                    'proratedDays': settlement.remainingDays,
                                    'note': '${settlement.transitionType.name.toUpperCase()}: $curPlanName ➔ ${targetPlan.displayName}',
                                  },
                                  status: ReceiptStatus.active,
                                ),
                                recordMatchingPayment: true,
                                extraPaymentFields: {
                                  'studentName': s.name,
                                  'planId': targetPlan.id,
                                  'planName': targetPlan.displayName,
                                  if (refController.text.trim().isNotEmpty)
                                    'referenceNumber': refController.text.trim(),
                                  'notes': 'Plan ${settlement.transitionType.name} from $curPlanName to ${targetPlan.displayName}',
                                },
                              );
                            }

                            // 2. Store planHistory snapshot for 1-Click Undo
                            await FirebaseFirestore.instance
                                .collection('libraries')
                                .doc(libraryId)
                                .collection('students')
                                .doc(s.id)
                                .collection('planHistory')
                                .add({
                              'actionType': settlement.transitionType.name,
                              'previousPlanId': s.planId,
                              'previousPlanName': curPlanName,
                              'previousPlanPrice': curPlanPrice,
                              'previousStartDate': Timestamp.fromDate(curStartDate),
                              'previousEndDate': Timestamp.fromDate(curEndDate),
                              'targetPlanId': targetPlan.id,
                              'targetPlanName': targetPlan.displayName,
                              'targetPlanPrice': targetPlan.price,
                              'newStartDate': Timestamp.fromDate(effectiveStartDate),
                              'newEndDate': Timestamp.fromDate(effectiveEndDate),
                              'unusedCredit': activeUnusedCredit,
                              'walletApplied': walletApplied,
                              'amountPaid': effectiveAmount,
                              'surplusCreditedToWallet': surplusCredit,
                              'paymentMethod': paymentMethod,
                              'receiptNumber': receiptNumber,
                              'isReverted': false,
                              'createdAt': FieldValue.serverTimestamp(),
                            });

                            // 3. Update Student Profile
                            final auditNote = '[Plan ${settlement.transitionType.name.toUpperCase()}] $curPlanName ➔ ${targetPlan.displayName} (${DateFormat('dd MMM yyyy').format(now)}): '
                                '${isScheduledDowngrade ? 'Scheduled on next renewal.' : 'Valid till ${DateFormat('dd MMM yyyy').format(effectiveEndDate)}.'} '
                                '${effectiveAmount > 0 ? '₹${effectiveAmount.toStringAsFixed(0)} paid via $paymentMethod.' : ''} '
                                '${surplusCredit > 0 ? '₹${surplusCredit.toStringAsFixed(0)} credited to wallet.' : ''} '
                                '${receiptNumber != null ? 'Receipt: $receiptNumber' : ''}';

                            final updatedNotes = s.notes != null && s.notes!.isNotEmpty ? '${s.notes}\n$auditNote' : auditNote;

                            final Map<String, dynamic> studentUpdates = {
                              'notes': updatedNotes,
                              'updatedAt': FieldValue.serverTimestamp(),
                            };

                            if (isScheduledDowngrade) {
                              studentUpdates['scheduledPlanId'] = targetPlan.id;
                              studentUpdates['scheduledPlanName'] = targetPlan.displayName;
                            } else {
                              studentUpdates['planId'] = targetPlan.id;
                              studentUpdates['customPlanName'] = FieldValue.delete();
                              studentUpdates['customPlanFee'] = FieldValue.delete();
                              studentUpdates['planStartDate'] = Timestamp.fromDate(effectiveStartDate);
                              studentUpdates['planEndDate'] = Timestamp.fromDate(effectiveEndDate);
                              studentUpdates['membershipStatus'] = MembershipStatus.active.name;
                              studentUpdates['scheduledPlanId'] = FieldValue.delete();
                              studentUpdates['scheduledPlanName'] = FieldValue.delete();

                              if (!recordAsPaid && effectiveAmount > 0) {
                                studentUpdates['pendingDueBalance'] = (s.pendingDueBalance ?? 0.0) + effectiveAmount;
                              }
                              final updatedWallet = (availableWallet - walletApplied + surplusCredit).clamp(0.0, double.infinity);
                              if (walletApplied > 0 || surplusCredit > 0) {
                                studentUpdates['walletBalance'] = updatedWallet > 0 ? updatedWallet : FieldValue.delete();
                              }
                            }

                            await FirebaseFirestore.instance
                                .collection('libraries')
                                .doc(libraryId)
                                .collection('students')
                                .doc(s.id)
                                .update(studentUpdates);

                            if (!isScheduledDowngrade && (walletApplied > 0 || surplusCredit > 0)) {
                              final updatedWalletAfter =
                                  (availableWallet - walletApplied + surplusCredit).clamp(0.0, double.infinity);
                              if (walletApplied > 0) {
                                await WalletLedgerService.recordTransaction(
                                  libraryId: libraryId,
                                  studentId: s.id,
                                  type: WalletTxType.renewalApplied,
                                  amountDelta: -walletApplied,
                                  balanceAfter: updatedWalletAfter,
                                  title: 'Applied on Plan Change (${targetPlan.displayName})',
                                  reason: receiptNumber != null ? 'Receipt #$receiptNumber' : null,
                                  sourceId: receiptNumber,
                                );
                              }
                              if (surplusCredit > 0) {
                                await WalletLedgerService.recordTransaction(
                                  libraryId: libraryId,
                                  studentId: s.id,
                                  type: WalletTxType.planChangeCredit,
                                  amountDelta: surplusCredit,
                                  balanceAfter: updatedWalletAfter,
                                  title: 'Plan Change Surplus Credit',
                                  reason: '$curPlanName ➔ ${targetPlan.displayName}',
                                  sourceId: receiptNumber,
                                );
                              }
                            }

                            // 4. Audit Log
                            AuditLogger().log(
                              action: AuditAction.updated,
                              entityType: AuditEntity.student,
                              libraryId: libraryId,
                              entityId: s.id,
                              entityName: s.name,
                              summary:
                                  'Changed plan for ${s.name}: $curPlanName ➔ ${targetPlan.displayName} (₹${effectiveAmount.toStringAsFixed(0)}${walletApplied > 0 ? ", Wallet ₹${walletApplied.toStringAsFixed(0)} applied" : ""})',
                              changes: {
                                'planName': {'from': curPlanName, 'to': targetPlan.displayName},
                                'planStartDate': {'from': curStartDate.toIso8601String(), 'to': effectiveStartDate.toIso8601String()},
                                'planEndDate': {'from': curEndDate.toIso8601String(), 'to': effectiveEndDate.toIso8601String()},
                              },
                              details: {
                                'studentName': s.name,
                                'planChange': true,
                                'transitionType': settlement.transitionType.name,
                                'previousPlan': curPlanName,
                                'newPlan': targetPlan.displayName,
                                'amount': effectiveAmount,
                                if (walletApplied > 0) 'walletApplied': walletApplied,
                                'receiptNumber': ?receiptNumber,
                              },
                            ).ignore();

                            // 5. Soundbox announcement (if money collected)
                            if (recordAsPaid && effectiveAmount > 0) {
                              final libModel = ref.read(currentLibraryProvider).value;
                              ref.read(soundboxServiceProvider).announcePayment(
                                amount: effectiveAmount,
                                studentName: s.name,
                                seatLabel: s.seatId != null ? SeatHelper.formatSeatLabel(seatId: s.seatId) : null,
                                libraryName: libModel?.name,
                              );
                            }

                            if (context.mounted) {
                              Navigator.pop(ctx);
                              Navigator.pop(context); // Close assign plan sheet
                              _loadStudent();

                              // 6. Show Success & WhatsApp Confirmation dialog
                              _showPlanChangeSuccessDialog(
                                context: context,
                                student: s,
                                transitionType: settlement.transitionType,
                                previousPlanName: curPlanName,
                                newPlanName: targetPlan.displayName,
                                startDate: effectiveStartDate,
                                endDate: effectiveEndDate,
                                amountPaid: effectiveAmount,
                                surplusCredit: surplusCredit,
                                paymentMethod: paymentMethod,
                                receiptNumber: receiptNumber,
                                isScheduled: isScheduledDowngrade,
                                unusedCredit: settlement.unusedCredit,
                              );
                            }
                          } catch (e) {
                            setDlgState(() => isProcessing = false);
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(AppErrorFormatter.toUserFriendly(e)), backgroundColor: Colors.red),
                              );
                            }
                          }
                        },
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showPlanChangeSuccessDialog({
    required BuildContext context,
    required StudentModel student,
    required PlanTransitionType transitionType,
    required String previousPlanName,
    required String newPlanName,
    required DateTime startDate,
    required DateTime endDate,
    required double amountPaid,
    required double surplusCredit,
    required String paymentMethod,
    String? receiptNumber,
    required bool isScheduled,
    required double unusedCredit,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final totalDays = endDate.difference(startDate).inDays + 1;

    String actionLabel;
    IconData actionIcon;
    Color actionColor;

    if (transitionType == PlanTransitionType.upgrade) {
      actionLabel = 'Plan Upgrade & Extension';
      actionIcon = Icons.arrow_circle_up_rounded;
      actionColor = const Color(0xFF10B981);
    } else if (transitionType == PlanTransitionType.downgrade) {
      actionLabel = isScheduled ? 'Scheduled Plan Downgrade' : 'Plan Downgrade';
      actionIcon = Icons.arrow_circle_down_rounded;
      actionColor = const Color(0xFFF59E0B);
    } else {
      actionLabel = 'Shift / Plan Switch';
      actionIcon = Icons.swap_horiz_rounded;
      actionColor = const Color(0xFF3B82F6);
    }

    showDialog(
      context: context,
      builder: (dlgCtx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        titlePadding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
        contentPadding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: actionColor.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(actionIcon, color: actionColor, size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Plan Updated Successfully!', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text(actionLabel, style: TextStyle(fontSize: 12, color: actionColor, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          ],
        ),
        content: SizedBox(
          width: math.min(MediaQuery.of(context).size.width - 32, 440),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF1E293B) : const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: theme.dividerColor.withValues(alpha: 0.6)),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Student:', style: TextStyle(fontSize: 12, color: Colors.grey)),
                        const SizedBox(width: 8),
                        Flexible(child: Text(student.name, textAlign: TextAlign.end, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13))),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Plan Transition:', style: TextStyle(fontSize: 12, color: Colors.grey)),
                        const SizedBox(width: 8),
                        Flexible(child: Text('$previousPlanName ➔ $newPlanName', textAlign: TextAlign.end, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
                      ],
                    ),
                    const Divider(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('New Validity Period:', style: TextStyle(fontSize: 12, color: Colors.grey)),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            '${DateFormat('dd MMM yyyy').format(startDate)} ➔ ${DateFormat('dd MMM yyyy').format(endDate)}',
                            textAlign: TextAlign.end,
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: theme.colorScheme.primary),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Total Duration:', style: TextStyle(fontSize: 12, color: Colors.grey)),
                        const SizedBox(width: 8),
                        Flexible(child: Text('$totalDays Days (Month End)', textAlign: TextAlign.end, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
                      ],
                    ),
                    if (amountPaid > 0) ...[
                      const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Amount Paid:', style: TextStyle(fontSize: 12, color: Colors.grey)),
                          const SizedBox(width: 8),
                          Flexible(child: Text('₹${amountPaid.toStringAsFixed(0)} ($paymentMethod)', textAlign: TextAlign.end, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Color(0xFF10B981)))),
                        ],
                      ),
                    ],
                    if (surplusCredit > 0) ...[
                      const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Wallet Credit Stored:', style: TextStyle(fontSize: 12, color: Colors.grey)),
                          const SizedBox(width: 8),
                          Flexible(child: Text('₹${surplusCredit.toStringAsFixed(0)}', textAlign: TextAlign.end, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Color(0xFF10B981)))),
                        ],
                      ),
                    ],
                    if (receiptNumber != null) ...[
                      const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Receipt Voucher:', style: TextStyle(fontSize: 12, color: Colors.grey)),
                          const SizedBox(width: 8),
                          Flexible(child: Text(receiptNumber, textAlign: TextAlign.end, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Icon(Icons.check_circle_outline, size: 16, color: theme.colorScheme.primary),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'Digital Student Pass & QR code validity updated immediately in the app.',
                      style: TextStyle(fontSize: 11.5, color: Colors.grey),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dlgCtx),
            child: const Text('Done'),
          ),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF25D366),
              foregroundColor: Colors.white,
            ),
            icon: const Icon(Icons.share_rounded, size: 16),
            label: const Text('Share on WhatsApp'),
            onPressed: () async {
              final libModel = ref.read(currentLibraryProvider).value;
              await WhatsAppService().sendPlanChangeConfirmation(
                phone: student.phone,
                studentName: student.name,
                libraryName: libModel?.name ?? 'Study Centre',
                transitionType: transitionType,
                oldPlanName: previousPlanName,
                newPlanName: newPlanName,
                receiptNumber: receiptNumber ?? 'N/A',
                unusedCredit: unusedCredit,
                netPaid: amountPaid,
                surplusCredit: surplusCredit,
                paymentMethod: paymentMethod,
                newStartDate: startDate,
                newExpiryDate: endDate,
                libraryHelpline: libModel?.phone,
                context: context.mounted ? context : null,
              );
            },
          ),
        ],
      ),
    );
  }

  Future<void> _showUndoPlanChangeDialog(
    BuildContext context,
    String historyDocId,
    Map<String, dynamic> historyData,
    StudentModel s,
  ) async {
    final libraryId = ref.read(currentLibraryIdProvider);
    if (libraryId == null) return;

    final prevPlanId = historyData['previousPlanId'] as String?;
    final prevPlanName = historyData['previousPlanName'] as String? ?? 'Previous Plan';
    final prevStartDate = (historyData['previousStartDate'] as Timestamp?)?.toDate();
    final prevEndDate = (historyData['previousEndDate'] as Timestamp?)?.toDate();
    final amountPaid = (historyData['amountPaid'] as num?)?.toDouble() ?? 0.0;
    final receiptNumber = historyData['receiptNumber'] as String?;
    final surplusCredited = (historyData['surplusCreditedToWallet'] as num?)?.toDouble() ?? 0.0;

    bool isProcessing = false;

    await showDialog(
      context: context,
      builder: (dlgContext) => StatefulBuilder(
        builder: (ctx, setDlgState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          title: const Row(
            children: [
              Icon(Icons.restore_rounded, color: Colors.amber, size: 24),
              SizedBox(width: 10),
              Text('Undo Plan Change', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Are you sure you want to revert the plan back to "$prevPlanName"?'),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.grey.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('• Restores Plan: $prevPlanName', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                    if (prevStartDate != null && prevEndDate != null)
                      Text('• Restores Validity: ${DateFormat('dd MMM yyyy').format(prevStartDate)} ➔ ${DateFormat('dd MMM yyyy').format(prevEndDate)}', style: const TextStyle(fontSize: 11)),
                    if (amountPaid > 0)
                      Text('• Note: Receipt #$receiptNumber (₹${amountPaid.toStringAsFixed(0)}) will be marked as Voided.', style: const TextStyle(fontSize: 11, color: Colors.red)),
                    if (surplusCredited > 0)
                      Text('• Note: ₹${surplusCredited.toStringAsFixed(0)} wallet credit will be retracted.', style: const TextStyle(fontSize: 11, color: Colors.orange)),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: isProcessing ? null : () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            FilledButton.icon(
              style: FilledButton.styleFrom(backgroundColor: Colors.amber.shade800),
              icon: const Icon(Icons.undo_rounded, size: 16),
              label: const Text('Confirm Restore'),
              onPressed: isProcessing
                  ? null
                  : () async {
                      setDlgState(() => isProcessing = true);
                      try {
                        // 1. Revert Student Profile
                        final Map<String, dynamic> revertUpdates = {
                          'planId': prevPlanId,
                          'customPlanName': FieldValue.delete(),
                          'customPlanFee': FieldValue.delete(),
                          'scheduledPlanId': FieldValue.delete(),
                          'scheduledPlanName': FieldValue.delete(),
                          'notes': '${s.notes ?? ''}\n[Plan Restored] Reverted change on ${DateFormat('dd MMM yyyy HH:mm').format(DateTime.now())}. Restored to $prevPlanName.',
                          'updatedAt': FieldValue.serverTimestamp(),
                        };
                        if (prevStartDate != null) {
                          revertUpdates['planStartDate'] = Timestamp.fromDate(prevStartDate);
                        }
                        if (prevEndDate != null) {
                          revertUpdates['planEndDate'] = Timestamp.fromDate(prevEndDate);
                        }
                        if (surplusCredited > 0) {
                          revertUpdates['walletBalance'] = FieldValue.increment(-surplusCredited);
                        }

                        await FirebaseFirestore.instance
                            .collection('libraries')
                            .doc(libraryId)
                            .collection('students')
                            .doc(s.id)
                            .update(revertUpdates);

                        // 2. Mark planHistory as reverted
                        await FirebaseFirestore.instance
                            .collection('libraries')
                            .doc(libraryId)
                            .collection('students')
                            .doc(s.id)
                            .collection('planHistory')
                            .doc(historyDocId)
                            .update({
                          'isReverted': true,
                          'revertedAt': FieldValue.serverTimestamp(),
                        });

                        // 3. Void receipt if any
                        if (receiptNumber != null) {
                          final rcSnap = await FirebaseFirestore.instance
                              .collection('libraries')
                              .doc(libraryId)
                              .collection('receipts')
                              .where('receiptNumber', isEqualTo: receiptNumber)
                              .limit(1)
                              .get();
                          if (rcSnap.docs.isNotEmpty) {
                            await rcSnap.docs.first.reference.update({
                              'status': 'voided',
                              'cancellationReason': 'Plan change undone by admin',
                              'cancelledAt': FieldValue.serverTimestamp(),
                            });
                          }
                        }

                        // 4. Audit Log
                        AuditLogger().log(
                          action: AuditAction.restored,
                          entityType: AuditEntity.student,
                          libraryId: libraryId,
                          entityId: s.id,
                          details: {'undoneHistoryId': historyDocId, 'restoredPlan': prevPlanName},
                        ).ignore();

                        if (context.mounted) {
                          Navigator.pop(ctx);
                          _loadStudent();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Plan restored back to "$prevPlanName"! ✓'),
                              backgroundColor: const Color(0xFF10B981),
                            ),
                          );
                        }
                      } catch (e) {
                        setDlgState(() => isProcessing = false);
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(AppErrorFormatter.toUserFriendly(e)), backgroundColor: Colors.red),
                          );
                        }
                      }
                    },
            ),
          ],
        ),
      ),
    );
  }

  void _showAdjustDatesDialog(StudentModel s) {
    DateTime selectedAdmissionDate = s.effectiveAdmissionDate;
    DateTime? selectedPlanStartDate = s.planStartDate;
    DateTime? selectedPlanEndDate = s.planEndDate;
    bool shiftEndDateAutomatically = true;
    bool isSaving = false;
    bool recalculateDueProRata = false;

    final allPlans = ref.read(plansStreamProvider).value ?? [];
    PlanModel? enrolledPlan;
    if (s.planId != null && s.planId!.isNotEmpty) {
      try {
        enrolledPlan = allPlans.firstWhere((p) => p.id == s.planId);
      } catch (_) {}
    }

    int standardDurationDays = 30;
    if (enrolledPlan != null) {
      if (enrolledPlan.durationUnit == DurationUnit.months) {
        standardDurationDays = enrolledPlan.duration * 30;
      } else if (enrolledPlan.durationUnit == DurationUnit.weeks) {
        standardDurationDays = enrolledPlan.duration * 7;
      } else {
        standardDurationDays = enrolledPlan.duration;
      }
    }

    final double planPrice = enrolledPlan?.price ?? s.customPlanFee ?? 1000.0;
    final double currentPendingDue = s.pendingDueBalance ?? 0.0;

    showDialog<void>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (ctx, setDialogState) {
          final theme = Theme.of(ctx);

          final curStart = selectedPlanStartDate ?? selectedAdmissionDate;
          final curEnd = selectedPlanEndDate ?? curStart.add(Duration(days: standardDurationDays));
          final int selectedDurationDays = curEnd.difference(curStart).inDays + 1;
          final int varianceDays = selectedDurationDays - standardDurationDays;

          final durationSummary = selectedDurationDays >= 30
              ? '$selectedDurationDays Days (~${(selectedDurationDays / 30).toStringAsFixed(1)} Mo)'
              : '$selectedDurationDays Days';

          final double dailyRate = standardDurationDays > 0 ? (planPrice / standardDurationDays) : (planPrice / 30);
          final double proRataFee = (selectedDurationDays * dailyRate).roundToDouble();
          final bool isPaidEnrollment = s.membershipStatus != MembershipStatus.pending;
          final double paidAmount = isPaidEnrollment
              ? math.max(0.0, planPrice - currentPendingDue)
              : 0.0;
          final double recalculatedDue = math.max(0.0, proRataFee - paidAmount);
          final double excessCredit = math.max(0.0, paidAmount - proRataFee);

          return AlertDialog(
            insetPadding: MediaQuery.of(ctx).size.width < 600
                ? const EdgeInsets.symmetric(horizontal: 10, vertical: 12)
                : const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            contentPadding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            actionsPadding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(Icons.edit_calendar_rounded, color: theme.colorScheme.primary, size: 22),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'Adjust Admission & Cycle Dates',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Student: ${s.name}',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                  if (enrolledPlan != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(
                        'Enrolled Plan: ${enrolledPlan.name} ($standardDurationDays Days @ ₹${planPrice.toInt()})',
                        style: TextStyle(fontSize: 11.5, color: theme.colorScheme.onSurfaceVariant),
                      ),
                    ),
                  const SizedBox(height: 12),

                  // 1. Admission Date
                  const Text('Admission Date (Member Since)', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  InkWell(
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: ctx,
                        initialDate: selectedAdmissionDate,
                        firstDate: DateTime(2015),
                        lastDate: DateTime(2035),
                        helpText: 'SELECT ADMISSION DATE',
                      );
                      if (picked != null) {
                        setDialogState(() => selectedAdmissionDate = picked);
                      }
                    },
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        border: Border.all(color: theme.colorScheme.outlineVariant),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.history_edu_rounded, size: 18, color: theme.colorScheme.primary),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              DateFormat('dd MMMM yyyy').format(selectedAdmissionDate),
                              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                            ),
                          ),
                          const Icon(Icons.calendar_month_rounded, size: 18, color: Colors.grey),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),

                  // 2. Plan Start Date
                  const Text('Current Subscription Plan Start', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  InkWell(
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: ctx,
                        initialDate: selectedPlanStartDate ?? selectedAdmissionDate,
                        firstDate: DateTime(2015),
                        lastDate: DateTime(2035),
                        helpText: 'SELECT SUBSCRIPTION START DATE',
                      );
                      if (picked != null) {
                        setDialogState(() {
                          final oldStart = selectedPlanStartDate;
                          selectedPlanStartDate = picked;
                          if (shiftEndDateAutomatically && oldStart != null && selectedPlanEndDate != null) {
                            final diff = picked.difference(oldStart);
                            selectedPlanEndDate = selectedPlanEndDate!.add(diff);
                          }
                        });
                      }
                    },
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        border: Border.all(color: theme.colorScheme.outlineVariant),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.play_circle_outline_rounded, size: 18, color: Colors.blue),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              selectedPlanStartDate != null
                                  ? DateFormat('dd MMMM yyyy').format(selectedPlanStartDate!)
                                  : 'Not specified',
                              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                            ),
                          ),
                          const Icon(Icons.calendar_month_rounded, size: 18, color: Colors.grey),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),

                  // 3. Plan End Date
                  const Text('Current Subscription Plan Expiry', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  InkWell(
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: ctx,
                        initialDate: selectedPlanEndDate ?? (selectedPlanStartDate?.add(const Duration(days: 30)) ?? DateTime.now()),
                        firstDate: DateTime(2015),
                        lastDate: DateTime(2035),
                        helpText: 'SELECT SUBSCRIPTION EXPIRY DATE',
                      );
                      if (picked != null) {
                        setDialogState(() => selectedPlanEndDate = DateTime(picked.year, picked.month, picked.day, 23, 59, 59));
                      }
                    },
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        border: Border.all(color: theme.colorScheme.outlineVariant),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.event_busy_rounded, size: 18, color: Colors.red),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              selectedPlanEndDate != null
                                  ? DateFormat('dd MMMM yyyy').format(selectedPlanEndDate!)
                                  : 'Not specified',
                              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                            ),
                          ),
                          const Icon(Icons.calendar_month_rounded, size: 18, color: Colors.grey),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Proportional Shift Checkbox
                  CheckboxListTile(
                    value: shiftEndDateAutomatically,
                    onChanged: (val) => setDialogState(() => shiftEndDateAutomatically = val ?? true),
                    title: const Text(
                      'Shift Expiry Date with Start Date',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                    subtitle: const Text(
                      'Automatically maintain the exact subscription duration when moving the start date.',
                      style: TextStyle(fontSize: 10.5),
                    ),
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                  const SizedBox(height: 8),

                  // Live Duration Meter & Plan Match Banner
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                    decoration: BoxDecoration(
                      color: varianceDays == 0
                          ? Colors.green.withValues(alpha: 0.1)
                          : (varianceDays < 0
                              ? Colors.amber.withValues(alpha: 0.12)
                              : Colors.blue.withValues(alpha: 0.1)),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: varianceDays == 0
                            ? Colors.green
                            : (varianceDays < 0 ? Colors.amber.shade700 : Colors.blue),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          varianceDays == 0
                              ? Icons.check_circle_rounded
                              : (varianceDays < 0 ? Icons.warning_amber_rounded : Icons.info_outline_rounded),
                          size: 18,
                          color: varianceDays == 0
                              ? Colors.green
                              : (varianceDays < 0 ? Colors.amber.shade800 : Colors.blue),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Selected Duration: $durationSummary',
                                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                              ),
                              Text(
                                varianceDays == 0
                                    ? 'Matches enrolled ${enrolledPlan?.name ?? "Plan"} ($standardDurationDays Days) ✓'
                                    : (varianceDays < 0
                                        ? 'Shorter by ${-varianceDays} days vs ${enrolledPlan?.name ?? "enrolled plan"} ($standardDurationDays d)'
                                        : 'Extended by +$varianceDays bonus/grace days vs ${enrolledPlan?.name ?? "enrolled plan"}'),
                                style: TextStyle(
                                  fontSize: 10.5,
                                  color: varianceDays == 0
                                      ? Colors.green.shade800
                                      : (varianceDays < 0 ? Colors.amber.shade900 : Colors.blue.shade800),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Quick Alignment Preset Chips
                  const Text('Quick Alignment Presets:', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      ActionChip(
                        avatar: const Icon(Icons.auto_fix_high_rounded, size: 14),
                        label: Text(
                          'Fit Plan (${standardDurationDays}d)',
                          style: const TextStyle(fontSize: 11),
                        ),
                        onPressed: () {
                          setDialogState(() {
                            if (enrolledPlan != null && enrolledPlan.durationUnit == DurationUnit.months) {
                              selectedPlanEndDate = DateTime(curStart.year, curStart.month + enrolledPlan.duration, curStart.day, 23, 59, 59);
                            } else {
                              selectedPlanEndDate = curStart.add(Duration(days: standardDurationDays - 1));
                            }
                          });
                        },
                      ),
                      ActionChip(
                        avatar: const Icon(Icons.calendar_today_rounded, size: 14),
                        label: Text(
                          'Month End (${DateFormat('dd MMM').format(DateTime(curStart.year, curStart.month + 1, 0))})',
                          style: const TextStyle(fontSize: 11),
                        ),
                        onPressed: () {
                          setDialogState(() {
                            selectedPlanEndDate = DateTime(curStart.year, curStart.month + 1, 0, 23, 59, 59);
                          });
                        },
                      ),
                      ActionChip(
                        avatar: const Icon(Icons.add_rounded, size: 14),
                        label: const Text('+7d Grace', style: TextStyle(fontSize: 11)),
                        onPressed: () {
                          setDialogState(() {
                            selectedPlanEndDate = (selectedPlanEndDate ?? curEnd).add(const Duration(days: 7));
                          });
                        },
                      ),
                      ActionChip(
                        avatar: const Icon(Icons.add_rounded, size: 14),
                        label: const Text('+15d Grace', style: TextStyle(fontSize: 11)),
                        onPressed: () {
                          setDialogState(() {
                            selectedPlanEndDate = (selectedPlanEndDate ?? curEnd).add(const Duration(days: 15));
                          });
                        },
                      ),
                    ],
                  ),

                  // Smart Pro-Rata Fee & Dues Impact Selector
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: theme.colorScheme.outlineVariant),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.calculate_rounded, size: 18, color: Color(0xFF0284C7)),
                            const SizedBox(width: 8),
                            const Expanded(
                              child: Text(
                                'Fee & Proration Calculation',
                                style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
                              decoration: BoxDecoration(
                                color: const Color(0xFF0284C7).withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                '₹${dailyRate.toStringAsFixed(1)}/day',
                                style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF0284C7)),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Standard Plan Rate: ₹${planPrice.toInt()} ($standardDurationDays Days)\n'
                          'Adjusted Period Fee: $selectedDurationDays Days × ₹${dailyRate.toStringAsFixed(1)} = ₹${proRataFee.toInt()}'
                          '${varianceDays != 0 ? " (${varianceDays > 0 ? "Surcharge +₹" : "Reduction -₹"}${(varianceDays.abs() * dailyRate).round()})" : ""}',
                          style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurfaceVariant, height: 1.35),
                        ),
                        if (paidAmount > 0) ...[
                          const SizedBox(height: 4),
                          Text(
                            'Already Paid: ₹${paidAmount.toInt()}',
                            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF059669)),
                          ),
                        ],
                        if (recalculateDueProRata && excessCredit > 0) ...[
                          const SizedBox(height: 2),
                          Text(
                            'Remaining Credit from Paid Fee: ₹${excessCredit.toInt()} (₹0 due)',
                            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF0D9488)),
                          ),
                        ] else if (recalculatedDue > 0 || currentPendingDue > 0) ...[
                          const SizedBox(height: 2),
                          Text(
                            'Remaining Due: ₹${(recalculateDueProRata ? recalculatedDue : currentPendingDue).toInt()}',
                            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.deepOrange),
                          ),
                        ],
                        const Divider(height: 16),
                        // ignore: deprecated_member_use
                        RadioListTile<bool>(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          value: true,
                          // ignore: deprecated_member_use
                          groupValue: recalculateDueProRata,
                          title: Text(
                            'Recalculate Fee Pro-Rata (₹${proRataFee.toInt()})',
                            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                          ),
                          subtitle: Text(
                            excessCredit > 0
                                ? 'Sets cycle fee to ₹${proRataFee.toInt()}. ₹0 pending due — ₹${excessCredit.toInt()} remaining credit from ₹${paidAmount.toInt()} paid.'
                                : (paidAmount > 0
                                    ? 'Sets cycle fee to ₹${proRataFee.toInt()}. Remaining due after ₹${paidAmount.toInt()} paid: ₹${recalculatedDue.toInt()}.'
                                    : 'Updates total fee to ₹${proRataFee.toInt()} and records ₹${proRataFee.toInt()} pending dues for this cycle.'),
                            style: const TextStyle(fontSize: 10.5),
                          ),
                          // ignore: deprecated_member_use
                          onChanged: (val) => setDialogState(() => recalculateDueProRata = val ?? true),
                        ),
                        // ignore: deprecated_member_use
                        RadioListTile<bool>(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          value: false,
                          // ignore: deprecated_member_use
                          groupValue: recalculateDueProRata,
                          title: Text(
                            currentPendingDue > 0
                                ? 'Keep Existing Due (₹${currentPendingDue.toInt()})'
                                : 'Keep Standard Plan Fee (₹${planPrice.toInt()})',
                            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                          ),
                          subtitle: const Text(
                            'Retains standard catalog pricing. Recommended for administrative date alignment, grace days & holidays.',
                            style: TextStyle(fontSize: 10.5),
                          ),
                          // ignore: deprecated_member_use
                          onChanged: (val) => setDialogState(() => recalculateDueProRata = val ?? false),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: isSaving ? null : () => Navigator.pop(dialogCtx),
                child: const Text('Cancel'),
              ),
              OutlinedButton.icon(
                onPressed: isSaving
                    ? null
                    : () async {
                        final libraryId = ref.read(currentLibraryIdProvider);
                        if (libraryId == null || libraryId.isEmpty) return;

                        setDialogState(() => isSaving = true);

                        try {
                          final effectiveNewDue = recalculateDueProRata
                              ? recalculatedDue
                              : currentPendingDue;
                          final effectiveNewTotalFee = recalculateDueProRata ? proRataFee : planPrice;

                          final startDt = selectedPlanStartDate;
                          final endDt = selectedPlanEndDate;
                          final updates = <String, dynamic>{
                            'admissionDate': Timestamp.fromDate(selectedAdmissionDate),
                            if (startDt != null)
                              'planStartDate': Timestamp.fromDate(startDt),
                            if (endDt != null)
                              'planEndDate': Timestamp.fromDate(endDt),
                            if (recalculateDueProRata) ...{
                              'pendingDueBalance': effectiveNewDue,
                              'totalFee': effectiveNewTotalFee,
                            },
                            'updatedAt': FieldValue.serverTimestamp(),
                          };

                          await FirebaseFirestore.instance
                              .collection('libraries')
                              .doc(libraryId)
                              .collection('students')
                              .doc(s.id)
                              .update(updates);

                          // Synchronize latest active receipt(s) with adjusted validity dates
                          try {
                            final receiptsQuery = await FirebaseFirestore.instance
                                .collection('libraries')
                                .doc(libraryId)
                                .collection('receipts')
                                .where('studentId', isEqualTo: s.id)
                                .get();

                            for (final rDoc in receiptsQuery.docs) {
                              final rData = rDoc.data();
                              if (rData['deletedAt'] == null &&
                                  rData['isDeleted'] != true &&
                                  (rData['status'] == 'active' || rData['status'] == 'paid')) {
                                await rDoc.reference.update({
                                  if (selectedPlanStartDate != null)
                                    'validFrom': Timestamp.fromDate(selectedPlanStartDate!),
                                  if (selectedPlanEndDate != null)
                                    'validTo': Timestamp.fromDate(selectedPlanEndDate!),
                                  'updatedAt': FieldValue.serverTimestamp(),
                                });
                              }
                            }
                          } catch (recSyncErr) {
                            debugPrint('Failed to sync adjusted dates to receipts: $recSyncErr');
                          }

                          if (selectedPlanEndDate != null) {
                            try {
                              final coveredEndDay = DateTime(
                                selectedPlanEndDate!.year,
                                selectedPlanEndDate!.month,
                                selectedPlanEndDate!.day,
                              );
                              final pendingReqs = await FirebaseFirestore.instance
                                  .collection('libraries')
                                  .doc(libraryId)
                                  .collection('requests')
                                  .where('studentId', isEqualTo: s.id)
                                  .where('type', isEqualTo: 'renewal')
                                  .get();
                              for (final doc in pendingReqs.docs) {
                                final d = doc.data();
                                final st = (d['status'] ?? '').toString().toLowerCase();
                                if (st == 'pending' || st == 'desk_payment_pending' || st == 'payment_pending') {
                                  final reqEnd = StudentModel.parseDateStatic(d['cycleEndDate']);
                                  final reqEndDay = reqEnd != null ? DateTime(reqEnd.year, reqEnd.month, reqEnd.day) : null;
                                  if (reqEndDay == null || !coveredEndDay.isBefore(reqEndDay)) {
                                    await doc.reference.update({
                                      'status': 'approved',
                                      'fulfilledVia': 'adjust_dates',
                                      'resolvedAt': FieldValue.serverTimestamp(),
                                    });
                                  }
                                }
                              }
                            } catch (_) {}
                          }

                          AuditLogger().log(
                            action: AuditAction.updated,
                            entityType: AuditEntity.student,
                            libraryId: libraryId,
                            entityId: s.id,
                            entityName: s.name,
                            details: {
                              'action': 'adjust_admission_and_cycle_dates',
                              'admissionDate': DateFormat('yyyy-MM-dd').format(selectedAdmissionDate),
                              'planStartDate': selectedPlanStartDate != null ? DateFormat('yyyy-MM-dd').format(selectedPlanStartDate!) : null,
                              'planEndDate': selectedPlanEndDate != null ? DateFormat('yyyy-MM-dd').format(selectedPlanEndDate!) : null,
                              if (recalculateDueProRata) 'recalculatedDue': effectiveNewDue,
                            },
                          ).ignore();

                          ref.invalidate(studentsStreamProvider);
                          _loadStudent();

                          if (ctx.mounted) {
                            Navigator.pop(dialogCtx);
                            ScaffoldMessenger.of(ctx).showSnackBar(
                              const SnackBar(
                                content: Text('Admission and cycle dates updated successfully! ✅'),
                                backgroundColor: Colors.green,
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          }
                        } catch (e) {
                          if (ctx.mounted) {
                            setDialogState(() => isSaving = false);
                            AppErrorFormatter.showErrorSnackBar(ctx, e, actionContext: 'student');
                          }
                        }
                      },
                icon: isSaving
                    ? const SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.blue))
                    : const Icon(Icons.save_rounded, size: 16),
                label: const Text('Save Dates Only'),
              ),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: (recalculateDueProRata && excessCredit > 0)
                      ? const Color(0xFF0D9488)
                      : const Color(0xFF059669),
                  foregroundColor: Colors.white,
                ),
                onPressed: isSaving
                    ? null
                    : () async {
                        final libraryId = ref.read(currentLibraryIdProvider);
                        if (libraryId == null || libraryId.isEmpty) return;

                        setDialogState(() => isSaving = true);

                        try {
                          final double actionDue = recalculateDueProRata
                              ? recalculatedDue
                              : currentPendingDue;
                          final bool shouldCreditWallet = recalculateDueProRata && excessCredit > 0 && actionDue == 0;
                          final effectiveNewTotalFee = recalculateDueProRata ? proRataFee : planPrice;

                          final stuRef = FirebaseFirestore.instance
                              .collection('libraries')
                              .doc(libraryId)
                              .collection('students')
                              .doc(s.id);
                          final stuSnap = await stuRef.get();
                          final stuData = stuSnap.data() ?? {};
                          final double currentWallet = (stuData['walletBalance'] as num?)?.toDouble() ?? (s.walletBalance ?? 0.0);
                          final double alreadyCreditedForCycle = (stuData['lastCycleRefundCredited'] as num?)?.toDouble() ?? 0.0;
                          final double targetExcess = shouldCreditWallet ? excessCredit : 0.0;
                          final double refundDelta = WalletLedgerService.computeIncrementalCycleRefundDelta(
                            targetExcessCredit: targetExcess,
                            alreadyCreditedForCycle: alreadyCreditedForCycle,
                          );
                          final double nextWallet = (currentWallet + refundDelta).clamp(0.0, double.infinity);

                          final startDt = selectedPlanStartDate;
                          final endDt = selectedPlanEndDate;
                          final updates = <String, dynamic>{
                            'admissionDate': Timestamp.fromDate(selectedAdmissionDate),
                            if (startDt != null)
                              'planStartDate': Timestamp.fromDate(startDt),
                            if (endDt != null)
                              'planEndDate': Timestamp.fromDate(endDt),
                            'pendingDueBalance': actionDue,
                            'totalFee': effectiveNewTotalFee,
                            'lastCycleRefundCredited': targetExcess,
                            if (refundDelta != 0)
                              'walletBalance': nextWallet > 0 ? nextWallet : FieldValue.delete(),
                            'updatedAt': FieldValue.serverTimestamp(),
                          };

                          await stuRef.update(updates);

                          if (refundDelta != 0) {
                            await WalletLedgerService.recordTransaction(
                              libraryId: libraryId,
                              studentId: s.id,
                              type: refundDelta > 0
                                  ? WalletTxType.dateAdjustmentRefund
                                  : WalletTxType.reversal,
                              amountDelta: refundDelta,
                              balanceAfter: nextWallet,
                              title: refundDelta > 0
                                  ? 'Date Adjustment Refund'
                                  : 'Date Adjustment Reversal',
                              reason:
                                  'Cycle adjusted ($selectedDurationDays days • ${selectedPlanStartDate != null ? DateFormat('dd MMM').format(selectedPlanStartDate!) : ''}–${selectedPlanEndDate != null ? DateFormat('dd MMM').format(selectedPlanEndDate!) : ''})',
                              sourceId: 'cycle_${s.id}',
                            );
                          }

                          AuditLogger().log(
                            action: AuditAction.updated,
                            entityType: AuditEntity.student,
                            libraryId: libraryId,
                            entityId: s.id,
                            entityName: s.name,
                            summary:
                                'Adjusted dates for ${s.name} ($selectedDurationDays days)${refundDelta != 0 ? " • Wallet ${refundDelta > 0 ? "+" : "-"}₹${refundDelta.abs().toStringAsFixed(0)}" : ""}',
                            details: {
                              'action': 'adjust_admission_and_cycle_dates_confirm',
                              'studentName': s.name,
                              'selectedDurationDays': selectedDurationDays,
                              'recalculatedDue': actionDue,
                              if (refundDelta != 0) 'walletDelta': refundDelta,
                            },
                          ).ignore();

                          // Synchronize latest active receipt(s) with adjusted validity dates
                          try {
                            final receiptsQuery = await FirebaseFirestore.instance
                                .collection('libraries')
                                .doc(libraryId)
                                .collection('receipts')
                                .where('studentId', isEqualTo: s.id)
                                .get();

                            for (final rDoc in receiptsQuery.docs) {
                              final rData = rDoc.data();
                              if (rData['deletedAt'] == null &&
                                  rData['isDeleted'] != true &&
                                  (rData['status'] == 'active' || rData['status'] == 'paid')) {
                                await rDoc.reference.update({
                                  if (selectedPlanStartDate != null)
                                    'validFrom': Timestamp.fromDate(selectedPlanStartDate!),
                                  if (selectedPlanEndDate != null)
                                    'validTo': Timestamp.fromDate(selectedPlanEndDate!),
                                  'updatedAt': FieldValue.serverTimestamp(),
                                });
                              }
                            }
                          } catch (_) {}

                          ref.invalidate(studentsStreamProvider);
                          _loadStudent();

                          if (ctx.mounted && mounted) {
                            Navigator.pop(dialogCtx);
                            if (refundDelta > 0) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Dates saved & +₹${refundDelta.toInt()} credited to Wallet Balance!'),
                                  backgroundColor: const Color(0xFF0D9488),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                            } else if (refundDelta < 0) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Dates saved & ₹${refundDelta.abs().toInt()} reversed from Wallet Balance.'),
                                  backgroundColor: Colors.orange.shade700,
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                            } else if (shouldCreditWallet && refundDelta == 0) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Dates saved! Cycle refund was already credited previously (no duplicate credit).'),
                                  backgroundColor: Color(0xFF0284C7),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                            } else if (actionDue > 0) {
                              final updatedStudent = s.copyWith(
                                admissionDate: selectedAdmissionDate,
                                planStartDate: selectedPlanStartDate,
                                planEndDate: selectedPlanEndDate,
                                pendingDueBalance: actionDue,
                              );
                              _openRecordPaymentFlow(
                                context,
                                updatedStudent,
                                initialStartDate: selectedPlanStartDate,
                                initialEndDate: selectedPlanEndDate,
                                overridePlanPrice: effectiveNewTotalFee,
                                overrideDue: actionDue,
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Dates saved — ₹0 pending due.'),
                                  backgroundColor: Color(0xFF059669),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                            }
                          }
                        } catch (e) {
                          if (ctx.mounted) {
                            setDialogState(() => isSaving = false);
                            AppErrorFormatter.showErrorSnackBar(ctx, e, actionContext: 'student');
                          }
                        }
                      },
                icon: Icon(
                  (recalculateDueProRata && excessCredit > 0)
                      ? Icons.account_balance_wallet_rounded
                      : Icons.payments_rounded,
                  size: 16,
                ),
                label: Text(
                  (recalculateDueProRata && excessCredit > 0)
                      ? 'Save & Credit ₹${excessCredit.toInt()}'
                      : ((recalculateDueProRata ? recalculatedDue : currentPendingDue) > 0
                          ? 'Save & Collect Fee (₹${(recalculateDueProRata ? recalculatedDue : currentPendingDue).toInt()})'
                          : 'Save & Confirm (₹0 Due)'),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

}
