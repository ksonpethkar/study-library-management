import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:study_library/core/router/app_router.dart';

/// Zero-auth, 100% sandboxed Live Demo Sandbox (`/demo`) for 30-second sales demos.
/// Uses in-memory sample data with zero Firestore writes.
class LiveDemoPreviewScreen extends StatefulWidget {
  const LiveDemoPreviewScreen({super.key});

  @override
  State<LiveDemoPreviewScreen> createState() => _LiveDemoPreviewScreenState();
}

class _LiveDemoPreviewScreenState extends State<LiveDemoPreviewScreen> {
  final TextEditingController _brandCtrl = TextEditingController(text: 'Vidya Abhyasika (Demo)');
  String _lang = 'mr';
  int _selectedSeat = 14;

  @override
  void dispose() {
    _brandCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final brandName = _brandCtrl.text.trim().isEmpty ? 'Demo Study Library' : _brandCtrl.text.trim();
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Interactive SaaS Demo'),
          actions: [
            TextButton(
              onPressed: () => context.go(Routes.login),
              child: const Text('Exit Demo'),
            ),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.grid_view_rounded), text: 'Seat Map (40)'),
              Tab(icon: Icon(Icons.badge_outlined), text: 'Digital ID'),
              Tab(icon: Icon(Icons.chat_outlined), text: 'WhatsApp'),
            ],
          ),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: TextField(
                controller: _brandCtrl,
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(
                  labelText: 'Preview with Any Library Name',
                  prefixIcon: Icon(Icons.storefront_outlined),
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),
            ),
            Container(
              width: double.infinity,
              margin: const EdgeInsets.fromLTRB(16, 4, 16, 4),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFEFF6FF),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFFBFDBFE)),
              ),
              child: const Text(
                'Full-Feature Demo: Tap "Join by Code → DEMO01" on Login to tour all Admin & Student screens safely.',
                style: TextStyle(fontSize: 12, color: Color(0xFF1E40AF), fontWeight: FontWeight.w500),
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  // Tab 1: 40-Desk Interactive Demo Seat Map
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '$brandName — Hall A (40 Desks • Tap any desk)',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 10),
                        Expanded(
                          child: GridView.builder(
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 5,
                              mainAxisSpacing: 8,
                              crossAxisSpacing: 8,
                            ),
                            itemCount: 40,
                            itemBuilder: (_, idx) {
                              final seatNo = idx + 1;
                              final isOccupied = seatNo % 3 != 0 && seatNo != 14;
                              final isSelected = seatNo == _selectedSeat;
                              final bg = isSelected
                                  ? const Color(0xFF1D4ED8)
                                  : (isOccupied ? const Color(0xFFDCFCE7) : const Color(0xFFF3F4F6));
                              final fg = isSelected ? Colors.white : Colors.black87;
                              return InkWell(
                                onTap: () => setState(() => _selectedSeat = seatNo),
                                borderRadius: BorderRadius.circular(10),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: bg,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(color: Colors.black12),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    '#$seatNo',
                                    style: TextStyle(fontWeight: FontWeight.bold, color: fg),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Tab 2: Live Branded Digital ID Card
                  Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 360),
                      child: Card(
                        margin: const EdgeInsets.all(20),
                        elevation: 4,
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(brandName, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              const Text('OFFICIAL DIGITAL MEMBER PASS', style: TextStyle(fontSize: 11, color: Colors.black54)),
                              const Divider(height: 22),
                              const CircleAvatar(radius: 32, child: Icon(Icons.person, size: 32)),
                              const SizedBox(height: 10),
                              const Text('Aarav Deshmukh', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                              Text('Desk #$_selectedSeat • Monthly Plan'),
                              const SizedBox(height: 8),
                              const Chip(
                                label: Text('ACTIVE • Valid till 07 Jan 2027'),
                                backgroundColor: Color(0xFFDCFCE7),
                              ),
                              const SizedBox(height: 6),
                              const Text('Aadhaar: XXXX-XXXX-4821 (Masked)', style: TextStyle(fontSize: 11.5, color: Colors.black54)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Tab 3: WhatsApp Bilingual Receipt Preview
                  ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      Wrap(
                        spacing: 8,
                        children: [
                          ChoiceChip(
                            label: const Text('मराठी'),
                            selected: _lang == 'mr',
                            onSelected: (_) => setState(() => _lang = 'mr'),
                          ),
                          ChoiceChip(
                            label: const Text('English'),
                            selected: _lang == 'en',
                            onSelected: (_) => setState(() => _lang = 'en'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE7FFDB),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: const Color(0xFF86EFAC)),
                        ),
                        child: Text(
                          _lang == 'mr'
                              ? '🎉 *$brandName* मध्ये आपले स्वागत आहे!\n\n'
                                'विद्यार्थ्याचे नाव: Aarav Deshmukh\n'
                                'डेस्क क्रमांक: #$_selectedSeat\n'
                                'भरलेले शुल्क: ₹1,000 (UPI)\n'
                                'पावती लिंक: https://demo.web.app/app/verify/receipt?id=REC-101'
                              : '🎉 Welcome to *$brandName*!\n\n'
                                'Student: Aarav Deshmukh\n'
                                'Desk: #$_selectedSeat\n'
                                'Fee Paid: ₹1,000 (UPI)\n'
                                'Verify Receipt: https://demo.web.app/app/verify/receipt?id=REC-101',
                          style: const TextStyle(fontSize: 14, height: 1.45),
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
}
