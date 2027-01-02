import 'package:flutter/material.dart';
import 'package:study_library/l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/core/utils/seat_helper.dart';

/// Zero-auth, 100% isolated Client Demo Sandbox (`/demo`) for live sales demos.
/// Simulates Admin <-> Student bidirectional sync, Safe-Mode WhatsApp previews,
/// a 5-step guided tour, an interactive ROI calculator, and lead capture.
class LiveDemoPreviewScreen extends StatefulWidget {
  const LiveDemoPreviewScreen({super.key});

  @override
  State<LiveDemoPreviewScreen> createState() => _LiveDemoPreviewScreenState();
}

class _LiveDemoPreviewScreenState extends State<LiveDemoPreviewScreen> {
  final TextEditingController _brandCtrl = TextEditingController(text: 'Vidya Abhyasika (Demo)');
  bool _isStudentView = false;
  String _lang = 'mr';
  int _selectedSeat = 14;
  bool _utrApproved = false;
  final Set<int> _occupiedSeats = {1, 2, 3, 5, 6, 8, 10, 12, 15, 18, 20, 22, 25, 28, 30, 33, 35, 38};
  final Set<int> _completedSteps = {};

  // ROI Calculator state
  double _roiSeats = 100;
  double _roiMonthlyFee = 1000;
  double _roiLeakagePct = 8;

  @override
  void dispose() {
    _brandCtrl.dispose();
    super.dispose();
  }

  void _resetSandbox() {
    setState(() {
      _brandCtrl.text = 'Vidya Abhyasika (Demo)';
      _isStudentView = false;
      _lang = 'mr';
      _selectedSeat = 14;
      _utrApproved = false;
      _occupiedSeats
        ..clear()
        ..addAll({1, 2, 3, 5, 6, 8, 10, 12, 15, 18, 20, 22, 25, 28, 30, 33, 35, 38});
      _completedSteps.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Demo Sandbox reset to initial state ✓'), backgroundColor: Color(0xFF0F766E)),
    );
  }

  void _showLeadCaptureDialog() {
    final nameCtrl = TextEditingController();
    final cityCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    final seatsCtrl = TextEditingController(text: _roiSeats.toInt().toString());

    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(AppLocalizations.of(context)?.startLibraryDemoTitle ?? 'Start Your Library in 2 Mins'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Library Name *', border: OutlineInputBorder(), isDense: true),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: cityCtrl,
              decoration: const InputDecoration(labelText: 'City *', border: OutlineInputBorder(), isDense: true),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: seatsCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Total Desks', border: OutlineInputBorder(), isDense: true),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: phoneCtrl,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: 'WhatsApp Number *', border: OutlineInputBorder(), isDense: true),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              final lib = nameCtrl.text.trim();
              final phone = phoneCtrl.text.trim();
              if (lib.isEmpty || phone.length < 10) return;
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Request captured for "$lib"! Our onboarding team will reach out on $phone.'),
                  backgroundColor: Colors.green.shade700,
                ),
              );
            },
            child: const Text('Request Setup'),
          ),
        ],
      ),
    ).then((_) {
      nameCtrl.dispose();
      cityCtrl.dispose();
      phoneCtrl.dispose();
      seatsCtrl.dispose();
    });
  }

  @override
  Widget build(BuildContext context) {
    final brandName = _brandCtrl.text.trim().isEmpty ? 'Demo Study Library' : _brandCtrl.text.trim();
    final inr = NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 0);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (context.canPop()) {
          context.pop();
        } else {
          context.go(Routes.login);
        }
      },
      child: DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_rounded),
            onPressed: () {
              if (context.canPop()) {
                context.pop();
              } else {
                context.go(Routes.login);
              }
            },
          ),
          title: const Text(
            'Interactive Demo',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          actions: [
            IconButton(
              tooltip: 'Reset Demo',
              onPressed: _resetSandbox,
              icon: const Icon(Icons.refresh_rounded),
            ),
            TextButton(
              onPressed: () => context.go(Routes.login),
              child: const Text('Exit'),
            ),
          ],
          bottom: const TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.center,
            labelPadding: EdgeInsets.symmetric(horizontal: 14),
            tabs: [
              Tab(icon: Icon(Icons.grid_view_rounded, size: 18), text: 'Seat Map'),
              Tab(icon: Icon(Icons.badge_outlined, size: 18), text: 'Digital ID'),
              Tab(icon: Icon(Icons.chat_outlined, size: 18), text: 'WhatsApp'),
              Tab(icon: Icon(Icons.calculate_outlined, size: 18), text: 'ROI'),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: _showLeadCaptureDialog,
          icon: const Icon(Icons.rocket_launch_rounded),
          label: const Text('Start Your Library'),
        ),
        body: Column(
          children: [
            // Safe-mode banner + Admin <-> Student Role Switcher
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              color: const Color(0xFF0F766E).withValues(alpha: 0.1),
              child: Wrap(
                spacing: 10,
                runSpacing: 8,
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  const Text(
                    'DEMO SAFE-MODE • Isolated Sandbox (Zero Production Impact)',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF0F766E)),
                  ),
                  SegmentedButton<bool>(
                    segments: const [
                      ButtonSegment(value: false, icon: Icon(Icons.admin_panel_settings_outlined, size: 16), label: Text('Admin')),
                      ButtonSegment(value: true, icon: Icon(Icons.school_outlined, size: 16), label: Text('Student')),
                    ],
                    selected: {_isStudentView},
                    onSelectionChanged: (sel) {
                      setState(() {
                        _isStudentView = sel.first;
                        if (_isStudentView) _completedSteps.add(4);
                      });
                    },
                  ),
                ],
              ),
            ),

            // Brand Name + Guided Tour Progress
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _brandCtrl,
                      onChanged: (_) => setState(() {}),
                      decoration: const InputDecoration(
                        labelText: 'Library Name Preview',
                        prefixIcon: Icon(Icons.storefront_outlined),
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Chip(
                    avatar: const Icon(Icons.checklist_rounded, size: 16),
                    label: Text('Tour ${_completedSteps.length}/5'),
                  ),
                ],
              ),
            ),

            // Live Interactive Content
            Expanded(
              child: TabBarView(
                children: [
                  _buildSeatMapTab(brandName),
                  _buildIdPassTab(brandName),
                  _buildWhatsAppSafeTab(brandName),
                  _buildRoiCalculatorTab(inr),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
    );
  }

  Widget _buildSeatMapTab(String brandName) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
      children: [
        Card(
          color: _utrApproved ? Colors.green.shade50 : Colors.amber.shade50,
          child: ListTile(
            leading: Icon(
              _utrApproved ? Icons.check_circle_rounded : Icons.pending_actions_rounded,
              color: _utrApproved ? Colors.green.shade700 : Colors.amber.shade900,
            ),
            title: Text(
              _utrApproved
                  ? 'Aarav Deshmukh UTR Approved — Student Pass Active!'
                  : '1 Pending UTR Renewal: Aarav Deshmukh (₹1,000)',
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5),
            ),
            subtitle: Text(
              _utrApproved
                  ? 'Switch to "Student" view or Digital ID tab to see instant activation.'
                  : 'Tap Approve to watch the Student ID Pass activate live.',
              style: const TextStyle(fontSize: 12),
            ),
            trailing: _utrApproved
                ? null
                : FilledButton(
                    onPressed: () => setState(() {
                      _utrApproved = true;
                      _completedSteps.add(2);
                    }),
                    child: const Text('Approve'),
                  ),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          _isStudentView
              ? 'Student View: Your Assigned Desk is #$_selectedSeat (${_occupiedSeats.contains(_selectedSeat) ? 'Occupied' : 'Available'})'
              : 'Admin View: Tap any desk to assign/vacate in $brandName (Selected: Desk #$_selectedSeat)',
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
        ),
        const SizedBox(height: 10),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 40,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 5,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 1.1,
          ),
          itemBuilder: (_, idx) {
            final seatNo = idx + 1;
            final isOcc = _occupiedSeats.contains(seatNo);
            final isSelected = _selectedSeat == seatNo;
            return InkWell(
              onTap: () {
                setState(() {
                  _selectedSeat = seatNo;
                  if (!_isStudentView) {
                    if (isOcc) {
                      _occupiedSeats.remove(seatNo);
                    } else {
                      _occupiedSeats.add(seatNo);
                    }
                    _completedSteps.add(1);
                  }
                });
              },
              borderRadius: BorderRadius.circular(10),
              child: Container(
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFF2563EB)
                      : isOcc
                          ? Colors.teal.shade100
                          : Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: isSelected ? const Color(0xFF1D4ED8) : Colors.grey.shade400,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '#$seatNo',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        color: isSelected ? Colors.white : Colors.black87,
                      ),
                    ),
                    Text(
                      isOcc ? 'Occ' : 'Free',
                      style: TextStyle(
                        fontSize: 10,
                        color: isSelected ? Colors.white70 : Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildIdPassTab(String brandName) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(brandName, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
                  const SizedBox(height: 6),
                  Chip(
                    label: Text(_utrApproved ? 'ACTIVE SCHOLAR PASS' : 'RENEWAL PENDING'),
                    backgroundColor: _utrApproved ? Colors.green.shade100 : Colors.amber.shade100,
                  ),
                  const SizedBox(height: 14),
                  const CircleAvatar(radius: 34, child: Icon(Icons.person_rounded, size: 36)),
                  const SizedBox(height: 10),
                  const Text('Aarav Deshmukh', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 17)),
                  Text('${SeatHelper.formatDeskLabel(rawLabel: '$_selectedSeat')} • Aadhaar: XXXX-XXXX-4821', style: const TextStyle(fontSize: 13)),
                  const SizedBox(height: 10),
                  Text(
                    _utrApproved ? 'Valid till: 14 Jan 2027' : 'Approve UTR in Seat Map tab to activate live!',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: _utrApproved ? Colors.green.shade700 : Colors.orange.shade800,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWhatsAppSafeTab(String brandName) {
    final deskLabel = SeatHelper.formatDeskLabel(rawLabel: '$_selectedSeat');
    final msg = _lang == 'mr'
        ? '✅ *शुल्क पावती — $brandName*\n\nसस्नेह नमस्कार *Aarav Deshmukh*,\nआपले ₹1,000 शुल्क जमा झाले आहे.\n💺 *डेस्क क्रमांक:* $deskLabel\n🗓️ *कालावधी:* 14 Dec 2026 ते 14 Jan 2027'
        : _lang == 'hi'
            ? '✅ *शुल्क रसीद — $brandName*\n\nनमस्ते *Aarav Deshmukh*,\nआपका ₹1,000 शुल्क जमा हो गया है।\n💺 *डेस्क क्रमांक:* $deskLabel\n🗓️ *अवधि:* 14 Dec 2026 से 14 Jan 2027'
            : '✅ *Fee Receipt — $brandName*\n\nHello *Aarav Deshmukh*,\nYour payment of ₹1,000 is confirmed.\n💺 *Desk:* $deskLabel\n🗓️ *Validity:* 14 Dec 2026 to 14 Jan 2027';

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ChoiceChip(
              label: const Text('मराठी (Marathi)'),
              selected: _lang == 'mr',
              onSelected: (_) => setState(() {
                _lang = 'mr';
                _completedSteps.add(3);
              }),
            ),
            ChoiceChip(
              label: const Text('हिन्दी (Hindi)'),
              selected: _lang == 'hi',
              onSelected: (_) => setState(() {
                _lang = 'hi';
                _completedSteps.add(3);
              }),
            ),
            ChoiceChip(
              label: const Text('English'),
              selected: _lang == 'en',
              onSelected: (_) => setState(() {
                _lang = 'en';
                _completedSteps.add(3);
              }),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Card(
          color: const Color(0xFFECFDF5),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SelectableText(msg, style: const TextStyle(fontSize: 14, height: 1.5)),
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          'Safe-Mode Preview: In production, 1 tap opens WhatsApp with this verified receipt.',
          style: TextStyle(fontSize: 12, color: Colors.black54),
        ),
      ],
    );
  }

  Widget _buildRoiCalculatorTab(NumberFormat inr) {
    final monthlyRev = _roiSeats * _roiMonthlyFee;
    final leakageSaved = monthlyRev * (_roiLeakagePct / 100);
    final annualSaved = leakageSaved * 12;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 88),
      children: [
        const Text('Library ROI & Leakage Calculator', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
        const SizedBox(height: 12),
        Text('Total Desks: ${_roiSeats.toInt()}'),
        Slider(
          value: _roiSeats,
          min: 20,
          max: 500,
          divisions: 48,
          onChanged: (v) => setState(() {
            _roiSeats = v;
            _completedSteps.add(5);
          }),
        ),
        Text('Avg Monthly Fee: ${inr.format(_roiMonthlyFee)}'),
        Slider(
          value: _roiMonthlyFee,
          min: 500,
          max: 3000,
          divisions: 25,
          onChanged: (v) => setState(() {
            _roiMonthlyFee = v;
            _completedSteps.add(5);
          }),
        ),
        Text('Estimated Uncollected Dues / Leakage: ${_roiLeakagePct.toInt()}%'),
        Slider(
          value: _roiLeakagePct,
          min: 2,
          max: 25,
          divisions: 23,
          onChanged: (v) => setState(() {
            _roiLeakagePct = v;
            _completedSteps.add(5);
          }),
        ),
        const SizedBox(height: 12),
        Card(
          color: Colors.teal.shade50,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Projected Monthly Revenue: ${inr.format(monthlyRev)}', style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                Text(
                  'Monthly Leakage Recovered: ${inr.format(leakageSaved)} / mo',
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: Colors.teal.shade900),
                ),
                const SizedBox(height: 4),
                Text('Annual Impact: ${inr.format(annualSaved)} / year saved!', style: const TextStyle(fontWeight: FontWeight.w700)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
