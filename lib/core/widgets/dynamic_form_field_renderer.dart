import 'dart:convert';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:study_library/services/document_picker_service.dart';
import 'package:study_library/services/form_config_service.dart';

/// Shared dynamic form input renderer supporting all schema field types
/// (Text, LongText, Number, Phone, Email, Dropdown, MultiSelect, Date, Toggle)
/// with consistent validation, regex patterns, hints, and read-only lock support.
class DynamicFormFieldRenderer extends StatelessWidget {
  final Map<String, dynamic> field;
  final TextEditingController controller;
  final bool forceReadOnly;
  final VoidCallback? onChanged;
  final double bottomPadding;

  const DynamicFormFieldRenderer({
    super.key,
    required this.field,
    required this.controller,
    this.forceReadOnly = false,
    this.onChanged,
    this.bottomPadding = 14.0,
  });

  static List<String> _parseOptions(Map<String, dynamic> f) {
    final raw = f['options'];
    if (raw is! List) return const [];
    return raw.map((e) => e?.toString().trim() ?? '').where((e) => e.isNotEmpty).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final id = (field['id'] ?? '').toString();
    final isMarathi = Localizations.maybeLocaleOf(context)?.languageCode == 'mr';
    final mrLabel = (field['labelMr'] ?? '').toString().trim();
    final label = (isMarathi && mrLabel.isNotEmpty)
        ? mrLabel
        : (field['label'] ?? id).toString().trim();
    final fType = (field['type'] ?? 'Text').toString();
    final isRequired = field['required'] == true;
    final hintText = field['hintText']?.toString().trim();
    final helperText = field['helperText']?.toString().trim();
    final isLocked = forceReadOnly;
    final effectiveLabel = '$label${isRequired ? ' *' : ''}${isLocked ? ' (Locked)' : ''}';
    final options = _parseOptions(field);

    Widget inputWidget;

    if (fType == 'SectionHeader') {
      return Padding(
        padding: EdgeInsets.only(top: 6, bottom: bottomPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Divider(height: 16),
            Text(
              label,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
              ),
            ),
            if (helperText != null && helperText.isNotEmpty) ...[
              const SizedBox(height: 2),
              Text(
                helperText,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  fontSize: 11.5,
                ),
              ),
            ],
          ],
        ),
      );
    } else if (fType == 'Toggle') {
      final isChecked = controller.text.trim().toLowerCase() == 'yes' ||
          controller.text.trim().toLowerCase() == 'true';
      inputWidget = FormField<String>(
        initialValue: controller.text,
        validator: isRequired
            ? (v) {
                final cur = controller.text.trim().toLowerCase();
                if (cur != 'yes' && cur != 'true') {
                  return '$label must be enabled / accepted';
                }
                return null;
              }
            : null,
        builder: (formState) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: formState.hasError
                        ? theme.colorScheme.error
                        : theme.colorScheme.outline.withValues(alpha: 0.6),
                  ),
                  color: isLocked
                      ? theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.4)
                      : null,
                ),
                child: SwitchListTile(
                  title: Text(
                    effectiveLabel,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                  ),
                  subtitle: (hintText != null && hintText.isNotEmpty)
                      ? Text(hintText, style: const TextStyle(fontSize: 12))
                      : null,
                  value: isChecked,
                  onChanged: isLocked
                      ? null
                      : (val) {
                          controller.text = val ? 'Yes' : 'No';
                          formState.didChange(controller.text);
                          onChanged?.call();
                        },
                ),
              ),
              if (formState.hasError)
                Padding(
                  padding: const EdgeInsets.only(left: 12, top: 6),
                  child: Text(
                    formState.errorText!,
                    style: TextStyle(color: theme.colorScheme.error, fontSize: 12),
                  ),
                ),
            ],
          );
        },
      );
    } else if (fType == 'MultiSelect' && options.isNotEmpty) {
      final selectedSet = controller.text
          .split(',')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty && options.contains(e))
          .toSet();
      inputWidget = FormField<String>(
        initialValue: controller.text,
        validator: (_) => FormConfigService.validateFieldValue(controller.text, field),
        builder: (formState) {
          return InputDecorator(
            decoration: InputDecoration(
              labelText: effectiveLabel,
              hintText: hintText,
              errorText: formState.errorText,
              border: const OutlineInputBorder(),
              prefixIcon: const Icon(Icons.checklist_rounded, size: 20),
            ),
            child: Wrap(
              spacing: 8,
              runSpacing: 6,
              children: options.map((opt) {
                final isSelected = selectedSet.contains(opt);
                return FilterChip(
                  label: Text(opt, style: const TextStyle(fontSize: 12.5)),
                  selected: isSelected,
                  onSelected: isLocked
                      ? null
                      : (sel) {
                          if (sel) {
                            selectedSet.add(opt);
                          } else {
                            selectedSet.remove(opt);
                          }
                          controller.text = options.where(selectedSet.contains).join(', ');
                          formState.didChange(controller.text);
                          onChanged?.call();
                        },
                );
              }).toList(),
            ),
          );
        },
      );
    } else if (fType == 'Dropdown' && options.isNotEmpty) {
      final currentVal = controller.text.trim();
      final matchedVal = options.contains(currentVal) ? currentVal : null;
      inputWidget = DropdownButtonFormField<String>(
        isExpanded: true,
        initialValue: matchedVal,
        items: options.map((opt) => DropdownMenuItem(value: opt, child: Text(opt))).toList(),
        onChanged: isLocked
            ? null
            : (val) {
                controller.text = val ?? '';
                onChanged?.call();
              },
        decoration: InputDecoration(
          labelText: effectiveLabel,
          hintText: hintText,
          border: const OutlineInputBorder(),
          prefixIcon: const Icon(Icons.arrow_drop_down_circle_outlined, size: 20),
        ),
        validator: isRequired
            ? (val) => (val == null || val.trim().isEmpty) ? '$label is required' : null
            : null,
      );
    } else if (fType == 'Date') {
      inputWidget = InkWell(
        onTap: isLocked
            ? null
            : () async {
                DateTime? initialDate;
                try {
                  if (controller.text.trim().isNotEmpty) {
                    initialDate = DateFormat('dd/MM/yyyy').parse(controller.text.trim());
                  }
                } catch (_) {}
                final picked = await showDatePicker(
                  context: context,
                  initialDate: initialDate ?? DateTime.now(),
                  firstDate: DateTime(1940),
                  lastDate: DateTime.now().add(const Duration(days: 365 * 10)),
                  helpText: label,
                );
                if (picked != null) {
                  controller.text = DateFormat('dd/MM/yyyy').format(picked);
                  onChanged?.call();
                }
              },
        child: AbsorbPointer(
          child: TextFormField(
            controller: controller,
            readOnly: true,
            decoration: InputDecoration(
              labelText: effectiveLabel,
              hintText: (hintText != null && hintText.isNotEmpty) ? hintText : 'DD/MM/YYYY',
              border: const OutlineInputBorder(),
              prefixIcon: const Icon(Icons.calendar_today_rounded, size: 20),
              suffixIcon: const Icon(Icons.arrow_drop_down),
            ),
            validator: (_) => FormConfigService.validateFieldValue(controller.text, field),
          ),
        ),
      );
    } else if (fType == 'Number' || fType == 'Phone') {
      final isPhone = fType == 'Phone';
      inputWidget = TextFormField(
        controller: controller,
        readOnly: isLocked,
        keyboardType: isPhone ? TextInputType.phone : TextInputType.number,
        inputFormatters: isPhone
            ? [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(10)]
            : [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(
          labelText: effectiveLabel,
          hintText: hintText,
          border: const OutlineInputBorder(),
          prefixIcon: Icon(
            isPhone ? Icons.phone_outlined : Icons.numbers_rounded,
            size: 20,
          ),
        ),
        onChanged: (_) => onChanged?.call(),
        validator: (val) => FormConfigService.validateFieldValue(val, field),
      );
    } else if (fType == 'Radio' && options.isNotEmpty) {
      final currentVal = controller.text.trim();
      inputWidget = FormField<String>(
        initialValue: controller.text,
        validator: (_) => FormConfigService.validateFieldValue(controller.text, field),
        builder: (formState) {
          return InputDecorator(
            decoration: InputDecoration(
              labelText: effectiveLabel,
              hintText: hintText,
              helperText: helperText,
              errorText: formState.errorText,
              border: const OutlineInputBorder(),
              prefixIcon: const Icon(Icons.radio_button_checked_rounded, size: 20),
            ),
            child: Wrap(
              spacing: 8,
              runSpacing: 6,
              children: options.map((opt) {
                final isSelected = currentVal == opt;
                return ChoiceChip(
                  label: Text(opt, style: const TextStyle(fontSize: 12.5)),
                  selected: isSelected,
                  onSelected: isLocked
                      ? null
                      : (sel) {
                          controller.text = sel ? opt : '';
                          formState.didChange(controller.text);
                          onChanged?.call();
                        },
                );
              }).toList(),
            ),
          );
        },
      );
    } else if (fType == 'Time') {
      inputWidget = InkWell(
        onTap: isLocked
            ? null
            : () async {
                final picked = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                  helpText: label,
                );
                if (picked != null && context.mounted) {
                  controller.text = picked.format(context);
                  onChanged?.call();
                }
              },
        child: AbsorbPointer(
          child: TextFormField(
            controller: controller,
            readOnly: true,
            decoration: InputDecoration(
              labelText: effectiveLabel,
              hintText: (hintText != null && hintText.isNotEmpty) ? hintText : 'Select time',
              helperText: helperText,
              border: const OutlineInputBorder(),
              prefixIcon: const Icon(Icons.access_time_rounded, size: 20),
              suffixIcon: const Icon(Icons.arrow_drop_down),
            ),
            validator: (_) => FormConfigService.validateFieldValue(controller.text, field),
          ),
        ),
      );
    } else if (fType == 'FileUpload') {
      inputWidget = FormField<String>(
        initialValue: controller.text,
        validator: (_) => FormConfigService.validateFieldValue(controller.text, field),
        builder: (formState) {
          final hasFile = controller.text.trim().isNotEmpty;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: formState.hasError
                        ? theme.colorScheme.error
                        : theme.colorScheme.outline.withValues(alpha: 0.7),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      hasFile ? Icons.attach_file_rounded : Icons.cloud_upload_outlined,
                      size: 20,
                      color: hasFile ? Colors.green.shade700 : theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            effectiveLabel,
                            style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w500),
                          ),
                          Text(
                            hasFile ? 'Attachment ready ✓' : (hintText ?? 'Tap to upload image or PDF'),
                            style: TextStyle(
                              fontSize: 11.5,
                              color: hasFile ? Colors.green.shade700 : theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (!isLocked) ...[
                      if (hasFile)
                        IconButton(
                          icon: const Icon(Icons.close_rounded, size: 18),
                          tooltip: 'Clear file',
                          onPressed: () {
                            controller.clear();
                            formState.didChange('');
                            onChanged?.call();
                          },
                        ),
                      TextButton(
                        onPressed: () async {
                          final picked = await DocumentPickerService.pickDocument(context: context);
                          if (picked != null) {
                            controller.text = picked.dataUrl;
                            formState.didChange(picked.dataUrl);
                            onChanged?.call();
                          }
                        },
                        child: Text(hasFile ? 'Replace' : 'Upload'),
                      ),
                    ],
                  ],
                ),
              ),
              if (formState.hasError)
                Padding(
                  padding: const EdgeInsets.only(left: 12, top: 6),
                  child: Text(formState.errorText!, style: TextStyle(color: theme.colorScheme.error, fontSize: 12)),
                ),
            ],
          );
        },
      );
    } else if (fType == 'Signature') {
      inputWidget = FormField<String>(
        initialValue: controller.text,
        validator: (_) => FormConfigService.validateFieldValue(controller.text, field),
        builder: (formState) {
          final hasSig = controller.text.trim().startsWith('data:image');
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: formState.hasError
                        ? theme.colorScheme.error
                        : theme.colorScheme.outline.withValues(alpha: 0.7),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.draw_rounded,
                      size: 20,
                      color: hasSig ? Colors.green.shade700 : theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            effectiveLabel,
                            style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w500),
                          ),
                          Text(
                            hasSig ? 'Digital signature captured ✓' : (hintText ?? 'Tap Sign to draw signature'),
                            style: TextStyle(
                              fontSize: 11.5,
                              color: hasSig ? Colors.green.shade700 : theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (!isLocked)
                      FilledButton.tonal(
                        onPressed: () async {
                          final sigDataUrl = await _showSignaturePadDialog(context, label);
                          if (sigDataUrl != null) {
                            controller.text = sigDataUrl;
                            formState.didChange(sigDataUrl);
                            onChanged?.call();
                          }
                        },
                        child: Text(hasSig ? 'Re-sign' : 'Sign'),
                      ),
                  ],
                ),
              ),
              if (formState.hasError)
                Padding(
                  padding: const EdgeInsets.only(left: 12, top: 6),
                  child: Text(formState.errorText!, style: TextStyle(color: theme.colorScheme.error, fontSize: 12)),
                ),
            ],
          );
        },
      );
    } else if (fType == 'Email' || fType == 'URL') {
      final isUrl = fType == 'URL';
      inputWidget = TextFormField(
        controller: controller,
        readOnly: isLocked,
        keyboardType: isUrl ? TextInputType.url : TextInputType.emailAddress,
        decoration: InputDecoration(
          labelText: effectiveLabel,
          hintText: hintText,
          helperText: helperText,
          border: const OutlineInputBorder(),
          prefixIcon: Icon(isUrl ? Icons.link_rounded : Icons.email_outlined, size: 20),
        ),
        onChanged: (_) => onChanged?.call(),
        validator: (val) => FormConfigService.validateFieldValue(val, field),
      );
    } else {
      final isLong = fType == 'LongText';
      inputWidget = TextFormField(
        controller: controller,
        readOnly: isLocked,
        maxLines: isLong ? 3 : 1,
        decoration: InputDecoration(
          labelText: effectiveLabel,
          hintText: hintText,
          border: const OutlineInputBorder(),
          prefixIcon: Icon(
            isLong ? Icons.notes_rounded : Icons.edit_note_rounded,
            size: 20,
          ),
        ),
        onChanged: (_) => onChanged?.call(),
        validator: (val) => FormConfigService.validateFieldValue(val, field),
      );
    }

    return Padding(
      padding: EdgeInsets.only(bottom: bottomPadding),
      child: inputWidget,
    );
  }
}

/// Ensures controllers exist in [controllerMap] for all non-builtin custom fields in [fields].
void syncCustomFieldControllers(
  List<Map<String, dynamic>> fields,
  Map<String, TextEditingController> controllerMap, {
  Map<String, dynamic>? initialValues,
}) {
  for (final f in fields) {
    final id = (f['id'] ?? '').toString().trim();
    final isBuiltin = f['builtin'] as bool? ?? false;
    if (!isBuiltin && id.isNotEmpty && !controllerMap.containsKey(id)) {
      final rawInit = initialValues?[id]?.toString() ?? '';
      final defVal = (f['defaultValue'] ?? '').toString().trim();
      final initText = rawInit.isNotEmpty ? rawInit : defVal;
      controllerMap[id] = TextEditingController(text: initText);
    }
  }
}

/// Renders visible non-builtin custom fields belonging to [category].
class DynamicCategoryCustomFieldsSection extends StatelessWidget {
  final List<Map<String, dynamic>> fields;
  final String category;
  final Map<String, TextEditingController> controllers;
  final bool profileOnly;
  final bool enforceStudentReadOnly;
  final VoidCallback? onChanged;
  final Widget? header;

  const DynamicCategoryCustomFieldsSection({
    super.key,
    required this.fields,
    required this.category,
    required this.controllers,
    this.profileOnly = false,
    this.enforceStudentReadOnly = false,
    this.onChanged,
    this.header,
  });

  @override
  Widget build(BuildContext context) {
    final categoryFields = FormConfigService.getCustomFieldsForCategory(
      fields,
      category,
      profileOnly: profileOnly,
    );
    if (categoryFields.isEmpty) return const SizedBox.shrink();

    final currentValues = <String, String>{
      for (final entry in controllers.entries) entry.key: entry.value.text,
    };

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ?header,
        for (final f in categoryFields)
          if (FormConfigService.isConditionMet(f, currentValues))
            Builder(
              builder: (_) {
                final fid = (f['id'] ?? '').toString();
                if (fid.isEmpty) return const SizedBox.shrink();
                final ctrl = controllers[fid] ??= TextEditingController(
                  text: (f['defaultValue'] ?? '').toString(),
                );
                return DynamicFormFieldRenderer(
                  field: f,
                  controller: ctrl,
                  forceReadOnly: enforceStudentReadOnly && (f['readOnlyForStudent'] == true),
                  onChanged: onChanged,
                );
              },
            ),
      ],
    );
  }
}

Future<String?> _showSignaturePadDialog(BuildContext context, String title) async {
  final strokes = <List<Offset>>[];
  List<Offset> currentStroke = [];

  return showDialog<String>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setDlgState) => AlertDialog(
        title: Text('Sign: $title', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 300,
              height: 160,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey.shade400),
              ),
              child: GestureDetector(
                onPanStart: (d) {
                  setDlgState(() {
                    currentStroke = [d.localPosition];
                    strokes.add(currentStroke);
                  });
                },
                onPanUpdate: (d) {
                  setDlgState(() {
                    currentStroke.add(d.localPosition);
                  });
                },
                child: CustomPaint(
                  painter: _SignaturePainter(strokes),
                  size: const Size(300, 160),
                ),
              ),
            ),
            const SizedBox(height: 8),
            TextButton.icon(
              onPressed: () => setDlgState(() => strokes.clear()),
              icon: const Icon(Icons.clear_rounded, size: 16),
              label: const Text('Clear'),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            onPressed: strokes.isEmpty
                ? null
                : () async {
                    final recorder = ui.PictureRecorder();
                    final canvas = Canvas(recorder);
                    canvas.drawRect(const Rect.fromLTWH(0, 0, 300, 160), Paint()..color = Colors.white);
                    _SignaturePainter(strokes).paint(canvas, const Size(300, 160));
                    final img = await recorder.endRecording().toImage(300, 160);
                    final byteData = await img.toByteData(format: ui.ImageByteFormat.png);
                    if (byteData != null && ctx.mounted) {
                      final b64 = base64Encode(byteData.buffer.asUint8List());
                      Navigator.pop(ctx, 'data:image/png;base64,$b64');
                    }
                  },
            child: const Text('Save Signature'),
          ),
        ],
      ),
    ),
  );
}

class _SignaturePainter extends CustomPainter {
  final List<List<Offset>> strokes;
  _SignaturePainter(this.strokes);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black87
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    for (final stroke in strokes) {
      for (int i = 0; i < stroke.length - 1; i++) {
        canvas.drawLine(stroke[i], stroke[i + 1], paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _SignaturePainter oldDelegate) => true;
}
