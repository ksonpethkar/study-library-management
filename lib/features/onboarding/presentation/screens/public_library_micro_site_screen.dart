import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:study_library/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:study_library/core/config/tenant_config.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/core/services/runtime_tenant_resolver.dart';
import 'package:study_library/features/auth/presentation/providers/auth_provider.dart';
import 'package:study_library/core/utils/external_link_helper.dart';

/// Public Library Landing Page (`/explore`) showing live library branding,
/// facilities, active plans, available desks count, and 1-tap admission CTA.
class PublicLibraryMicroSiteScreen extends ConsumerWidget {
  const PublicLibraryMicroSiteScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final libraryId = ref.watch(currentLibraryIdProvider) ?? CurrentLibraryNotifier.defaultLibraryId;
    final libAsync = ref.watch(currentLibraryProvider);
    final lib = libAsync.value;
    final libName = lib?.name.isNotEmpty == true ? lib!.name : RuntimeTenantResolver.effectiveAppName;
    final logoUrl = lib?.logoUrl ?? '';
    final address = lib?.address ?? '';
    final hours = lib?.operatingHours ?? '6:00 AM - 11:00 PM';
    final helpline = lib?.effectiveHelpline ?? '';
    final whatsapp = (lib?.whatsappNumber.isNotEmpty == true ? lib!.whatsappNumber : helpline).replaceAll(RegExp(r'[^0-9]'), '');
    final mapsUrl = lib?.googleMapsUrl ?? '';
    final facilities = lib?.effectiveFacilities ?? const <String>[];
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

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
      child: Scaffold(
      appBar: AppBar(
        title: const Text('Study Centre Info'),
        actions: [
          TextButton.icon(
            onPressed: () => context.go(Routes.login),
            icon: const Icon(Icons.login_rounded, size: 18),
            label: const Text('Member Login'),
          ),
        ],
      ),
      body: FutureBuilder<QuerySnapshot<Map<String, dynamic>>>(
        future: FirebaseFirestore.instance
            .collection('libraries')
            .doc(libraryId)
            .collection('sections')
            .get(),
        builder: (context, secSnap) {
          final secDocs = secSnap.data?.docs ?? const [];
          return FutureBuilder<List<QuerySnapshot<Map<String, dynamic>>>>(
            future: secDocs.isEmpty
                ? Future.value(const <QuerySnapshot<Map<String, dynamic>>>[])
                : Future.wait(secDocs.map((s) => s.reference.collection('seats').get())),
            builder: (context, seatSnaps) {
              int total = 0;
              int available = 0;
              int fullSectionsCount = 0;
              if (seatSnaps.hasData) {
                for (final snap in seatSnaps.data!) {
                  final secTotal = snap.size;
                  final secAvail = snap.docs
                      .where((d) => (d.data()['status'] ?? 'available') == 'available')
                      .length;
                  total += secTotal;
                  available += secAvail;
                  if (secTotal > 0 && secAvail == 0) fullSectionsCount++;
                }
              }
              final hasSeatData = seatSnaps.hasData && total > 0;
              final isFull = hasSeatData && available == 0;
              return ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      if (logoUrl.isNotEmpty) ...[
                        Container(
                          width: 72,
                          height: 72,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            border: Border.all(color: primary.withValues(alpha: 0.25), width: 1.5),
                          ),
                          child: ClipOval(
                            child: CachedNetworkImage(
                              imageUrl: logoUrl,
                              width: 72,
                              height: 72,
                              memCacheWidth: 256,
                              memCacheHeight: 256,
                              fit: BoxFit.contain,
                              errorWidget: (_, _, _) => Icon(
                                Icons.local_library_rounded,
                                color: primary,
                                size: 34,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                      ] else ...[
                        CircleAvatar(
                          radius: 34,
                          backgroundColor: primary.withValues(alpha: 0.12),
                          child: Icon(
                            Icons.local_library_rounded,
                            color: primary,
                            size: 34,
                          ),
                        ),
                        const SizedBox(width: 14),
                      ],
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(libName, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 4),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: const Color(0xFFECFDF5),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: const Color(0xFFA7F3D0)),
                              ),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.verified_rounded, size: 13, color: Color(0xFF059669)),
                                  SizedBox(width: 4),
                                  Text(
                                    'Verified Study Centre',
                                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFF065F46)),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  if (lib?.tagline.isNotEmpty == true) ...[
                    const SizedBox(height: 6),
                    Text(
                      lib!.tagline,
                      style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
                    ),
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
                        style: isFull
                            ? FilledButton.styleFrom(
                                backgroundColor: const Color(0xFFD97706),
                                foregroundColor: Colors.white,
                              )
                            : null,
                        onPressed: () => context.push(Routes.studentRegister),
                        icon: Icon(isFull ? Icons.hourglass_top_rounded : Icons.how_to_reg_rounded),
                        label: Text(isFull ? 'Join Waiting List' : 'Apply for Seat Now'),
                      ),
                      if (mapsUrl.isNotEmpty)
                        OutlinedButton.icon(
                          onPressed: () => ExternalLinkHelper.openUrl(context, mapsUrl),
                          icon: const Icon(Icons.map_outlined),
                          label: const Text('Directions'),
                        ),
                      if (helpline.isNotEmpty)
                        OutlinedButton.icon(
                          onPressed: () => ExternalLinkHelper.dialPhone(context, phone: helpline),
                          icon: const Icon(Icons.phone_outlined),
                          label: Text(helpline),
                        ),
                      if (whatsapp.isNotEmpty)
                        OutlinedButton.icon(
                          onPressed: () => ExternalLinkHelper.openWhatsApp(
                            context,
                            phone: whatsapp,
                            message: 'Hi $libName, I would like to inquire about seat availability.',
                          ),
                          icon: const Icon(Icons.chat_rounded, color: Color(0xFF16A34A)),
                          label: const Text('WhatsApp'),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Live Available Seats Summary
          if (hasSeatData)
            Card(
              color: isFull ? const Color(0xFFFFFBEB) : const Color(0xFFECFDF5),
              child: ListTile(
                onTap: isFull ? () => context.push(Routes.studentRegister) : null,
                leading: Icon(
                  isFull ? Icons.hourglass_top_rounded : Icons.event_seat_rounded,
                  color: isFull ? const Color(0xFFD97706) : const Color(0xFF059669),
                ),
                title: Text(
                  isFull
                      ? 'All $total Desks Occupied — Waiting List Open'
                      : '$available of $total Desks Available',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: isFull ? const Color(0xFF92400E) : const Color(0xFF065F46),
                  ),
                ),
                subtitle: Text(
                  isFull
                      ? 'Tap here to join the priority waiting queue'
                      : (fullSectionsCount > 0
                          ? '$fullSectionsCount hall(s) full — waiting list open for full halls'
                          : (AppLocalizations.of(context)?.liveSeatSyncLabel ??
                              'Live seat availability synced in real time')),
                ),
                trailing: isFull
                    ? const Icon(Icons.arrow_forward_ios_rounded, size: 15, color: Color(0xFF92400E))
                    : null,
              ),
            ),
          const SizedBox(height: 14),

          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: BorderSide(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6)),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'How to Join in 3 Simple Steps',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            Icon(Icons.search_rounded, size: 22, color: primary),
                            const SizedBox(height: 4),
                            const Text('1. Choose Plan', textAlign: TextAlign.center, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          children: [
                            Icon(Icons.how_to_reg_rounded, size: 22, color: primary),
                            const SizedBox(height: 4),
                            const Text('2. Register Online', textAlign: TextAlign.center, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          children: [
                            Icon(Icons.badge_outlined, size: 22, color: primary),
                            const SizedBox(height: 4),
                            const Text('3. Get Digital ID', textAlign: TextAlign.center, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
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
              final List<Map<String, dynamic>> displayPlans = docs.isNotEmpty
                  ? (docs.map((d) => d.data()).toList()
                    ..sort((a, b) {
                      final oa = (a['displayOrder'] as num?)?.toInt() ?? 9999;
                      final ob = (b['displayOrder'] as num?)?.toInt() ?? 9999;
                      return oa.compareTo(ob);
                    }))
                  : ((TenantConfig.isDemoMode || libraryId == 'demo_library')
                      ? const [
                          {'name': 'Monthly Plan', 'duration': 1, 'durationUnit': 'months', 'price': 1000.0},
                          {'name': 'Quarterly Saver', 'duration': 3, 'durationUnit': 'months', 'price': 2700.0},
                          {'name': 'Half-Yearly Plan', 'duration': 6, 'durationUnit': 'months', 'price': 5100.0},
                        ]
                      : const []);
              if (displayPlans.isEmpty) {
                return const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Text('Contact library desk for current membership plans.'),
                  ),
                );
              }
              return Column(
                children: displayPlans.map((data) {
                  final name = (data['name'] ?? 'Plan').toString();
                  final price = (data['price'] as num?)?.toDouble() ?? 0.0;
                  final duration = (data['duration'] as num?)?.toInt() ?? 1;
                  final rawUnit = (data['durationUnit'] ?? 'months').toString().trim();
                  final unit = duration == 1 && rawUnit.toLowerCase().endsWith('s')
                      ? rawUnit.substring(0, rawUnit.length - 1)
                      : rawUnit;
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
          if (TenantConfig.isDemoMode || libraryId == 'demo_library') ...[
            const SizedBox(height: 18),
            Card(
              color: const Color(0xFF0F172A),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Own LibSpace for Your Library',
                      style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Explore Half-Yearly, Yearly & Entire System Sell plans with instant contract & setup by Krishna Sonpethkar (ksonpethkar@gmail.com • 8625982248).',
                      style: TextStyle(color: Color(0xFFCBD5E1), fontSize: 12.5),
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: () => context.push(Routes.publicPlans),
                      icon: const Icon(Icons.sell_outlined, size: 18),
                      label: const Text('View Plans, Custom Pack & Instant Contract'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      );
            },
          );
        },
      ),
    ),
    );
  }
}
