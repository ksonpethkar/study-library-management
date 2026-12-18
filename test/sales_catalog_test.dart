import 'package:flutter_test/flutter_test.dart';
import 'package:study_library/core/models/sales_catalog_models.dart';

void main() {
  group('Dynamic Sales Catalog & Contract Engine', () {
    test('Default catalog includes Half-Yearly, Yearly & Entire System Sell without D2H wording', () {
      final cfg = SalesCatalogConfig.defaultConfig();
      expect(cfg.salesContact.ownerName, 'Krishna Sonpethkar');
      expect(cfg.salesContact.email, 'ksonpethkar@gmail.com');
      expect(cfg.salesContact.phone, '8625982248');

      final terms = cfg.plans.map((p) => p.billingTerm).toSet();
      expect(terms.contains(BillingTerm.halfYearly), isTrue);
      expect(terms.contains(BillingTerm.yearly), isTrue);
      expect(terms.contains(BillingTerm.lifetimeBuyout), isTrue);

      for (final p in cfg.plans) {
        expect(p.name.toLowerCase().contains('d2h'), isFalse);
        expect(p.subtitle.toLowerCase().contains('d2h'), isFalse);
      }
    });

    test('Rate card calculates custom pack for Half-Yearly, Yearly & Buyout', () {
      const rc = DynamicRateCard();
      final hy = rc.calculateCustomTotal(
        term: BillingTerm.halfYearly,
        seats: 100,
        branches: 1,
        selectedModulesCount: 2,
      );
      final yr = rc.calculateCustomTotal(
        term: BillingTerm.yearly,
        seats: 100,
        branches: 1,
        selectedModulesCount: 2,
      );
      final buyout = rc.calculateCustomTotal(
        term: BillingTerm.lifetimeBuyout,
        seats: 100,
        branches: 1,
        selectedModulesCount: 2,
      );

      expect(hy, greaterThan(0));
      expect(yr, greaterThan(hy));
      expect(buyout, greaterThan(yr));
    });

    test('Contract template renders all dynamic placeholders cleanly', () {
      final catalog = SalesCatalogConfig.defaultConfig();
      final contracts = ContractTemplatesConfig.defaultConfig();
      final tpl = contracts.byIdOrTerm('system_buyout_full', BillingTerm.lifetimeBuyout);

      final rendered = tpl.render(
        contact: catalog.salesContact,
        clientLibraryName: 'Saraswati Study Hall',
        clientOwnerName: 'Amit Patil',
        clientPhone: '9876543210',
        clientEmail: 'amit@saraswati.in',
        clientCity: 'Pune',
        planName: 'Entire System Sell — Dedicated',
        billingTermLabel: 'Entire System Sell (One-Time Buyout)',
        seatLimit: 'Unlimited',
        studentLimit: 'Unlimited',
        branchLimit: '2',
        includedModules: 'Finance, QR Pass',
        totalPayable: '₹39,999',
        effectiveDate: '18 Dec 2026',
        expiryDate: 'Perpetual (Lifetime)',
        contractId: 'SH-123456',
      );

      expect(rendered.contains('SH-123456'), isTrue);
      expect(rendered.contains('Krishna Sonpethkar'), isTrue);
      expect(rendered.contains('Saraswati Study Hall'), isTrue);
      expect(rendered.contains('₹39,999'), isTrue);
      expect(rendered.contains('{{'), isFalse);
    });
  });
}
