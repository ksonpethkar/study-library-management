import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:study_library/core/constants/app_constants.dart';
import 'package:study_library/core/utils/seat_helper.dart';

enum SearchResultType { student, seat, request, payment, plan, announcement, action }

class SearchResultItem {
  final SearchResultType type;
  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final String? route;
  final Object? extra;
  final String? phone;

  const SearchResultItem({
    required this.type,
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    this.route,
    this.extra,
    this.phone,
  });
}

class SearchRepository {
  final FirebaseFirestore _firestore;

  SearchRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  static bool matchesDeskQuery(String? seatId, String? label, String rawQuery) {
    final q = rawQuery.trim().toLowerCase();
    if (q.isEmpty) return false;
    final cleanQ = SeatHelper.formatSeatNumberOnly(seatId: q).toLowerCase();
    final deskNum = SeatHelper.formatSeatNumberOnly(seatId: seatId, rawLabel: label).toLowerCase();
    final deskFull = SeatHelper.formatDeskLabel(seatId: seatId, rawLabel: label).toLowerCase();
    if (deskNum.isEmpty || deskNum == 'desk') return false;
    return deskNum == q ||
        deskNum == cleanQ ||
        '#$deskNum' == q ||
        deskFull.contains(q) ||
        (cleanQ.isNotEmpty && RegExp(r'^\d+$').hasMatch(cleanQ) && deskNum == cleanQ);
  }

  Future<List<SearchResultItem>> searchAll(
    String libraryId,
    String query, {
    bool includeRemoteStudentsAndPlans = true,
  }) async {
    final q = query.trim().toLowerCase();
    final hasDigit = RegExp(r'\d').hasMatch(q);
    if (q.isEmpty || (q.length < 2 && !hasDigit) || libraryId.isEmpty) return [];

    final results = <SearchResultItem>[];

    try {
      if (includeRemoteStudentsAndPlans) {
        // 1. Search Students (name, phone, email, membershipNumber, desk #, status keywords)
        final studentsSnap = await _firestore
            .collection('libraries')
            .doc(libraryId)
            .collection('students')
            .limit(200)
            .get();

        for (final doc in studentsSnap.docs) {
          final d = doc.data();
          final name = (d['name'] ?? '').toString().toLowerCase();
          final phone = (d['phone'] ?? '').toString().toLowerCase();
          final email = (d['email'] ?? '').toString().toLowerCase();
          final memNum = (d['membershipNumber'] ?? '').toString().toLowerCase();
          final seatId = d['seatId']?.toString();
          final status = (d['membershipStatus'] ?? '').toString().toLowerCase();
          final due = (d['pendingDueBalance'] as num?)?.toDouble() ?? 0.0;

          final keywordMatch = (q == 'due' || q == 'dues' || q == 'unpaid') && due > 0 ||
              (q == 'expired' && status == 'expired') ||
              (q == 'grace' && status == 'grace') ||
              (q == 'blocked' && status == 'blocked');

          if (name.contains(q) ||
              phone.contains(q) ||
              email.contains(q) ||
              memNum.contains(q) ||
              matchesDeskQuery(seatId, null, q) ||
              keywordMatch) {
            final seatFormatted = seatId != null && seatId.isNotEmpty
                ? SeatHelper.formatDeskLabel(seatId: seatId)
                : 'No Desk';
            results.add(SearchResultItem(
              type: SearchResultType.student,
              id: doc.id,
              title: d['name']?.toString() ?? 'Student',
              subtitle: '${d['phone'] ?? ''} • $seatFormatted${due > 0 ? ' • Due ${AppConstants.currencySymbol}${due.toStringAsFixed(0)}' : ''}',
              icon: Icons.person_rounded,
              color: const Color(0xFF2563EB),
              route: '/admin/students/${doc.id}',
              phone: d['phone']?.toString(),
            ));
          }
        }

        // 2. Search Plans
        final plansSnap = await _firestore
            .collection('libraries')
            .doc(libraryId)
            .collection('plans')
            .get();

        for (final doc in plansSnap.docs) {
          final d = doc.data();
          final name = (d['name'] ?? '').toString().toLowerCase();
          if (name.contains(q)) {
            results.add(SearchResultItem(
              type: SearchResultType.plan,
              id: doc.id,
              title: d['name']?.toString() ?? 'Plan',
              subtitle: '${AppConstants.currencySymbol}${d['price'] ?? 0} • ${d['duration'] ?? d['durationDays'] ?? 0} ${d['durationUnit'] ?? 'days'}',
              icon: Icons.card_membership_rounded,
              color: const Color(0xFF059669),
              route: '/admin/plans',
            ));
          }
        }
      }

      // 3. Search Requests (admissions, renewals, seat changes by name, phone, UTR, desk, status)
      final requestsSnap = await _firestore
          .collection('libraries')
          .doc(libraryId)
          .collection('requests')
          .orderBy('createdAt', descending: true)
          .limit(150)
          .get();

      for (final doc in requestsSnap.docs) {
        final d = doc.data();
        final sData = (d['studentData'] as Map?)?.cast<String, dynamic>() ?? const {};
        final name = (d['studentName'] ?? sData['name'] ?? '').toString();
        final phone = (d['studentPhone'] ?? sData['phone'] ?? '').toString();
        final status = (d['status'] ?? 'pending').toString().toLowerCase();
        final type = (d['type'] ?? 'registration').toString().toLowerCase();
        final refNum = (d['referenceNumber'] ?? d['utr'] ?? '').toString().toLowerCase();
        final reqSeat = (d['requestedSeatId'] ?? d['requestedSeatLabel'] ?? sData['seatLabel'] ?? '').toString();

        final keywordMatch = (q == 'pending' && status == 'pending') ||
            (q == 'renewal' && type.contains('renew')) ||
            (q == 'admission' && type.contains('reg'));

        if (name.toLowerCase().contains(q) ||
            phone.toLowerCase().contains(q) ||
            refNum.contains(q) ||
            matchesDeskQuery(reqSeat, reqSeat, q) ||
            keywordMatch) {
          final deskText = reqSeat.isNotEmpty ? ' • ${SeatHelper.formatDeskLabel(seatId: reqSeat, rawLabel: reqSeat)}' : '';
          results.add(SearchResultItem(
            type: SearchResultType.request,
            id: doc.id,
            title: '${name.isNotEmpty ? name : 'Applicant'} (${status.toUpperCase()})',
            subtitle: '${type.replaceAll('_', ' ')}$deskText • $phone',
            icon: Icons.inbox_rounded,
            color: const Color(0xFF0284C7),
            route: '/admin/requests/${doc.id}',
            phone: phone,
          ));
        }
      }

      // 4. Search Announcements
      final announcementsSnap = await _firestore
          .collection('libraries')
          .doc(libraryId)
          .collection('announcements')
          .orderBy('createdAt', descending: true)
          .limit(100)
          .get();

      for (final doc in announcementsSnap.docs) {
        final d = doc.data();
        final title = (d['title'] ?? '').toString().toLowerCase();
        final message = (d['message'] ?? '').toString().toLowerCase();
        if (title.contains(q) || message.contains(q)) {
          results.add(SearchResultItem(
            type: SearchResultType.announcement,
            id: doc.id,
            title: d['title']?.toString() ?? 'Announcement',
            subtitle: d['message']?.toString() ?? '',
            icon: Icons.campaign_rounded,
            color: const Color(0xFF7C3AED),
            route: '/admin/announcements',
          ));
        }
      }

      // 5. Search Payments / Receipts (receiptId, transactionId, studentName, method)
      final paymentsSnap = await _firestore
          .collection('libraries')
          .doc(libraryId)
          .collection('payments')
          .orderBy('createdAt', descending: true)
          .limit(200)
          .get();

      for (final doc in paymentsSnap.docs) {
        final d = doc.data();
        final receiptNum = (d['receiptId'] ?? d['receiptNumber'] ?? '').toString().toLowerCase();
        final txId = (d['transactionId'] ?? d['referenceNumber'] ?? '').toString().toLowerCase();
        final sName = (d['studentName'] ?? '').toString().toLowerCase();
        final method = (d['method'] ?? d['paymentMethod'] ?? 'Cash').toString();

        if (receiptNum.contains(q) ||
            txId.contains(q) ||
            sName.contains(q) ||
            method.toLowerCase().contains(q)) {
          final rid = d['receiptId']?.toString().trim();
          results.add(SearchResultItem(
            type: SearchResultType.payment,
            id: doc.id,
            title: 'Receipt #${d['receiptNumber'] ?? d['receiptId'] ?? doc.id.substring(0, 6)}',
            subtitle: '${d['studentName'] ?? ''} • ${AppConstants.currencySymbol}${d['amount'] ?? 0} ($method)',
            icon: Icons.receipt_long_rounded,
            color: const Color(0xFFD97706),
            route: (rid != null && rid.isNotEmpty) ? '/admin/receipts/$rid' : '/admin/receipts',
          ));
        }
      }
    } catch (_) {}

    return results;
  }
}
