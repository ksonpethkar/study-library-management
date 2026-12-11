import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:study_library/core/config/tenant_config.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/features/auth/presentation/providers/auth_provider.dart';
import 'package:url_launcher/url_launcher.dart';

/// Public Library Landing Page (`/explore`) showing live library branding,
/// facilities, active plans, available desks count, and 1-tap admission CTA.
class PublicLibraryMicroSiteScreen extends ConsumerWidget {
  const PublicLibraryMicroSiteScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final libraryId = ref.watch(currentLibraryIdProvider) ?? CurrentLibraryNotifier.defaultLibraryId;
    final libAsync = ref.watch(currentLibraryProvider);
    final lib = libAsync.value;
    final libName = lib?.name.isNotEmpty == true ? lib!.name : TenantConfig.appName;
    final address = lib?.address ?? '';
    final hours = lib?.operatingHours ?? '6:00 AM - 11:00 PM';
    final helpline = lib?.effectiveHelpline ?? '';
    final mapsUrl = lib?.googleMapsUrl ?? '';
    final facilities = lib?.effectiveFacilities ?? const <String>[];

    return Scaffold(
      appBar: AppBar(
        title: Text(libName),
        actions: [
          TextButton.icon(
            onPressed: () => context.go(Routes.login),
            icon: const Icon(Icons.login_rounded, size: 18),
            label: const Text('Member Login'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(libName, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  if (lib?.tagline.isNotEmpty == true) ...[
                    const SizedBox(height: 4),
                    Text(lib!.tagline, style: const TextStyle(color: Colors.black54)),
                  ],
                  const SizedBox(height: 12),
                  if (address.isNotEmpty)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.location_on_outlined, size: 18),
                        const SizedBox(width: 6),
                        Expanded(child: Text(address)),
                      ],
                    ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.schedule_outlined, size: 18),
                      const SizedBox(width: 6),
                      Expanded(child: Text('Hours: $hours')),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      FilledButton.icon(
                        onPressed: () => context.push(Routes.studentRegister),
                        icon: const Icon(Icons.how_to_reg_rounded),
                        label: const Text('Apply for Seat Now'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => context.push(Routes.liveDemo),
                        icon: const Icon(Icons.play_circle_outline_rounded),
                        label: const Text('Try Interactive Demo'),
                      ),
                      if (mapsUrl.isNotEmpty)
                        OutlinedButton.icon(
                          onPressed: () => launchUrl(Uri.parse(mapsUrl), mode: LaunchMode.externalApplication),
                          icon: const Icon(Icons.map_outlined),
                          label: const Text('Directions'),
                        ),
                      if (helpline.isNotEmpty)
                        OutlinedButton.icon(
                          onPressed: () => launchUrl(Uri.parse('tel:${helpline.replaceAll(RegExp(r'[^0-9+]'), '')}')),
                          icon: const Icon(Icons.phone_outlined),
                          label: Text(helpline),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Live Available Seats Summary
          FutureBuilder<QuerySnapshot<Map<String, dynamic>>>(
            future: FirebaseFirestore.instance
                .collection('libraries')
                .doc(libraryId)
                .collection('sections')
                .get(),
            builder: (context, secSnap) {
              if (!secSnap.hasData || secSnap.data!.docs.isEmpty) {
                return const SizedBox.shrink();
              }
              return FutureBuilder<List<QuerySnapshot<Map<String, dynamic>>>>(
                future: Future.wait(
                  secSnap.data!.docs.map((s) => s.reference.collection('seats').get()),
                ),
                builder: (context, seatSnaps) {
                  if (!seatSnaps.hasData) return const SizedBox.shrink();
                  int total = 0;
                  int available = 0;
                  for (final snap in seatSnaps.data!) {
                    total += snap.size;
                    available += snap.docs.where((d) => (d.data()['status'] ?? 'available') == 'available').length;
                  }
                  return Card(
                    color: const Color(0xFFECFDF5),
                    child: ListTile(
                      leading: const Icon(Icons.event_seat_rounded, color: Color(0xFF059669)),
                      title: Text(
                        '$available of $total Desks Available',
                        style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF065F46)),
                      ),
                      subtitle: const Text('Live seat availability synced in real time'),
                    ),
                  );
                },
              );
            },
          ),
          const SizedBox(height: 14),

          if (facilities.isNotEmpty) ...[
            const Text('Facilities & Amenities', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: facilities.map((f) => Chip(label: Text(f))).toList(),
            ),
            const SizedBox(height: 16),
          ],

          const Text('Membership Plans', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          FutureBuilder<QuerySnapshot<Map<String, dynamic>>>(
            future: FirebaseFirestore.instance
                .collection('libraries')
                .doc(libraryId)
                .collection('plans')
                .where('isActive', isEqualTo: true)
                .get(),
            builder: (context, snap) {
              if (snap.connectionState == ConnectionState.waiting) {
                return const Center(child: Padding(padding: EdgeInsets.all(16), child: CircularProgressIndicator()));
              }
              final docs = snap.data?.docs ?? const [];
              if (docs.isEmpty) {
                return const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Text('Contact library desk for current membership plans.'),
                  ),
                );
              }
              return Column(
                children: docs.map((d) {
                  final data = d.data();
                  final name = (data['name'] ?? 'Plan').toString();
                  final price = (data['price'] as num?)?.toDouble() ?? 0.0;
                  final duration = (data['duration'] as num?)?.toInt() ?? 1;
                  final unit = (data['durationUnit'] ?? 'months').toString();
                  return Card(
                    child: ListTile(
                      title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text('Duration: $duration $unit'),
                      trailing: Text(
                        '${TenantConfig.currencySymbol}${price.toStringAsFixed(0)}',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}
